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
    // PE input pipeline (PPA optimization).
    //
    // PE_PIPE_STAGES register stages sit between the controller/buffer and
    // the PEs. Every PE operation (and therefore output_data) happens
    // PE_PIPE_STAGES cycles later than before; buffer.sv delays its MEM2
    // write by the same amount. READs are not delayed.
    //   !! PE_PIPE_STAGES must equal the localparam of the same name in
    //   !! buffer.sv. Each stage adds one cycle per test.
    //
    // Stage 1 is shared by all PEs. Stages 2..N are replicated per PE, so the
    // broadcast of the instruction and the vector word to every PE (a large
    // fan-out) happens before the last register, and each PE's critical path
    // does not grow with PE_COUNT. compile_ultra -retime moves these
    // registers into the multiplier logic as needed.
    // Data registers have no reset: their contents are ignored while the
    // matching valid bit is 0, and only the valid bits are reset.
    // ------------------------------------------------------------------
    localparam int PE_PIPE_STAGES = 2;

    // Stage 1 (shared)
    pe_inst_t                 s1_inst;
    logic                     s1_valid;
    logic [`MEM1_BITWIDTH-1:0] s1_vector;
    logic [`MEM0_BITWIDTH-1:0] s1_matrix;

    // Valid of every pipeline stage (stage s = s cycles after the controller).
    // Used for the shared stage-1 valid and for the in-flight flag.
    logic [PE_PIPE_STAGES:1] stage_valid;
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) stage_valid <= '0;
        else begin
            stage_valid[1] <= pe_inst_valid_ctrl;
            for (int s = 2; s <= PE_PIPE_STAGES; s++) stage_valid[s] <= stage_valid[s-1];
        end
    end
    assign s1_valid = stage_valid[1];
    always_comb begin
        pe_inst_valid = pe_inst_valid_ctrl;
        for (int s = 1; s < PE_PIPE_STAGES; s++) pe_inst_valid = pe_inst_valid | stage_valid[s];
    end

    always_ff @(posedge clk) begin
        s1_inst   <= pe_inst_ctrl;
        s1_vector <= vector_data;
        s1_matrix <= matrix_data;
    end

    // SIMD array: every PE receives the same instruction and the same vector
    // word, but its own slice of the matrix word, and writes its result back
    // into the SAME slice position of the output word. Because the slice a PE
    // reads and the slice it writes use one index, rows keep their place no
    // matter how the PEs are numbered.
    genvar i;
    generate
        for (i = 0; i < `PE_COUNT; i++) begin : g_pe
            // Inputs of this PE after the full pipeline
            pe_inst_t                     pe_in_inst;
            logic                         pe_in_valid;
            logic [`PE_INPUT_BITWIDTH-1:0] pe_in_vector;
            logic [`PE_INPUT_BITWIDTH-1:0] pe_in_matrix;

            if (PE_PIPE_STAGES == 1) begin : g_direct
                assign pe_in_inst   = s1_inst;
                assign pe_in_valid  = s1_valid;
                assign pe_in_vector = s1_vector;
                assign pe_in_matrix = s1_matrix[i*`PE_INPUT_BITWIDTH +: `PE_INPUT_BITWIDTH];
            end else begin : g_stage
                // Per-PE stages 2..PE_PIPE_STAGES (stage 1 is the shared one)
                pe_inst_t                      inst_pipe   [2:PE_PIPE_STAGES];
                logic     [PE_PIPE_STAGES:2]   valid_pipe;
                logic [`PE_INPUT_BITWIDTH-1:0] vector_pipe [2:PE_PIPE_STAGES];
                logic [`PE_INPUT_BITWIDTH-1:0] matrix_pipe [2:PE_PIPE_STAGES];
                always_ff @(posedge clk or negedge rst_n) begin
                    if (!rst_n) valid_pipe <= '0;
                    else begin
                        valid_pipe[2] <= s1_valid;
                        for (int s = 3; s <= PE_PIPE_STAGES; s++) valid_pipe[s] <= valid_pipe[s-1];
                    end
                end
                always_ff @(posedge clk) begin
                    inst_pipe[2]   <= s1_inst;
                    vector_pipe[2] <= s1_vector;
                    matrix_pipe[2] <= s1_matrix[i*`PE_INPUT_BITWIDTH +: `PE_INPUT_BITWIDTH];
                    for (int s = 3; s <= PE_PIPE_STAGES; s++) begin
                        inst_pipe[s]   <= inst_pipe[s-1];
                        vector_pipe[s] <= vector_pipe[s-1];
                        matrix_pipe[s] <= matrix_pipe[s-1];
                    end
                end
                assign pe_in_inst   = inst_pipe[PE_PIPE_STAGES];
                assign pe_in_valid  = valid_pipe[PE_PIPE_STAGES];
                assign pe_in_vector = vector_pipe[PE_PIPE_STAGES];
                assign pe_in_matrix = matrix_pipe[PE_PIPE_STAGES];
            end

            processing_element u_processing_element (
                .clk(clk),
                .rst_n(rst_n),
                .pe_inst(pe_in_inst),
                .pe_inst_valid(pe_in_valid),
                .vector_input(pe_in_vector),
                .matrix_input(pe_in_matrix),
                .vector_output(output_data[i*`PE_OUTPUT_BITWIDTH +: `PE_OUTPUT_BITWIDTH])
            );
        end
    endgenerate

    // END IMPLEMENTATION


endmodule
