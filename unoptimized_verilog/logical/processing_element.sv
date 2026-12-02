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
    // Input register stages 1..PE_IN_STAGES
    // ------------------------------------------------------------------
    pe_inst_t                      in_inst [1:PE_IN_STAGES];
    logic [PE_IN_STAGES:1]         in_valid;
    logic [`PE_INPUT_BITWIDTH-1:0] in_a    [1:PE_IN_STAGES];
    logic [`PE_INPUT_BITWIDTH-1:0] in_b    [1:PE_IN_STAGES];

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
        in_b[1]    <= matrix_input;
        for (int k = 2; k <= PE_IN_STAGES; k++) begin
            in_inst[k] <= in_inst[k-1];
            in_a[k]    <= in_a[k-1];
            in_b[k]    <= in_b[k-1];
        end
    end

    // Multiply-stage view of the instruction and operands
    pe_inst_t                      inst_m;
    logic                          valid_m;
    logic [`PE_INPUT_BITWIDTH-1:0] a_m, b_m;    // a = vector (Data0), b = matrix (Data1)
    assign inst_m  = in_inst[PE_IN_STAGES];
    assign valid_m = in_valid[PE_IN_STAGES];
    assign a_m     = in_a[PE_IN_STAGES];
    assign b_m     = in_b[PE_IN_STAGES];

    // ------------------------------------------------------------------
    // Mode decode. Same as before: INT8, INT16, and everything else
    // (INT32, and the unused encoding 3) behaves as INT32.
    // ------------------------------------------------------------------
    logic is8_m, is16_m, is32_m;     // multiply stage
    assign is8_m  = (inst_m.mode == `MODE_INT8);
    assign is16_m = (inst_m.mode == `MODE_INT16);
    assign is32_m = ~is8_m & ~is16_m;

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
    // ------------------------------------------------------------------
    logic signed [16:0] ma0, mb0, ma1, mb1, ma2, mb2, ma3, mb3;

    always_comb begin
        // M0: low halves
        if (is8_m)       begin ma0 = {{9{a_m[7]}},  a_m[7:0]};
                             mb0 = {{9{b_m[7]}},  b_m[7:0]};  end
        else if (is16_m) begin ma0 = {a_m[15], a_m[15:0]};
                             mb0 = {b_m[15], b_m[15:0]};      end
        else           begin ma0 = {1'b0, a_m[15:0]};
                             mb0 = {1'b0, b_m[15:0]};                  end

        // M1: ah * bl in INT32, lane 1 in INT8
        if (is8_m)       begin ma1 = {{9{a_m[15]}}, a_m[15:8]};
                             mb1 = {{9{b_m[15]}}, b_m[15:8]}; end
        else           begin ma1 = {a_m[31], a_m[31:16]};
                             mb1 = {1'b0, b_m[15:0]};                  end

        // M2: al * bh in INT32, lane 3 in INT8
        if (is8_m)       begin ma2 = {{9{a_m[31]}}, a_m[31:24]};
                             mb2 = {{9{b_m[31]}}, b_m[31:24]}; end
        else           begin ma2 = {1'b0, a_m[15:0]};
                             mb2 = {b_m[31], b_m[31:16]};     end

        // M3: high halves (INT32, INT16 lane 1), lane 2 in INT8
        if (is8_m)       begin ma3 = {{9{a_m[23]}}, a_m[23:16]};
                             mb3 = {{9{b_m[23]}}, b_m[23:16]}; end
        else           begin ma3 = {a_m[31], a_m[31:16]};
                             mb3 = {b_m[31], b_m[31:16]};     end
    end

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


    logic is8_b, is16_b, is32_b;     // stage B
    assign is8_b  = (inst_b.mode == `MODE_INT8);
    assign is16_b = (inst_b.mode == `MODE_INT16);
    assign is32_b = ~is8_b & ~is16_b;

    // ------------------------------------------------------------------
    // Stage B: lane-aligned product word, built from the half-products with
    // ONE carry-propagate add per mode (instead of resolving each product,
    // muxing, then adding the cross terms: three adds in a row).
    // Each full product is Mi = pli + phi*2^9 (exact in 34 signed bits).
    //
    //   INT32 (and mode 3): a*b = M0 + (M1 + M2)*2^16 + M3*2^32  (mod 2^64)
    //     written as a single sum of the eight sign-extended half-products,
    //     so synthesis builds one compressor tree and one 64-bit adder.
    //     (M0 = al*bl is in [0, 2^32), so this equals the old
    //     {M3[31:0], M0[31:0]} + (M1 + M2)*2^16.)
    //   INT8 : {lane3, lane2, lane1, lane0} = {M2, M3, M1, M0}[15:0]
    //   INT16: {lane1, lane0} = {M3[31:0], M0[31:0]}
    //     Both are pl + (ph << 9) per lane, done with one 2-operand adder
    //     that has a guard bit at each lane boundary (1 = pass the carry,
    //     0 = block it), the same technique as the MAC adder below.
    // ------------------------------------------------------------------
    // 64-bit sign extensions of pl and of ph*2^9
    logic [63:0] epl0, epl1, epl2, epl3, eph0, eph1, eph2, eph3;
    assign epl0 = {{37{pl0[26]}}, pl0};
    assign epl1 = {{37{pl1[26]}}, pl1};
    assign epl2 = {{37{pl2[26]}}, pl2};
    assign epl3 = {{37{pl3[26]}}, pl3};
    assign eph0 = {{30{ph0[24]}}, ph0, 9'd0};
    assign eph1 = {{30{ph1[24]}}, ph1, 9'd0};
    assign eph2 = {{30{ph2[24]}}, ph2, 9'd0};
    assign eph3 = {{30{ph3[24]}}, ph3, 9'd0};

    logic [63:0] prod32;
    assign prod32 = epl0 + eph0
                  + ((epl1 + eph1 + epl2 + eph2) << 16)
                  + ((epl3 + eph3) << 32);

    // Segmented modes: operands placed in their lanes
    logic [63:0] seg_x, seg_y;
    assign seg_x = is8_b ? {pl2[15:0], pl3[15:0], pl1[15:0], pl0[15:0]}
                         : {epl3[31:0], epl0[31:0]};
    assign seg_y = is8_b ? {ph2[6:0], 9'd0, ph3[6:0], 9'd0, ph1[6:0], 9'd0, ph0[6:0], 9'd0}
                         : {eph3[31:0], eph0[31:0]};
    // Guard bits: boundaries 16 and 48 pass the carry in INT16, block it in
    // INT8; boundary 32 always blocks it (it separates lanes in both modes).
    logic        sg16;
    logic [66:0] seg_s;
    logic [63:0] prod_seg;
    assign sg16     = ~is8_b;
    assign seg_s    = {seg_x[63:48], sg16, seg_x[47:32], 1'b0, seg_x[31:16], sg16, seg_x[15:0]}
                    + {seg_y[63:48], 1'b0, seg_y[47:32], 1'b0, seg_y[31:16], 1'b0, seg_y[15:0]};
    assign prod_seg = {seg_s[66:51], seg_s[49:34], seg_s[32:17], seg_s[15:0]};

    logic [63:0] prod;
    assign prod = is32_b ? prod32 : prod_seg;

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
    logic                          rnd_s_ge16;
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
        rnd_s_ge16 <= inst_b.value[4];        // s >= 16: INT8 lanes round to 0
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
    // RND: divide each accumulator lane by 2**value, round to nearest,
    // ties to even. The shift amount is the 5-bit value field; its masks
    // were pre-decoded in the multiply stage (rnd_mhi = ones below bit s).
    // ------------------------------------------------------------------
    logic [63:0] rnd8, rnd16, rnd32, rnd_result;
    generate
        for (g = 0; g < 4; g++) begin : g_rnd8
            pe_rnd_lane #(.W(16)) u_lane (.x(acc_q[16*g +: 16]), .s(rnd_s), .mhi(rnd_mhi[15:0]),
                                          .zero(rnd_s_ge16), .y(rnd8[16*g +: 16]));
        end
        for (g = 0; g < 2; g++) begin : g_rnd16
            pe_rnd_lane #(.W(32)) u_lane (.x(acc_q[32*g +: 32]), .s(rnd_s), .mhi({1'b0, rnd_mhi}),
                                          .zero(1'b0), .y(rnd16[32*g +: 32]));
        end
    endgenerate
    pe_rnd_lane #(.W(64)) u_rnd32 (.x(acc_q), .s(rnd_s), .mhi({33'd0, rnd_mhi}),
                                   .zero(1'b0), .y(rnd32));

    always_comb begin
        if (is8)       rnd_result = rnd8;
        else if (is16) rnd_result = rnd16;
        else           rnd_result = rnd32;
    end

    // ------------------------------------------------------------------
    // Execute. act_* were decoded one stage earlier (see "Control
    // pre-decode"); at most one is set. NOP and undefined encodings set
    // none of them, so the state is held, as is everything when the
    // instruction was not valid.
    // ------------------------------------------------------------------
    always_comb begin
        acc_d = acc_q;
        out_d = out_q;
        if (act_rnd)  acc_d = rnd_result;
        if (act_mac)  acc_d = mac_result;
        if (act_pass) acc_d = pass_result;
        if (act_out)  out_d = out_result;
        if (act_clr) begin
            acc_d = '0;
            out_d = '0;
        end
    end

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


// Divide one signed W-bit lane by 2**s, rounding to nearest, ties to even.
//   floor     = x >>> s
//   round bit = bit (s-1) of x        (the first bit shifted out)
//   sticky    = OR of bits [s-2:0]    (everything below it)
//   increment = round & (sticky | floor[0])
// mhi = ones below bit s (pre-decoded from s), so
//   ones below bit s-1 = mhi >> 1      and    one-hot bit s-1 = mhi & ~(mhi >> 1)
// Both are 0 when s = 0, which gives round = sticky = 0 (no rounding).
// zero = 1 when s >= W: the true quotient lies in [-0.5, 0.5), which rounds to 0.
module pe_rnd_lane #(
    parameter int W = 16
) (
    input  logic [W-1:0] x,
    input  logic [4:0]   s,
    input  logic [W-1:0] mhi,
    input  logic         zero,
    output logic [W-1:0] y
);
    logic signed [W-1:0] q;
    logic [W-1:0]        below_mask, round_sel;
    logic                round_bit, sticky, inc;

    always_comb begin
        q          = $signed(x) >>> s;
        below_mask = mhi >> 1;                     // ones below bit s-1
        round_sel  = mhi & ~below_mask;            // one-hot at bit s-1
        round_bit  = |(x & round_sel);
        sticky     = |(x & below_mask);
        inc        = round_bit & (sticky | q[0]);

        if (zero) y = '0;
        else      y = q + {{(W-1){1'b0}}, inc};
    end
endmodule
