`include "defines.sv"

module processing_element(

    // Clock and Reset Inputs
    input wire clk,
    input wire rst_n,

    // Input Instruction
    input pe_inst_t     pe_inst,
    input logic         pe_inst_valid,

    // Input Operands
    input logic [`PE_INPUT_BITWIDTH-1:0] vector_input,
    input logic [`PE_INPUT_BITWIDTH-1:0] matrix_input,

    // Output Operand
    output logic [`PE_OUTPUT_BITWIDTH-1:0] vector_output


);

    // START IMPLEMENTATION
    //
    // Lane layout (identical to the Python reference, lane 0 = least significant):
    //   INT8 : 4 lanes   input 8 bits   accumulator 16 bits   output  8 bits
    //   INT16: 2 lanes   input 16 bits  accumulator 32 bits   output 16 bits
    //   INT32: 1 lane    input 32 bits  accumulator 64 bits   output 32 bits
    // Written for PE_INPUT_BITWIDTH = 32, PE_ACCUMULATION_BITWIDTH = 64,
    // PE_OUTPUT_BITWIDTH = 32.
    //
    // Pipeline (PPA optimization), PE_LATENCY = PE_IN_STAGES + 2 cycles:
    //   PE_IN_STAGES input register stage(s)  ->  stage A (operand muxes and
    //   the two half-products of each 17x17 multiply)  ->  half-product
    //   register  ->  stage B (combine halves, lane-aligned product word,
    //   control pre-decode)  ->  product register  ->  execute stage
    //   (segmented accumulate, PASS, OUT, RND, CLR) into acc_q / out_q.
    // The half-product register is placed by hand in the middle of the
    // multiply because retiming only ever moved registers to the edge of the
    // multiplier (runs C3 and D).
    // Every instruction moves through the same stages, so the PE behaves
    // exactly like the unpipelined one, PE_LATENCY cycles later.
    //   !! top.sv and buffer.sv must use PE_PIPE_STAGES = PE_LATENCY.
    // The registers are inside the PE so compile_ultra -retime can rebalance
    // them within this module, whether or not the PE stays a separate level
    // of hierarchy. Data registers have no reset (ignored while their valid
    // bit is 0); valid bits, acc_q and out_q are reset.

    // ------------------------------------------------------------------
    // State
    // ------------------------------------------------------------------
    logic [`PE_ACCUMULATION_BITWIDTH-1:0] acc_q, acc_d;
    logic [`PE_OUTPUT_BITWIDTH-1:0]       out_q, out_d;

    assign vector_output = out_q;

    localparam int PE_IN_STAGES = 1;
    localparam int PE_LATENCY   = PE_IN_STAGES + 2;

    // ------------------------------------------------------------------
    // Hardware reuse: four signed 17x17 multipliers M0..M3 serve all modes.
    // vector_input is A (Data0), matrix_input is B (Data1).
    //
    // INT32: a = ah*2^16 + al, b = bh*2^16 + bl  (ah, bh signed; al, bl unsigned)
    //   a*b = ah*bh*2^32 + (ah*bl + al*bh)*2^16 + al*bl
    //   M0 = al*bl   M1 = ah*bl   M2 = al*bh   M3 = ah*bh
    //   Unsigned halves are zero-extended to 17 bits, signed halves sign-extended.
    // INT16: M0 = lane 0 (A[15:0]*B[15:0]), M3 = lane 1 (A[31:16]*B[31:16]),
    //   both signed. M1 and M2 are not used (their result is masked below).
    // INT8:  M0 = lane 0, M1 = lane 1, M3 = lane 2, M2 = lane 3, all signed 8x8.
    //   The lane-to-multiplier mapping is chosen so that M0 and M3 keep their
    //   low operand byte in every mode (fewer mux bits).
    //
    // OPERAND PRE-SELECT (timing): the mode-controlled operand muxes run on
    // the PE's inputs, BEFORE the input register, and the register stores
    // the eight ready-made 17-bit multiplier operands. Previously the
    // register stored the raw words and the muxes sat at the start of
    // stage A, so stage A was: mode register -> mode decode -> mux select
    // fan-out (136 mux bits) -> mux -> multiply. Without retiming (run I,
    // 64 PEs) that chain was the critical path at about 1.6 ns. Now stage A
    // starts directly at the multipliers. The cycle in front of the register
    // only carries the mode decode and one level of muxing, which is short.
    // Latency is unchanged (same number of register stages).
    // ------------------------------------------------------------------
    logic is8_in, is16_in;
    assign is8_in  = (pe_inst.mode == `MODE_INT8);
    assign is16_in = (pe_inst.mode == `MODE_INT16);

    logic signed [16:0] ma0_in, mb0_in, ma1_in, mb1_in, ma2_in, mb2_in, ma3_in, mb3_in;
    always_comb begin
        // M0: low halves
        if (is8_in)       begin ma0_in = {{9{vector_input[7]}},  vector_input[7:0]};
                                mb0_in = {{9{matrix_input[7]}},  matrix_input[7:0]};  end
        else if (is16_in) begin ma0_in = {vector_input[15], vector_input[15:0]};
                                mb0_in = {matrix_input[15], matrix_input[15:0]};      end
        else              begin ma0_in = {1'b0, vector_input[15:0]};
                                mb0_in = {1'b0, matrix_input[15:0]};                  end
        // M1: ah * bl in INT32, lane 1 in INT8
        if (is8_in)       begin ma1_in = {{9{vector_input[15]}}, vector_input[15:8]};
                                mb1_in = {{9{matrix_input[15]}}, matrix_input[15:8]}; end
        else              begin ma1_in = {vector_input[31], vector_input[31:16]};
                                mb1_in = {1'b0, matrix_input[15:0]};                  end
        // M2: al * bh in INT32, lane 3 in INT8
        if (is8_in)       begin ma2_in = {{9{vector_input[31]}}, vector_input[31:24]};
                                mb2_in = {{9{matrix_input[31]}}, matrix_input[31:24]}; end
        else              begin ma2_in = {1'b0, vector_input[15:0]};
                                mb2_in = {matrix_input[31], matrix_input[31:16]};     end
        // M3: high halves (INT32, INT16 lane 1), lane 2 in INT8
        if (is8_in)       begin ma3_in = {{9{vector_input[23]}}, vector_input[23:16]};
                                mb3_in = {{9{matrix_input[23]}}, matrix_input[23:16]}; end
        else              begin ma3_in = {vector_input[31], vector_input[31:16]};
                                mb3_in = {matrix_input[31], matrix_input[31:16]};     end
    end

    // ------------------------------------------------------------------
    // Input register stages 1..PE_IN_STAGES. They hold the instruction, its
    // valid bit, input A (still needed raw, for PASS) and the selected
    // multiplier operands (8 x 17 bits, packed as {M3, M2, M1, M0}).
    // ------------------------------------------------------------------
    pe_inst_t                      in_inst [1:PE_IN_STAGES];
    logic [PE_IN_STAGES:1]         in_valid;
    logic [`PE_INPUT_BITWIDTH-1:0] in_a    [1:PE_IN_STAGES];
    logic [67:0]                   in_ma   [1:PE_IN_STAGES];
    logic [67:0]                   in_mb   [1:PE_IN_STAGES];

    always_ff @(posedge clk, negedge rst_n) begin
        if (rst_n == 1'b0) in_valid <= '0;
        else begin
            in_valid[1] <= pe_inst_valid;
            for (int k = 2; k <= PE_IN_STAGES; k++) in_valid[k] <= in_valid[k-1];
        end
    end
    always_ff @(posedge clk) begin
        in_inst[1] <= pe_inst;
        in_a[1]    <= vector_input;
        in_ma[1]   <= {ma3_in, ma2_in, ma1_in, ma0_in};
        in_mb[1]   <= {mb3_in, mb2_in, mb1_in, mb0_in};
        for (int k = 2; k <= PE_IN_STAGES; k++) begin
            in_inst[k] <= in_inst[k-1];
            in_a[k]    <= in_a[k-1];
            in_ma[k]   <= in_ma[k-1];
            in_mb[k]   <= in_mb[k-1];
        end
    end

    // Multiply-stage view of the instruction and operands
    pe_inst_t                      inst_m;
    logic                          valid_m;
    logic [`PE_INPUT_BITWIDTH-1:0] a_m;         // a = vector (Data0), kept for PASS
    logic signed [16:0]            ma0, mb0, ma1, mb1, ma2, mb2, ma3, mb3;
    logic signed [33:0]            m0, m1, m2, m3;
    assign inst_m  = in_inst[PE_IN_STAGES];
    assign valid_m = in_valid[PE_IN_STAGES];
    assign a_m     = in_a[PE_IN_STAGES];
    assign {ma3, ma2, ma1, ma0} = in_ma[PE_IN_STAGES];
    assign {mb3, mb2, mb1, mb0} = in_mb[PE_IN_STAGES];

    // ------------------------------------------------------------------
    // Stage A: two half-products per multiplier. With b = b_hi*2^9 + b_lo
    // (b_hi = b[16:9] signed, b_lo = b[8:0] unsigned):
    //   a*b = (a*b_hi)*2^9 + a*b_lo
    //   ph = a*b_hi : 17x8 signed -> 25 bits    pl = a*b_lo : 17x10 signed -> 27 bits
    // Each half is a smaller, shallower multiplier; the halves are added in
    // stage B, after the half-product register.
    // ------------------------------------------------------------------
    logic signed [24:0] ph0_a, ph1_a, ph2_a, ph3_a;
    logic signed [26:0] pl0_a, pl1_a, pl2_a, pl3_a;
    assign ph0_a = ma0 * $signed(mb0[16:9]);
    assign ph1_a = ma1 * $signed(mb1[16:9]);
    assign ph2_a = ma2 * $signed(mb2[16:9]);
    assign ph3_a = ma3 * $signed(mb3[16:9]);
    assign pl0_a = ma0 * $signed({1'b0, mb0[8:0]});
    assign pl1_a = ma1 * $signed({1'b0, mb1[8:0]});
    assign pl2_a = ma2 * $signed({1'b0, mb2[8:0]});
    assign pl3_a = ma3 * $signed({1'b0, mb3[8:0]});

    // ------------------------------------------------------------------
    // Half-product register: the half-products, the instruction, its valid
    // bit and input A (for PASS) move into stage B together.
    // ------------------------------------------------------------------
    logic signed [24:0]            ph0, ph1, ph2, ph3;
    logic signed [26:0]            pl0, pl1, pl2, pl3;
    pe_inst_t                      inst_b;
    logic                          valid_b;
    logic [`PE_INPUT_BITWIDTH-1:0] a_b;

    always_ff @(posedge clk, negedge rst_n) begin
        if (rst_n == 1'b0) valid_b <= 1'b0;
        else               valid_b <= valid_m;
    end
    always_ff @(posedge clk) begin
        {ph0, ph1, ph2, ph3} <= {ph0_a, ph1_a, ph2_a, ph3_a};
        {pl0, pl1, pl2, pl3} <= {pl0_a, pl1_a, pl2_a, pl3_a};
        inst_b <= inst_m;
        a_b    <= a_m;
    end

    // Stage B: full 34-bit products (exact: |a*b| < 2^32 fits in 34 signed bits)
    assign m0 = {ph0, 9'd0} + {{7{pl0[26]}}, pl0};
    assign m1 = {ph1, 9'd0} + {{7{pl1[26]}}, pl1};
    assign m2 = {ph2, 9'd0} + {{7{pl2[26]}}, pl2};
    assign m3 = {ph3, 9'd0} + {{7{pl3[26]}}, pl3};

    logic is8_b, is16_b, is32_b;     // stage B
    assign is8_b  = (inst_b.mode == `MODE_INT8);
    assign is16_b = (inst_b.mode == `MODE_INT16);
    assign is32_b = ~is8_b & ~is16_b;

    // ------------------------------------------------------------------
    // Lane-aligned product word (depends only on the inputs, not on acc_q,
    // so retiming can move it out of the accumulator loop).
    //   INT8 : {lane3, lane2, lane1, lane0} = {M2, M3, M1, M0}[15:0] each
    //   INT16: {lane1, lane0} = {M3[31:0], M0[31:0]}
    //   INT32: {M3[31:0], M0[31:0]} + (M1 + M2)*2^16   (= full a*b mod 2^64;
    //          M0 = al*bl is in [0, 2^32), so M0[31:0] is exact)
    // ------------------------------------------------------------------
    //
    // ONE three-input addition (timing): prod = base + (M1 << 16) + (M2 << 16).
    // The previous code first added M1 + M2 (one carry chain), then added
    // that to base (a second carry chain), so stage B had three carry
    // chains in a row (combine halves, cross sum, product sum). Written as
    // one expression, Design Compiler builds a carry-save layer plus a
    // single carry chain, removing one full 64-bit carry chain from stage B.
    // Outside INT32 the two cross terms are 0, so INT8/INT16 lanes are
    // exactly prod_base, as before.
    logic [63:0] prod_base, cross1, cross2, prod;
    assign prod_base = is8_b ? {m2[15:0], m3[15:0], m1[15:0], m0[15:0]}
                             : {m3[31:0], m0[31:0]};
    assign cross1    = is32_b ? ({{30{m1[33]}}, m1} << 16) : 64'd0;
    assign cross2    = is32_b ? ({{30{m2[33]}}, m2} << 16) : 64'd0;
    assign prod      = prod_base + cross1 + cross2;

    // ------------------------------------------------------------------
    // Control pre-decode (stage B). Everything that depends only on
    // the instruction is decoded here and registered with the product, so
    // the execute stage starts from ready-made control signals instead of
    // decoding inside its (critical) cycle.
    //   act_*  : valid AND "this instruction is X" (mutually exclusive)
    //            RND is the only instruction identified by the OPCODE
    //            field; all others have opcode 0 and are identified by the
    //            VALUE field (RND and NOP share the number 1 in different
    //            fields, so the opcode is checked first).
    //   rnd_mhi: ones below bit s (s = shift amount, 0..31), used by RND to
    //            find the round bit and the sticky bits without a shifter.
    // ------------------------------------------------------------------
    logic        act_mac_m, act_pass_m, act_out_m, act_clr_m, act_rnd_m;
    logic [30:0] rnd_mhi_m;
    always_comb begin
        act_rnd_m  = valid_b && (inst_b.opcode == `PE_RND_OPCODE);
        act_mac_m  = valid_b && (inst_b.opcode == `PE_MAC_OPCODE) && (inst_b.value == `PE_MAC_VALUE);
        act_pass_m = valid_b && (inst_b.opcode == `PE_MAC_OPCODE) && (inst_b.value == `PE_PASS_VALUE);
        act_out_m  = valid_b && (inst_b.opcode == `PE_MAC_OPCODE) && (inst_b.value == `PE_OUT_VALUE);
        act_clr_m  = valid_b && (inst_b.opcode == `PE_MAC_OPCODE) && (inst_b.value == `PE_CLR_VALUE);
        rnd_mhi_m  = ~({31{1'b1}} << inst_b.value);
    end

    // ------------------------------------------------------------------
    // Product register: the decoded control, input A (for PASS), the shift
    // amount and the lane-aligned product move into the execute stage
    // together. The act_* bits play the role of the valid bit, so they are
    // reset; the data registers are not.
    // ------------------------------------------------------------------
    logic                          act_mac, act_pass, act_out, act_clr, act_rnd;
    logic                          is8, is16, is32;      // execute-stage mode, one-hot
    logic [4:0]                    rnd_s;
    logic [30:0]                   rnd_mhi;
    logic [`PE_INPUT_BITWIDTH-1:0] a_e;
    logic [63:0]                   prod_q;

    always_ff @(posedge clk, negedge rst_n) begin
        if (rst_n == 1'b0) {act_mac, act_pass, act_out, act_clr, act_rnd} <= '0;
        else               {act_mac, act_pass, act_out, act_clr, act_rnd} <=
                           {act_mac_m, act_pass_m, act_out_m, act_clr_m, act_rnd_m};
    end
    always_ff @(posedge clk) begin
        is8        <= is8_b;
        is16       <= is16_b;
        is32       <= is32_b;
        rnd_s      <= inst_b.value;
        rnd_mhi    <= rnd_mhi_m;
        a_e        <= a_b;
        prod_q     <= prod;
    end

    // ------------------------------------------------------------------
    // MAC: one shared, lane-segmented 64-bit adder acc_q + prod.
    // A guard bit is inserted at each lane boundary (bits 16, 32, 48).
    // In acc_q's copy the guard is 1 to let the carry through, 0 to kill it;
    // in prod's copy it is always 0. Column sum = guard + carry_in:
    //   guard 1: carry_out = carry_in (propagate)   guard 0: carry_out = 0 (kill)
    // Each lane therefore wraps on its own width, exactly like the old
    // per-mode adders.
    //   boundary 16, 48: propagate unless INT8      boundary 32: only INT32
    // ------------------------------------------------------------------
    logic        g16, g32;
    logic [66:0] mac_a, mac_b, mac_s;
    logic [63:0] mac_result;
    assign g16   = ~is8;
    assign g32   = is32;
    assign mac_a = {acc_q[63:48], g16,  acc_q[47:32], g32,  acc_q[31:16], g16,  acc_q[15:0]};
    assign mac_b = {prod_q[63:48], 1'b0, prod_q[47:32], 1'b0, prod_q[31:16], 1'b0, prod_q[15:0]};
    assign mac_s = mac_a + mac_b;
    assign mac_result = {mac_s[66:51], mac_s[49:34], mac_s[32:17], mac_s[15:0]};

    // ------------------------------------------------------------------
    // PASS: sign-extend each lane of input A into its accumulator lane.
    // ------------------------------------------------------------------
    logic [63:0] pass_result;
    always_comb begin
        if (is8) begin
            for (int k = 0; k < 4; k++)
                pass_result[16*k +: 16] = {{8{a_e[8*k+7]}}, a_e[8*k +: 8]};
        end else if (is16) begin
            for (int k = 0; k < 2; k++)
                pass_result[32*k +: 32] = {{16{a_e[16*k+15]}}, a_e[16*k +: 16]};
        end else begin
            pass_result = {{32{a_e[31]}}, a_e};
        end
    end

    // ------------------------------------------------------------------
    // OUT: clamp each accumulator lane to the signed range of the (half
    // as wide) output lane. The accumulator itself is not modified.
    // ------------------------------------------------------------------
    logic [31:0] out8, out16, out32, out_result;
    genvar g;
    generate
        for (g = 0; g < 4; g++) begin : g_out8
            pe_out_lane #(.W(16), .OW(8)) u_lane (.x(acc_q[16*g +: 16]), .y(out8[8*g +: 8]));
        end
        for (g = 0; g < 2; g++) begin : g_out16
            pe_out_lane #(.W(32), .OW(16)) u_lane (.x(acc_q[32*g +: 32]), .y(out16[16*g +: 16]));
        end
    endgenerate
    pe_out_lane #(.W(64), .OW(32)) u_out32 (.x(acc_q), .y(out32));

    always_comb begin
        if (is8)       out_result = out8;
        else if (is16) out_result = out16;
        else           out_result = out32;
    end

    // ------------------------------------------------------------------
    // RND: divide each accumulator lane by 2**s, round to nearest, ties to
    // even (s = 5-bit value field).
    //
    // ONE segmented rounding unit serves all three modes (hardware reuse,
    // like the segmented MAC adder). It replaces seven per-lane units
    // (4 x 16-bit, 2 x 32-bit, 1 x 64-bit), each with its own arithmetic
    // shifter and incrementer, of which only one set was ever used.
    //
    // Per lane of width W (16 / 32 / 64), with sign bit sgn:
    //   floor = x >>> s                 (arithmetic shift inside the lane)
    //   round = bit s-1 of x            sticky = OR of bits [s-2:0]
    //   y     = floor + (round & (sticky | floor[0]))
    //   s >= W -> 0. Only INT8 can have s >= W (s >= 16), and it needs no
    //   special case: the fill mask is then the whole lane, so a negative
    //   lane becomes -1 with its round bit (bit 15) set and rounds up to 0,
    //   and a positive lane becomes 0 with round = 0.
    //
    // Shift: one 64-bit LOGICAL shift right of the whole accumulator, then
    // the top s bits of every lane (which now hold bits of the lane above,
    // or zeros) are replaced by that lane's sign. The fill mask is the
    // pre-decoded rnd_mhi ("ones below bit s") bit-reversed inside each
    // lane, i.e. pure wiring plus a mode mux -- no extra shifter.
    // Round / sticky: AND with the per-lane masks, OR-reduce each 16-bit
    // segment, then combine segments by mode.
    // Increment: one 67-bit add with a guard bit at each lane boundary,
    // exactly the scheme the MAC adder uses (guard 1 = carry passes,
    // guard 0 = carry is killed), so each lane wraps on its own width.
    // ------------------------------------------------------------------
    logic [15:0] mhi16;      // ones below bit s, one 16-bit lane
    logic [31:0] mhi32;      // one 32-bit lane
    logic [63:0] mhi64;      // one 64-bit lane
    assign mhi16 = rnd_mhi[15:0];
    assign mhi32 = {1'b0, rnd_mhi};
    assign mhi64 = {33'd0, rnd_mhi};

    // Lane-replicated masks (wiring + one 3-way mode mux)
    logic [63:0] r_below, r_sel, r_fill, r_sign;
    logic [15:0] rev16;
    logic [31:0] rev32;
    logic [63:0] rev64;
    always_comb begin
        for (int i = 0; i < 16; i++) rev16[i] = mhi16[15 - i];
        for (int i = 0; i < 32; i++) rev32[i] = mhi32[31 - i];
        for (int i = 0; i < 64; i++) rev64[i] = mhi64[63 - i];
        if (is8) begin
            r_below = {4{mhi16 >> 1}};                     // ones below bit s-1
            r_sel   = {4{mhi16 & ~(mhi16 >> 1)}};          // one-hot at bit s-1
            r_fill  = {4{rev16}};                          // top s bits of the lane
            r_sign  = {{16{acc_q[63]}}, {16{acc_q[47]}}, {16{acc_q[31]}}, {16{acc_q[15]}}};
        end else if (is16) begin
            r_below = {2{mhi32 >> 1}};
            r_sel   = {2{mhi32 & ~(mhi32 >> 1)}};
            r_fill  = {2{rev32}};
            r_sign  = {{32{acc_q[63]}}, {32{acc_q[31]}}};
        end else begin
            r_below = mhi64 >> 1;
            r_sel   = mhi64 & ~(mhi64 >> 1);
            r_fill  = rev64;
            r_sign  = {64{acc_q[63]}};
        end
    end

    // floor = x >>> s inside every lane
    logic [63:0] r_floor;
    assign r_floor = ((acc_q >> rnd_s) & ~r_fill) | (r_sign & r_fill);

    // round and sticky bit of every lane
    logic [3:0] rsel_seg, stk_seg;      // per 16-bit segment
    logic [3:0] r_round, r_sticky, r_q0, r_inc;
    always_comb begin
        for (int k = 0; k < 4; k++) begin
            rsel_seg[k] = |(acc_q[16*k +: 16] & r_sel[16*k +: 16]);
            stk_seg[k]  = |(acc_q[16*k +: 16] & r_below[16*k +: 16]);
        end
        if (is8) begin
            r_round  = rsel_seg;
            r_sticky = stk_seg;
            r_q0     = {r_floor[48], r_floor[32], r_floor[16], r_floor[0]};
        end else if (is16) begin
            r_round  = {1'b0, rsel_seg[3] | rsel_seg[2], 1'b0, rsel_seg[1] | rsel_seg[0]};
            r_sticky = {1'b0, stk_seg[3]  | stk_seg[2],  1'b0, stk_seg[1]  | stk_seg[0]};
            r_q0     = {1'b0, r_floor[32], 1'b0, r_floor[0]};
        end else begin
            r_round  = {3'b0, |rsel_seg};
            r_sticky = {3'b0, |stk_seg};
            r_q0     = {3'b0, r_floor[0]};
        end
        r_inc = r_round & (r_sticky | r_q0);   // unused lanes are 0
    end

    // floor + inc, one segmented incrementer (same guard bits as the MAC)
    logic [66:0] rinc_a, rinc_s;
    logic [63:0] rnd_result;
    assign rinc_a = {r_floor[63:48], g16, r_floor[47:32], g32, r_floor[31:16], g16, r_floor[15:0]};
    assign rinc_s = rinc_a + {15'd0, r_inc[3], 1'b0, 15'd0, r_inc[2], 1'b0, 15'd0, r_inc[1], 1'b0, 15'd0, r_inc[0]};
    assign rnd_result = {rinc_s[66:51], rinc_s[49:34], rinc_s[32:17], rinc_s[15:0]};

    // ------------------------------------------------------------------
    // Execute. act_* were decoded one stage earlier (see "Control
    // pre-decode") and at most one is set, so the next-state select is a
    // flat one-hot AND-OR instead of a chain of if statements: two gate
    // levels after the slowest result instead of one 2:1 mux per
    // instruction type. This select sits inside the accumulator feedback
    // loop (acc_q -> MAC/RND -> select -> acc_q), the path that sets the
    // clock period, and registers cannot be added inside that loop.
    //   CLR selects nothing, which gives 0. NOP, undefined encodings and
    //   invalid cycles set no act_* bit, so hold_* keeps the state.
    // ------------------------------------------------------------------
    logic hold_acc, hold_out;
    assign hold_acc = ~(act_mac | act_pass | act_rnd | act_clr);
    assign hold_out = ~(act_out | act_clr);
    assign acc_d = ({64{act_mac}}  & mac_result)
                 | ({64{act_rnd}}  & rnd_result)
                 | ({64{act_pass}} & pass_result)
                 | ({64{hold_acc}} & acc_q);
    assign out_d = ({32{act_out}}  & out_result)
                 | ({32{hold_out}} & out_q);

    // ------------------------------------------------------------------
    // Registers (asynchronous active-low reset, like instruction_memory)
    // ------------------------------------------------------------------
    always_ff @(posedge clk, negedge rst_n) begin
        if (rst_n == 1'b0) begin
            acc_q <= '0;
            out_q <= '0;
        end else begin
            acc_q <= acc_d;
            out_q <= out_d;
        end
    end

    // END IMPLEMENTATION

endmodule


// ----------------------------------------------------------------------
// Helper modules. They live in this file because dc_synth.tcl reads only
// the files it lists, and make generate_submission zips the logical
// directory, so no new file is needed.
// ----------------------------------------------------------------------

// Clamp one signed W-bit lane into a signed OW-bit lane.
module pe_out_lane #(
    parameter int W  = 16,
    parameter int OW = 8
) (
    input  logic [W-1:0]  x,
    output logic [OW-1:0] y
);
    // x fits in OW bits exactly when bits [W-1:OW-1] are all copies of the sign.
    logic fits;
    assign fits = (&x[W-1:OW-1]) | ~(|x[W-1:OW-1]);

    always_comb begin
        if (fits)        y = x[OW-1:0];
        else if (x[W-1]) y = {1'b1, {(OW-1){1'b0}}};    // below range: most negative
        else             y = {1'b0, {(OW-1){1'b1}}};    // above range: most positive
    end
endmodule
