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
    //   sums + control pre-decode -> product register -> execute (acc_q, out_q)
    //   !! top.sv and buffer.sv must use PE_PIPE_STAGES = PE_LATENCY.
    // Data registers have no reset (ignored while their valid bit is 0).

    localparam int PE_MID_STAGE = 1;              // 1 = register the 8 products
    localparam int PE_LATENCY   = 2 + PE_MID_STAGE;

    logic [`PE_ACCUMULATION_BITWIDTH-1:0] acc_q, acc_d;
    logic [`PE_OUTPUT_BITWIDTH-1:0]       out_q, out_d;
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
    always_ff @(posedge clk) begin
        inst_m <= pe_inst;
        a_m    <= vector_input;
        b_m    <= matrix_input;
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
    // Product sums
    //   L0, L1: the two 16x16 lane products (INT16), the four 8x8 lanes
    //   (INT8, cross products are 0 so no carries cross a lane), and the
    //   phase-0 half of the INT32 product. In INT32 phase 0, L0 is the
    //   unsigned product of the low halves (< 2^32, exact) and L1 the signed
    //   product of the high halves, needed only mod 2^32 at bit 32.
    //   S1: INT32 phase 1, the eight cross products at 16, 24 and 32.
    // ------------------------------------------------------------------
    logic [31:0] L0, L1;
    assign L0 = {q3[15:0], q0[15:0]} + ({{14{q1[17]}}, q1} << 8) + ({{14{q2[17]}}, q2} << 8);
    assign L1 = {q7[15:0], q4[15:0]} + ({{14{q5[17]}}, q5} << 8) + ({{14{q6[17]}}, q6} << 8);

    logic [63:0] S1;
    assign S1 = ({{46{q0[17]}}, q0} << 16) + ({{46{q4[17]}}, q4} << 16)
              + ({{46{q1[17]}}, q1} << 24) + ({{46{q2[17]}}, q2} << 24)
              + ({{46{q5[17]}}, q5} << 24) + ({{46{q6[17]}}, q6} << 24)
              + ({{46{q3[17]}}, q3} << 32) + ({{46{q7[17]}}, q7} << 32);

    logic [63:0] prod;
    assign prod = use_s1_b ? S1 : {L1, L0};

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
    logic [63:0]                   prod_q;

    always_ff @(posedge clk, negedge rst_n) begin
        if (rst_n == 1'b0) {act_mac, act_pass, act_out, act_clr, act_rnd} <= '0;
        else               {act_mac, act_pass, act_out, act_clr, act_rnd} <=
                           {act_mac_b, act_pass_b, act_out_b, act_clr_b, act_rnd_b};
    end
    always_ff @(posedge clk) begin
        is8    <= is8_b;
        is16   <= is16_b;
        is32   <= ~is8_b & ~is16_b;
        rnd_s  <= inst_b.value;
        a_e    <= a_b;
        prod_q <= prod;
    end

    // ------------------------------------------------------------------
    // Execute: serial RND state
    //   rnd_cnt: shifts done so far in the current RND
    //   rnd_r  : per lane, the bit shifted out by the latest shift (round bit)
    //   rnd_st : per lane, OR of all bits shifted out before it (sticky)
    // All three are 0 whenever no RND is in progress.
    // ------------------------------------------------------------------
    logic [4:0] rnd_cnt, rnd_cnt_d;
    logic [3:0] rnd_r, rnd_r_d, rnd_st, rnd_st_d;
    logic       rnd_final;
    logic [3:0] lane_lsb, rnd_inc;
    logic [63:0] acc_shr, rnd_vec;

    assign rnd_final = act_rnd && (rnd_cnt == rnd_s);

    always_comb begin
        // lane LSBs and a one-bit arithmetic right shift of every lane
        if (is8) begin
            lane_lsb = {acc_q[48], acc_q[32], acc_q[16], acc_q[0]};
            acc_shr  = {acc_q[63], acc_q[63:49], acc_q[47], acc_q[47:33],
                        acc_q[31], acc_q[31:17], acc_q[15], acc_q[15:1]};
        end else if (is16) begin
            lane_lsb = {2'b00, acc_q[32], acc_q[0]};
            acc_shr  = {acc_q[63], acc_q[63:33], acc_q[31], acc_q[31:1]};
        end else begin
            lane_lsb = {3'b000, acc_q[0]};
            acc_shr  = {acc_q[63], acc_q[63:1]};
        end
        // round half to even: increment when round & (sticky | lsb of quotient)
        rnd_inc = rnd_r & (rnd_st | lane_lsb);
        if (is8)       rnd_vec = {15'd0, rnd_inc[3], 15'd0, rnd_inc[2], 15'd0, rnd_inc[1], 15'd0, rnd_inc[0]};
        else if (is16) rnd_vec = {31'd0, rnd_inc[1], 31'd0, rnd_inc[0]};
        else           rnd_vec = {63'd0, rnd_inc[0]};
    end

    // ------------------------------------------------------------------
    // Execute: one lane-segmented 64-bit adder, acc_q + (product or RND
    // increment). A guard bit at each lane boundary passes the carry (1) or
    // blocks it (0); the other operand has 0 there.
    //   boundary 16, 48: pass unless INT8      boundary 32: pass only in INT32
    // ------------------------------------------------------------------
    logic [63:0] add_b, add_sum;
    logic [66:0] add_xa, add_xb, add_xs;
    assign add_b   = act_rnd ? rnd_vec : prod_q;
    assign add_xa  = {acc_q[63:48], ~is8, acc_q[47:32], is32, acc_q[31:16], ~is8, acc_q[15:0]};
    assign add_xb  = {add_b[63:48], 1'b0, add_b[47:32], 1'b0, add_b[31:16], 1'b0, add_b[15:0]};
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
    // ------------------------------------------------------------------
    always_comb begin
        acc_d     = acc_q;
        out_d     = out_q;
        rnd_cnt_d = '0;
        rnd_r_d   = '0;
        rnd_st_d  = '0;
        if (act_mac)  acc_d = add_sum;
        if (act_pass) acc_d = pass_result;
        if (act_out)  out_d = out_result;
        if (act_clr) begin
            acc_d = '0;
            out_d = '0;
        end
        if (act_rnd) begin
            if (rnd_final) begin
                acc_d = add_sum;                  // q + rounding increment
            end else begin
                acc_d     = acc_shr;              // one more bit shifted out
                rnd_cnt_d = rnd_cnt + 5'd1;
                rnd_r_d   = lane_lsb;
                rnd_st_d  = rnd_st | rnd_r;
            end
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
        end else begin
            acc_q   <= acc_d;
            out_q   <= out_d;
            rnd_cnt <= rnd_cnt_d;
            rnd_r   <= rnd_r_d;
            rnd_st  <= rnd_st_d;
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
