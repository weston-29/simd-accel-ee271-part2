`timescale 1ns / 1ps
`include "defines.sv"

// Self-checking random test for processing_element.
// Plusargs:  +VEC_FILE=<hex file from gen_pe_vectors.py>   +NVEC=<number of lines>
//
// Each vector is one instruction:
//   {valid[1], opcode[2], mode[2], value[5], A[32], B[32], exp_acc[64], exp_out[32]}
// Inputs are applied on the falling edge; results are checked just after the
// rising edge.
//
// Multi-cycle instructions are held exactly as the controller holds them:
//   INT32 MAC (mode INT32 or the unused encoding 3): 2 cycles
//   RND with shift s: s+1 cycles
//   everything else, and every vector with valid = 0: 1 cycle
// A vector's expected state is checked LAT cycles after its LAST cycle, where
// LAT is the PE's PE_LATENCY localparam (override with +LAT=<n>). Results in
// the middle of a multi-cycle instruction are not checked. LAT extra idle
// cycles (valid = 0) drain the pipeline at the end.

module tb_pe_rand;

    localparam int VW      = 170;
    localparam int MAX_VEC = 1500000;
    localparam int QD      = 256;                 // scoreboard depth (> LAT)

    logic clk = 1'b0;
    logic rst_n;
    pe_inst_t           pe_inst;
    logic               pe_inst_valid;
    logic [`PE_INPUT_BITWIDTH-1:0]  vector_input, matrix_input;
    wire  [`PE_OUTPUT_BITWIDTH-1:0] vector_output;

    processing_element dut (
        .clk(clk), .rst_n(rst_n),
        .pe_inst(pe_inst), .pe_inst_valid(pe_inst_valid),
        .vector_input(vector_input), .matrix_input(matrix_input),
        .vector_output(vector_output)
    );

    always #5 clk = ~clk;

    logic [VW-1:0] vec [0:MAX_VEC-1];
    string         vec_file;
    integer        nvec, errors, i, h, k, lat, cyc, checked;

    // scoreboard: check vector sb_idx[] at cycle sb_cyc[]
    integer sb_cyc [0:QD-1];
    integer sb_idx [0:QD-1];
    integer sb_head, sb_tail;

    logic        v;
    logic [1:0]  op, mode;
    logic [4:0]  val;
    logic [31:0] a, b, exp_out;
    logic [63:0] exp_acc;

    function automatic integer hold_cycles(input logic vv, input logic [1:0] oo,
                                           input logic [1:0] mm, input logic [4:0] xx);
        if (!vv)                                                      return 1;
        if (oo == `PE_RND_OPCODE)                                     return xx + 1;
        if (oo == `PE_MAC_OPCODE && xx == `PE_MAC_VALUE &&
            mm != `MODE_INT8 && mm != `MODE_INT16)                    return 2;
        return 1;
    endfunction

    // one clock: wait for the rising edge, then run any checks due this cycle
    task automatic tick();
        logic        cv;
        logic [1:0]  cop, cmode;
        logic [4:0]  cval;
        logic [31:0] ca, cb, cexp_out;
        logic [63:0] cexp_acc;
        @(posedge clk);
        #1;
        while (sb_head != sb_tail && sb_cyc[sb_head % QD] == cyc) begin
            {cv, cop, cmode, cval, ca, cb, cexp_acc, cexp_out} = vec[sb_idx[sb_head % QD]];
            checked++;
            if (dut.acc_q !== cexp_acc || vector_output !== cexp_out) begin
                errors++;
                if (errors <= 5) begin
                    $display("MISMATCH at vector %0d: valid=%0b opcode=%0d mode=%0d value=%0d",
                             sb_idx[sb_head % QD], cv, cop, cmode, cval);
                    $display("   A=%h B=%h", ca, cb);
                    $display("   acc expected %h got %h", cexp_acc, dut.acc_q);
                    $display("   out expected %h got %h", cexp_out, vector_output);
                end
            end
            sb_head++;
        end
        cyc++;
    endtask

    initial begin
        errors = 0; checked = 0; cyc = 0; sb_head = 0; sb_tail = 0;
        if (!$value$plusargs("VEC_FILE=%s", vec_file)) $fatal(1, "+VEC_FILE not given");
        if (!$value$plusargs("NVEC=%d", nvec))         $fatal(1, "+NVEC not given");
        if (nvec > MAX_VEC)                            $fatal(1, "NVEC too large");
        lat = dut.PE_LATENCY;
        void'($value$plusargs("LAT=%d", lat));
        $display("PE latency used for checking: %0d cycle(s)", lat);
        $readmemh(vec_file, vec, 0, nvec-1);

        rst_n = 1'b0; pe_inst_valid = 1'b0; pe_inst = '0;
        vector_input = '0; matrix_input = '0;
        repeat (3) @(negedge clk);
        rst_n = 1'b1;
        @(negedge clk);

        for (i = 0; i < nvec; i++) begin
            {v, op, mode, val, a, b, exp_acc, exp_out} = vec[i];
            h = hold_cycles(v, op, mode, val);
            for (k = 0; k < h; k++) begin
                pe_inst_valid = v;
                pe_inst       = {op, mode, val};
                vector_input  = a;
                matrix_input  = b;
                if (k == h - 1) begin              // last cycle: schedule the check
                    sb_cyc[sb_tail % QD] = cyc + lat;
                    sb_idx[sb_tail % QD] = i;
                    sb_tail++;
                end
                tick();
                @(negedge clk);
            end
        end
        pe_inst_valid = 1'b0;                      // drain the pipeline
        for (k = 0; k <= lat; k++) begin
            tick();
            @(negedge clk);
        end

        if (checked != nvec)  $display("FAIL: only %0d of %0d vectors were checked", checked, nvec);
        else if (errors == 0) $display("PASS: all %0d vectors matched the Python reference", nvec);
        else                  $display("FAIL: %0d of %0d vectors mismatched", errors, nvec);
        $finish;
    end

endmodule
