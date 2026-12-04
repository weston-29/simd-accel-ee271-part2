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
    // Byte-multiplier PE (redesign "B").
    //
    // Lanes (lane 0 = least significant), all signed two's complement:
    //   INT8 : 4 lanes, 8-bit in, 16-bit accumulator lane, 8-bit out
    //   INT16: 2 lanes, 16 / 32 / 16
    //   INT32: 1 lane,  32 / 64 / 32      (mode encoding 3 behaves as INT32)
    //
    // Arithmetic: eight signed 9x9 multipliers. Each 32-bit operand is split
    // into bytes; a byte is extended to 9 bits with its sign (when it is the
    // top byte of a lane in the current mode) or with 0 (a lower byte), so one
    // multiplier handles signed and unsigned bytes. The byte product (i,j)
    // always belongs at bit 8*(i+j), in every mode.
    //   INT8 : 4 products (i,i) per MAC                       -> 1 cycle
    //   INT16: 8 products, (i,j) within each 16-bit lane       -> 1 cycle
    //   INT32: 16 products -> 2 cycles. Phase 0 computes the same 8 pairs as
    //          INT16, phase 1 the 8 cross pairs, and each phase is added to
    //          the accumulator (a*b = phase-0 sum + phase-1 sum, mod 2^64).
    //   The controller holds every INT32 MAC for exactly 2 cycles; the PE
    //   tracks the phase itself (it restarts at 0 after any other cycle).
    //
    // RND is serial: a shift of s takes s+1 cycles (s one-bit shifts of every
    // lane, then one rounding increment through the MAC adder). The
    // controller holds an RND for s+1 cycles. RND does not occur in the
    // compiled test programs, so this costs no test cycles.
    //
    // Pipeline (PE_LATENCY cycles from input to the accumulator update):
    //   input register -> multipliers [-> optional mid register] -> product
    //   sums in carry-save form + control pre-decode -> product register
    //   (two vectors, ps_q + pc_q) -> execute (acc_q, out_q)
    //
    // Carry-save MAC: the product is never resolved by its own carry-propagate
    // adder. The product sums end in two vectors whose sum is the product word
    // (mod 2^W in every lane), both are registered, and the execute stage
    // compresses acc_q + ps_q + pc_q with one row of full adders before the
    // single lane-segmented carry-propagate adder. Carries of that row are
    // dropped at the lane boundaries of the current mode.
    //   !! top.sv and buffer.sv must use PE_PIPE_STAGES = PE_LATENCY.
    // Data registers have no reset (ignored while their valid bit is 0).

    localparam int PE_MID_STAGE = 0;              // 1 = register the 8 products
    localparam int PE_LATENCY   = 2 + PE_MID_STAGE;
    localparam int PE_USE_DW_TREE = 1;            // S1 compressor: 1 = DesignWare DW02_tree, 0 = hand-written

    logic [`PE_ACCUMULATION_BITWIDTH-1:0] acc_q;
    logic [`PE_OUTPUT_BITWIDTH-1:0]       out_q;
    assign vector_output = out_q;

    // ------------------------------------------------------------------
    // Input register
    // ------------------------------------------------------------------
    pe_inst_t                      inst_m;
    logic                          valid_m;
    logic [`PE_INPUT_BITWIDTH-1:0] a_m, b_m;     // a = vector (Data0), b = matrix (Data1)

    always_ff @(posedge clk, negedge rst_n) begin
        if (rst_n == 1'b0) valid_m <= 1'b0;
        else               valid_m <= pe_inst_valid;
    end
    // Load enables (exposed for clock gating). inst_m loads on every valid
    // cycle; the operands load only for the two instructions that read
    // them (MAC reads A and B, PASS reads A). Every later use of inst_m is
    // qualified by valid_m, and stale operands only reach products that no
    // instruction uses.
    logic in_en, opnd_en;
    assign in_en   = pe_inst_valid;
    assign opnd_en = pe_inst_valid && (pe_inst.opcode == `PE_MAC_OPCODE)
                     && ((pe_inst.value == `PE_MAC_VALUE) || (pe_inst.value == `PE_PASS_VALUE));
    always_ff @(posedge clk) begin
        if (in_en)   inst_m <= pe_inst;
        if (opnd_en) a_m    <= vector_input;
        if (opnd_en) b_m    <= matrix_input;
    end

    // ------------------------------------------------------------------
    // Multiply stage
    // ------------------------------------------------------------------
    logic is8_m, is16_m, is32_m, mac32_m;
    assign is8_m   = (inst_m.mode == `MODE_INT8);
    assign is16_m  = (inst_m.mode == `MODE_INT16);
    assign is32_m  = ~is8_m & ~is16_m;
    assign mac32_m = valid_m && is32_m && (inst_m.opcode == `PE_MAC_OPCODE)
                             && (inst_m.value  == `PE_MAC_VALUE);

    // INT32 MAC phase: 0 on the first cycle of each held pair, 1 on the second.
    logic phase;
    always_ff @(posedge clk, negedge rst_n) begin
        if (rst_n == 1'b0) phase <= 1'b0;
        else               phase <= mac32_m ? ~phase : 1'b0;
    end

    // Which bytes are signed (the top byte of a lane) in this mode
    logic [3:0] sgn;
    assign sgn = is8_m ? 4'b1111 : (is16_m ? 4'b1010 : 4'b1000);

    // A bytes are fixed per multiplier. B bytes: byte j in phase 0, byte j^2
    // in phase 1 (only INT32 ever has phase 1).
    logic signed [8:0] ea0, ea1, ea2, ea3;           // A bytes, 9-bit
    logic signed [8:0] eb0, eb1, eb2, eb3;           // selected B bytes, 9-bit
    logic signed [8:0] ea0x, ea1x, ea2x, ea3x;       // A bytes for the cross multipliers (0 in INT8)
    always_comb begin
        ea0 = {sgn[0] & a_m[7],  a_m[7:0]};
        ea1 = {sgn[1] & a_m[15], a_m[15:8]};
        ea2 = {sgn[2] & a_m[23], a_m[23:16]};
        ea3 = {sgn[3] & a_m[31], a_m[31:24]};
        eb0 = phase ? {sgn[2] & b_m[23], b_m[23:16]} : {sgn[0] & b_m[7],  b_m[7:0]};
        eb1 = phase ? {sgn[3] & b_m[31], b_m[31:24]} : {sgn[1] & b_m[15], b_m[15:8]};
        eb2 = phase ? {sgn[0] & b_m[7],  b_m[7:0]}   : {sgn[2] & b_m[23], b_m[23:16]};
        eb3 = phase ? {sgn[1] & b_m[15], b_m[15:8]}  : {sgn[3] & b_m[31], b_m[31:24]};
        ea0x = is8_m ? 9'sd0 : ea0;
        ea1x = is8_m ? 9'sd0 : ea1;
        ea2x = is8_m ? 9'sd0 : ea2;
        ea3x = is8_m ? 9'sd0 : ea3;
    end

    //            phase 0   phase 1
    //   M0 a0*b  (0,0)     (0,2)
    //   M1 a0*b  (0,1)     (0,3)     cross (0 in INT8)
    //   M2 a1*b  (1,0)     (1,2)     cross (0 in INT8)
    //   M3 a1*b  (1,1)     (1,3)
    //   M4 a2*b  (2,2)     (2,0)
    //   M5 a2*b  (2,3)     (2,1)     cross (0 in INT8)
    //   M6 a3*b  (3,2)     (3,0)     cross (0 in INT8)
    //   M7 a3*b  (3,3)     (3,1)
    logic signed [17:0] p0, p1, p2, p3, p4, p5, p6, p7;
    assign p0 = ea0  * eb0;
    assign p1 = ea0x * eb1;
    assign p2 = ea1x * eb0;
    assign p3 = ea1  * eb1;
    assign p4 = ea2  * eb2;
    assign p5 = ea2x * eb3;
    assign p6 = ea3x * eb2;
    assign p7 = ea3  * eb3;

    // ------------------------------------------------------------------
    // Optional register between the multipliers and the product sums
    // ------------------------------------------------------------------
    logic signed [17:0]            q0, q1, q2, q3, q4, q5, q6, q7;
    logic                          use_s1_b;     // this cycle is INT32 phase 1
    pe_inst_t                      inst_b;
    logic                          valid_b;
    logic [`PE_INPUT_BITWIDTH-1:0] a_b;

    generate
        if (PE_MID_STAGE != 0) begin : g_mid
            always_ff @(posedge clk, negedge rst_n) begin
                if (rst_n == 1'b0) valid_b <= 1'b0;
                else               valid_b <= valid_m;
            end
            always_ff @(posedge clk) begin
                {q0, q1, q2, q3, q4, q5, q6, q7} <= {p0, p1, p2, p3, p4, p5, p6, p7};
                use_s1_b <= is32_m & phase;
                inst_b   <= inst_m;
                a_b      <= a_m;
            end
        end else begin : g_nomid
            assign {q0, q1, q2, q3, q4, q5, q6, q7} = {p0, p1, p2, p3, p4, p5, p6, p7};
            assign use_s1_b = is32_m & phase;
            assign inst_b   = inst_m;
            assign valid_b  = valid_m;
            assign a_b      = a_m;
        end
    endgenerate

    // ------------------------------------------------------------------
    // Product sums, in carry-save form (two vectors per word, no carry chain)
    //   L0, L1: the two 16x16 lane products (INT16), the four 8x8 lanes
    //   (INT8: cross products are 0, so the carry vectors are exactly 0 and
    //   no lane sees another), and the phase-0 half of the INT32 product. In
    //   INT32 phase 0, L0 is the unsigned product of the low halves: all three
    //   inputs are >= 0 and sum to < 2^32, so dropping the carry out of bit 31
    //   loses nothing. L1 is needed only mod 2^32.
    //   S1: INT32 phase 1, the eight cross products at 16, 24 and 32, as one
    //   64-bit lane (only the sum of the two vectors mod 2^64 matters).
    // ------------------------------------------------------------------
    logic [31:0] l0x, l0y, l0z, l0_s, l0_c;
    logic [31:0] l1x, l1y, l1z, l1_s, l1_c;
    assign l0x  = {q3[15:0], q0[15:0]};
    assign l0y  = {{14{q1[17]}}, q1} << 8;
    assign l0z  = {{14{q2[17]}}, q2} << 8;
    assign l1x  = {q7[15:0], q4[15:0]};
    assign l1y  = {{14{q5[17]}}, q5} << 8;
    assign l1z  = {{14{q6[17]}}, q6} << 8;
    assign l0_s = l0x ^ l0y ^ l0z;
    assign l0_c = {((l0x[30:0] & l0y[30:0]) | (l0x[30:0] & l0z[30:0]) | (l0y[30:0] & l0z[30:0])), 1'b0};
    assign l1_s = l1x ^ l1y ^ l1z;
    assign l1_c = {((l1x[30:0] & l1y[30:0]) | (l1x[30:0] & l1z[30:0]) | (l1y[30:0] & l1z[30:0])), 1'b0};

    logic [63:0] s1_in [8];
    assign s1_in[0] = {{46{q0[17]}}, q0} << 16;
    assign s1_in[1] = {{46{q4[17]}}, q4} << 16;
    assign s1_in[2] = {{46{q1[17]}}, q1} << 24;
    assign s1_in[3] = {{46{q2[17]}}, q2} << 24;
    assign s1_in[4] = {{46{q5[17]}}, q5} << 24;
    assign s1_in[5] = {{46{q6[17]}}, q6} << 24;
    assign s1_in[6] = {{46{q3[17]}}, q3} << 32;
    assign s1_in[7] = {{46{q7[17]}}, q7} << 32;

    logic [63:0] s1_o0, s1_o1;                   // s1_o0 + s1_o1 = S1 (mod 2^64)
    generate
        if (PE_USE_DW_TREE != 0) begin : g_dw_tree
            DW02_tree #(.num_inputs(8), .input_width(64)) u_s1_tree (
                .INPUT({s1_in[7], s1_in[6], s1_in[5], s1_in[4],
                        s1_in[3], s1_in[2], s1_in[1], s1_in[0]}),
                .OUT0(s1_o0),
                .OUT1(s1_o1)
            );
        end else begin : g_hand_tree
            // 8 -> 2 with four rows of full adders
            logic [63:0] r1s, r1c, r2s, r2c, r3s, r3c, r4s, r4c, r5s, r5c;
            pe_csa64 u_r1 (.a(s1_in[0]), .b(s1_in[1]), .c(s1_in[2]), .s(r1s), .cy(r1c));
            pe_csa64 u_r2 (.a(s1_in[3]), .b(s1_in[4]), .c(s1_in[5]), .s(r2s), .cy(r2c));
            pe_csa64 u_r3 (.a(r1s),      .b(r1c),      .c(r2s),      .s(r3s), .cy(r3c));
            pe_csa64 u_r4 (.a(r2c),      .b(s1_in[6]), .c(s1_in[7]), .s(r4s), .cy(r4c));
            pe_csa64 u_r5 (.a(r3s),      .b(r3c),      .c(r4s),      .s(r5s), .cy(r5c));
            pe_csa64 u_r6 (.a(r5s),      .b(r5c),      .c(r4c),      .s(s1_o0), .cy(s1_o1));
        end
    endgenerate

    logic [63:0] prod_s, prod_c;
    assign prod_s = use_s1_b ? s1_o0 : {l1_s, l0_s};
    assign prod_c = use_s1_b ? s1_o1 : {l1_c, l0_c};

    // ------------------------------------------------------------------
    // Control pre-decode (registered with the product). act_* = valid AND
    // "this instruction is X"; at most one is set. RND is the only
    // instruction identified by the OPCODE field; the others have opcode 0
    // and are identified by the VALUE field.
    // ------------------------------------------------------------------
    logic act_mac_b, act_pass_b, act_out_b, act_clr_b, act_rnd_b;
    logic is8_b, is16_b;
    always_comb begin
        is8_b      = (inst_b.mode == `MODE_INT8);
        is16_b     = (inst_b.mode == `MODE_INT16);
        act_rnd_b  = valid_b && (inst_b.opcode == `PE_RND_OPCODE);
        act_mac_b  = valid_b && (inst_b.opcode == `PE_MAC_OPCODE) && (inst_b.value == `PE_MAC_VALUE);
        act_pass_b = valid_b && (inst_b.opcode == `PE_MAC_OPCODE) && (inst_b.value == `PE_PASS_VALUE);
        act_out_b  = valid_b && (inst_b.opcode == `PE_MAC_OPCODE) && (inst_b.value == `PE_OUT_VALUE);
        act_clr_b  = valid_b && (inst_b.opcode == `PE_MAC_OPCODE) && (inst_b.value == `PE_CLR_VALUE);
    end

    // ------------------------------------------------------------------
    // Product register
    // ------------------------------------------------------------------
    logic                          act_mac, act_pass, act_out, act_clr, act_rnd;
    logic                          is8, is16, is32;           // execute-stage mode, one-hot
    logic [4:0]                    rnd_s;
    logic [`PE_INPUT_BITWIDTH-1:0] a_e;
    logic [63:0]                   ps_q, pc_q;  // product word = ps_q + pc_q (per lane)

    always_ff @(posedge clk, negedge rst_n) begin
        if (rst_n == 1'b0) {act_mac, act_pass, act_out, act_clr, act_rnd} <= '0;
        else               {act_mac, act_pass, act_out, act_clr, act_rnd} <=
                           {act_mac_b, act_pass_b, act_out_b, act_clr_b, act_rnd_b};
    end
    // Load enables (exposed for clock gating):
    //   mode and shift: every valid instruction (only valid ones use them)
    //   a_e: PASS only (its only reader)
    //   ps_q, pc_q: MAC (the product) and RND (zero). So the product
    //   registers are 0 during every RND, and the RND increment can be ORed
    //   into the adder operand instead of selected with a 128-bit mux.
    logic prod_en;
    assign prod_en = act_mac_b | act_rnd_b;
    always_ff @(posedge clk) begin
        if (valid_b) begin
            is8    <= is8_b;
            is16   <= is16_b;
            is32   <= ~is8_b & ~is16_b;
            rnd_s  <= inst_b.value;
        end
        if (act_pass_b) a_e  <= a_b;
        if (prod_en) begin
            ps_q   <= act_mac_b ? prod_s : 64'd0;
            pc_q   <= act_mac_b ? prod_c : 64'd0;
        end
    end

    // ------------------------------------------------------------------
    // Execute: serial RND state
    //   rnd_cnt: shifts done so far in the current RND
    //   rnd_r  : per lane, the bit shifted out by the latest shift (round bit)
    //   rnd_st : per lane, OR of all bits shifted out before it (sticky)
    //   rnd_l  : per lane, the LSB of the accumulator after the latest shift
    //            (bit 1 of the lane before it), so the final rounding step
    //            reads only registers, not acc_q
    // All four are 0 whenever no RND is in progress, so rnd_vec is 0 too.
    // ------------------------------------------------------------------
    logic [4:0] rnd_cnt, rnd_cnt_d;
    logic [3:0] rnd_r, rnd_r_d, rnd_st, rnd_st_d, rnd_l, rnd_l_d;
    logic [3:0] lane_lsb1;
    logic       rnd_final;
    logic [3:0] lane_lsb, rnd_inc;
    logic [63:0] acc_shr, rnd_vec;

    assign rnd_final = act_rnd && (rnd_cnt == rnd_s);

    always_comb begin
        // lane LSBs and a one-bit arithmetic right shift of every lane
        if (is8) begin
            lane_lsb = {acc_q[48], acc_q[32], acc_q[16], acc_q[0]};
            lane_lsb1 = {acc_q[49], acc_q[33], acc_q[17], acc_q[1]};
            acc_shr  = {acc_q[63], acc_q[63:49], acc_q[47], acc_q[47:33],
                        acc_q[31], acc_q[31:17], acc_q[15], acc_q[15:1]};
        end else if (is16) begin
            lane_lsb = {2'b00, acc_q[32], acc_q[0]};
            lane_lsb1 = {2'b00, acc_q[33], acc_q[1]};
            acc_shr  = {acc_q[63], acc_q[63:33], acc_q[31], acc_q[31:1]};
        end else begin
            lane_lsb = {3'b000, acc_q[0]};
            lane_lsb1 = {3'b000, acc_q[1]};
            acc_shr  = {acc_q[63], acc_q[63:1]};
        end
        // round half to even: increment when round & (sticky | lsb of quotient)
        // (rnd_l equals the current lane LSBs whenever rnd_r can be nonzero)
        rnd_inc = rnd_r & (rnd_st | rnd_l);
        if (is8)       rnd_vec = {15'd0, rnd_inc[3], 15'd0, rnd_inc[2], 15'd0, rnd_inc[1], 15'd0, rnd_inc[0]};
        else if (is16) rnd_vec = {31'd0, rnd_inc[1], 31'd0, rnd_inc[0]};
        else           rnd_vec = {63'd0, rnd_inc[0]};
    end

    // ------------------------------------------------------------------
    // Execute: acc_q + (product, as ps_q + pc_q, or the RND increment).
    // One row of full adders compresses the three operands to two; its carry
    // vector is cleared at the lane boundaries of the current mode (a carry
    // out of a lane's top bit is dropped). Then one lane-segmented 64-bit
    // adder: a guard bit at each lane boundary passes the carry (1) or blocks
    // it (0); the other operand has 0 there.
    //   boundary 16, 48: pass unless INT8      boundary 32: pass only in INT32
    // ------------------------------------------------------------------
    logic [63:0] csa_b, csa_d, csa_s, csa_m, csa_c, add_sum;
    logic [66:0] add_xa, add_xb, add_xs;
    assign csa_b   = ps_q | rnd_vec;   // ps_q = 0 in RND; rnd_vec = 0 outside RND
    assign csa_d   = pc_q;
    assign csa_s   = acc_q ^ csa_b ^ csa_d;
    assign csa_m   = (acc_q & csa_b) | (acc_q & csa_d) | (csa_b & csa_d);
    always_comb begin
        csa_c     = {csa_m[62:0], 1'b0};
        csa_c[16] = csa_m[15] & ~is8;
        csa_c[32] = csa_m[31] & is32;
        csa_c[48] = csa_m[47] & ~is8;
    end
    assign add_xa  = {csa_s[63:48], ~is8, csa_s[47:32], is32, csa_s[31:16], ~is8, csa_s[15:0]};
    assign add_xb  = {csa_c[63:48], 1'b0, csa_c[47:32], 1'b0, csa_c[31:16], 1'b0, csa_c[15:0]};
    assign add_xs  = add_xa + add_xb;
    assign add_sum = {add_xs[66:51], add_xs[49:34], add_xs[32:17], add_xs[15:0]};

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
    // OUT: clamp each accumulator lane to the signed range of its output lane.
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
    // Execute. At most one act_* is set. NOP, undefined encodings and
    // invalid cycles hold all state. Only OUT and CLR change out_q.
    // The next accumulator value is a one-hot AND-OR (the adder output is
    // two gate levels from acc_q), and both registers have explicit load
    // enables so clock gating replaces the hold path.
    // ------------------------------------------------------------------
    logic        acc_en, out_en, sel_add, sel_shr;
    logic [63:0] acc_nx;
    logic [31:0] out_nx;
    assign sel_add = act_mac | rnd_final;
    assign sel_shr = act_rnd & ~rnd_final;
    assign acc_en  = act_mac | act_pass | act_clr | act_rnd;
    assign out_en  = act_out | act_clr;
    assign acc_nx  = ({64{sel_add}}  & add_sum)
                   | ({64{act_pass}} & pass_result)
                   | ({64{sel_shr}}  & acc_shr);           // CLR: 0
    assign out_nx  = {32{act_out}} & out_result;          // CLR: 0

    always_comb begin
        rnd_cnt_d = '0;
        rnd_r_d   = '0;
        rnd_st_d  = '0;
        rnd_l_d   = '0;
        if (sel_shr) begin
            rnd_cnt_d = rnd_cnt + 5'd1;
            rnd_r_d   = lane_lsb;
            rnd_st_d  = rnd_st | rnd_r;
            rnd_l_d   = lane_lsb1;
        end
    end

    // ------------------------------------------------------------------
    // State registers (asynchronous active-low reset)
    // ------------------------------------------------------------------
    always_ff @(posedge clk, negedge rst_n) begin
        if (rst_n == 1'b0) begin
            acc_q   <= '0;
            out_q   <= '0;
            rnd_cnt <= '0;
            rnd_r   <= '0;
            rnd_st  <= '0;
            rnd_l   <= '0;
        end else begin
            if (acc_en) acc_q <= acc_nx;
            if (out_en) out_q <= out_nx;
            rnd_cnt <= rnd_cnt_d;
            rnd_r   <= rnd_r_d;
            rnd_st  <= rnd_st_d;
            rnd_l   <= rnd_l_d;
        end
    end

    // END IMPLEMENTATION

endmodule


// ----------------------------------------------------------------------
// Helper module (kept in this file because dc_synth.tcl reads only the
// files it lists).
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


// Full-adder row: three 64-bit vectors -> sum and carry (carry already
// shifted to its weight; the carry out of bit 63 is dropped, i.e. mod 2^64).
module pe_csa64 (
    input  logic [63:0] a, b, c,
    output logic [63:0] s, cy
);
    logic [63:0] m;
    assign s  = a ^ b ^ c;
    assign m  = (a & b) | (a & c) | (b & c);
    assign cy = {m[62:0], 1'b0};
endmodule

`ifndef SYNTHESIS
// Simulation-only stand-in for the DesignWare Wallace-tree compressor.
// Design Compiler defines SYNTHESIS and uses the real DW02_tree from
// dw_foundation.sldb instead. Only OUT0 + OUT1 (mod 2^input_width) is
// specified; this model deliberately splits the sum unevenly so that the
// simulation exercises both vectors.
module DW02_tree #(
    parameter int num_inputs  = 8,
    parameter int input_width = 8,
    parameter int verif_en    = 1
) (
    input  logic [num_inputs*input_width-1:0] INPUT,
    output logic [input_width-1:0]            OUT0,
    output logic [input_width-1:0]            OUT1
);
    logic [input_width-1:0] sum;
    always_comb begin
        sum = '0;
        for (int i = 0; i < num_inputs; i++)
            sum = sum + INPUT[i*input_width +: input_width];
        OUT1 = (INPUT[input_width-1:0] ^ INPUT[(num_inputs-1)*input_width +: input_width])
               & {(input_width/2){2'b10}};
        OUT0 = sum - OUT1;
    end
endmodule
`endif
