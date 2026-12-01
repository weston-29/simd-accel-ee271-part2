`include "defines.sv"

module top(

    // Clock and Reset Inputs
    input wire clk,
    input wire rst_n,

    // Controls How Many Instructions Will be Executed
    input logic [`IMEM_ADDR_WIDTH-1:0] instruction_count
);

    // Top Level Signals
    instruction_t inst;
    wire          inst_valid;
    wire          inst_exec_begins;

    instruction_memory u_instruction_memory (
        .clk(clk),
        .rst_n(rst_n),
        .inst(inst),
        .inst_valid(inst_valid),
        .advance_pointer(inst_exec_begins),
        .instruction_count(instruction_count)
    );

    // START IMPLEMENTATION
    //
    // The testbenches reach into this module by name (dut.u_buffer.u_matrix_mem,
    // dut.pe_inst_valid, dut.buf_inst_valid, ...), so these names must not change.

    // Controller -> Buffer, and Controller -> PE pipeline
    pe_inst_t     pe_inst_ctrl;           // controller output, before the pipeline
    wire          pe_inst_valid_ctrl;
    buf_inst_t    buf_inst;
    wire          buf_inst_valid;

    // pe_inst_valid = "a PE instruction is still in flight": the controller's
    // valid OR the valid of any pipeline stage. The testbench ends the run on
    // the first cycle where the program counter is done and both
    // dut.pe_inst_valid and dut.buf_inst_valid are 0. A plain delayed valid is
    // not enough: the final single-cycle instructions make the valids toggle
    // 1,0,1,0, so a delayed copy can line up a 0 with buf_inst_valid's 0 while
    // a WRITE is still in the pipeline (seen in simulation with 3 stages).
    // A WRITE issued at cycle t is pending in buffer.sv until its MEM2 write
    // lands at the end of cycle t+PE_PIPE_STAGES. Its paired PE instruction
    // is valid at the controller output in t+1 and in stages 1..S-1 in
    // t+2..t+S, so buf_inst_valid | controller valid | stage 1..S-1 valids
    // cover every pending cycle, and the testbench dumps MEM2 one full cycle
    // after the last write. The final stage (the instruction already inside
    // the PE) is left out of the OR: it never affects MEM2, and including it
    // would cost one more cycle per test.
    logic         pe_inst_valid;

    // Buffer <-> PE array
    wire [`MEM0_BITWIDTH-1:0] matrix_data;     // one PE_INPUT_BITWIDTH slice per PE
    wire [`MEM1_BITWIDTH-1:0] vector_data;     // shared by every PE
    wire [`MEM2_BITWIDTH-1:0] output_data;     // one PE_OUTPUT_BITWIDTH slice per PE

    controller u_controller (
        .clk(clk),
        .rst_n(rst_n),
        .inst(inst),
        .inst_valid(inst_valid),
        .inst_exec_begins(inst_exec_begins),
        .pe_inst(pe_inst_ctrl),
        .pe_inst_valid(pe_inst_valid_ctrl),
        .buf_inst(buf_inst),
        .buf_inst_valid(buf_inst_valid)
    );

    buffer u_buffer (
        .clk(clk),
        .rst_n(rst_n),
        .buf_inst(buf_inst),
        .buf_inst_valid(buf_inst_valid),
        .matrix_data(matrix_data),
        .vector_data(vector_data),
        .output_data(output_data)
    );

    // ------------------------------------------------------------------
    // PE pipeline (PPA optimization).
    //
    // Each PE is pipelined internally: a PE result appears PE_PIPE_STAGES
    // cycles later than in the unpipelined design, and buffer.sv delays its
    // MEM2 write by the same amount. READs are not delayed.
    //   !! PE_PIPE_STAGES must equal PE_LATENCY in processing_element.sv and
    //   !! the localparam of the same name in buffer.sv.
    // The registers live inside the PE so retiming can rebalance them there;
    // top only keeps a 1-bit copy of the stage valids for the in-flight flag.
    // ------------------------------------------------------------------
    localparam int PE_PIPE_STAGES = 3;

    // Valid of every PE pipeline stage except the last (stage s = s cycles
    // after the controller), mirrored here for the in-flight flag only.
    generate
        if (PE_PIPE_STAGES == 1) begin : g_no_stage_valid
            assign pe_inst_valid = pe_inst_valid_ctrl;
        end else begin : g_stage_valid
            logic [PE_PIPE_STAGES-1:1] stage_valid;
            always_ff @(posedge clk or negedge rst_n) begin
                if (!rst_n) stage_valid <= '0;
                else begin
                    stage_valid[1] <= pe_inst_valid_ctrl;
                    for (int s = 2; s < PE_PIPE_STAGES; s++) stage_valid[s] <= stage_valid[s-1];
                end
            end
            assign pe_inst_valid = pe_inst_valid_ctrl | (|stage_valid);
        end
    endgenerate

    // SIMD array: every PE receives the same instruction and the same vector
    // word, but its own slice of the matrix word, and writes its result back
    // into the SAME slice position of the output word. Because the slice a PE
    // reads and the slice it writes use one index, rows keep their place no
    // matter how the PEs are numbered.
    genvar i;
    generate
        for (i = 0; i < `PE_COUNT; i++) begin : g_pe
            processing_element u_processing_element (
                .clk(clk),
                .rst_n(rst_n),
                .pe_inst(pe_inst_ctrl),
                .pe_inst_valid(pe_inst_valid_ctrl),
                .vector_input(vector_data),
                .matrix_input(matrix_data[i*`PE_INPUT_BITWIDTH +: `PE_INPUT_BITWIDTH]),
                .vector_output(output_data[i*`PE_OUTPUT_BITWIDTH +: `PE_OUTPUT_BITWIDTH])
            );
        end
    endgenerate

    // END IMPLEMENTATION


endmodule
