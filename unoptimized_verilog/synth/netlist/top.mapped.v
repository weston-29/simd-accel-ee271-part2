/////////////////////////////////////////////////////////////
// Created by: Synopsys Design Compiler(R)
// Version   : S-2021.06-SP5-4
// Date      : Sun Nov 29 22:36:03 2026
/////////////////////////////////////////////////////////////


module array_DW63_NW128_AW7 ( clk, cen, wen, gwen, a, d, q );
  input [62:0] wen;
  input [6:0] a;
  input [62:0] d;
  output [62:0] q;
  input clk, cen, gwen;


endmodule


module array_DW512_NW65536_AW16 ( clk, cen, wen, gwen, a, d, q );
  input [511:0] wen;
  input [15:0] a;
  input [511:0] d;
  output [511:0] q;
  input clk, cen, gwen;


endmodule


module array_DW32_NW16384_AW14 ( clk, cen, wen, gwen, a, d, q );
  input [31:0] wen;
  input [13:0] a;
  input [31:0] d;
  output [31:0] q;
  input clk, cen, gwen;


endmodule


module array_DW512_NW65536_AW16_INITIALIZE_MEMORY1 ( clk, cen, wen, gwen, a, d, 
        q );
  input [511:0] wen;
  input [15:0] a;
  input [511:0] d;
  output [511:0] q;
  input clk, cen, gwen;


endmodule


module instruction_memory ( clk, rst_n, .inst({
        \inst[buf_instruction][opcode][1] , \inst[buf_instruction][opcode][0] , 
        \inst[buf_instruction][mode][1] , \inst[buf_instruction][mode][0] , 
        \inst[buf_instruction][mema_offset][15] , 
        \inst[buf_instruction][mema_offset][14] , 
        \inst[buf_instruction][mema_offset][13] , 
        \inst[buf_instruction][mema_offset][12] , 
        \inst[buf_instruction][mema_offset][11] , 
        \inst[buf_instruction][mema_offset][10] , 
        \inst[buf_instruction][mema_offset][9] , 
        \inst[buf_instruction][mema_offset][8] , 
        \inst[buf_instruction][mema_offset][7] , 
        \inst[buf_instruction][mema_offset][6] , 
        \inst[buf_instruction][mema_offset][5] , 
        \inst[buf_instruction][mema_offset][4] , 
        \inst[buf_instruction][mema_offset][3] , 
        \inst[buf_instruction][mema_offset][2] , 
        \inst[buf_instruction][mema_offset][1] , 
        \inst[buf_instruction][mema_offset][0] , 
        \inst[buf_instruction][memb_offset][15] , 
        \inst[buf_instruction][memb_offset][14] , 
        \inst[buf_instruction][memb_offset][13] , 
        \inst[buf_instruction][memb_offset][12] , 
        \inst[buf_instruction][memb_offset][11] , 
        \inst[buf_instruction][memb_offset][10] , 
        \inst[buf_instruction][memb_offset][9] , 
        \inst[buf_instruction][memb_offset][8] , 
        \inst[buf_instruction][memb_offset][7] , 
        \inst[buf_instruction][memb_offset][6] , 
        \inst[buf_instruction][memb_offset][5] , 
        \inst[buf_instruction][memb_offset][4] , 
        \inst[buf_instruction][memb_offset][3] , 
        \inst[buf_instruction][memb_offset][2] , 
        \inst[buf_instruction][memb_offset][1] , 
        \inst[buf_instruction][memb_offset][0] , 
        \inst[pe_instruction][opcode][1] , \inst[pe_instruction][opcode][0] , 
        \inst[pe_instruction][mode][1] , \inst[pe_instruction][mode][0] , 
        \inst[pe_instruction][value][4] , \inst[pe_instruction][value][3] , 
        \inst[pe_instruction][value][2] , \inst[pe_instruction][value][1] , 
        \inst[pe_instruction][value][0] , \inst[count][15] , \inst[count][14] , 
        \inst[count][13] , \inst[count][12] , \inst[count][11] , 
        \inst[count][10] , \inst[count][9] , \inst[count][8] , 
        \inst[count][7] , \inst[count][6] , \inst[count][5] , \inst[count][4] , 
        \inst[count][3] , \inst[count][2] , \inst[count][1] , \inst[count][0] , 
        \inst[mema_inc][0] , \inst[memb_inc][0] }), inst_valid, 
        advance_pointer, instruction_count );
  input [6:0] instruction_count;
  input clk, rst_n, advance_pointer;
  output \inst[buf_instruction][opcode][1] ,
         \inst[buf_instruction][opcode][0] , \inst[buf_instruction][mode][1] ,
         \inst[buf_instruction][mode][0] ,
         \inst[buf_instruction][mema_offset][15] ,
         \inst[buf_instruction][mema_offset][14] ,
         \inst[buf_instruction][mema_offset][13] ,
         \inst[buf_instruction][mema_offset][12] ,
         \inst[buf_instruction][mema_offset][11] ,
         \inst[buf_instruction][mema_offset][10] ,
         \inst[buf_instruction][mema_offset][9] ,
         \inst[buf_instruction][mema_offset][8] ,
         \inst[buf_instruction][mema_offset][7] ,
         \inst[buf_instruction][mema_offset][6] ,
         \inst[buf_instruction][mema_offset][5] ,
         \inst[buf_instruction][mema_offset][4] ,
         \inst[buf_instruction][mema_offset][3] ,
         \inst[buf_instruction][mema_offset][2] ,
         \inst[buf_instruction][mema_offset][1] ,
         \inst[buf_instruction][mema_offset][0] ,
         \inst[buf_instruction][memb_offset][15] ,
         \inst[buf_instruction][memb_offset][14] ,
         \inst[buf_instruction][memb_offset][13] ,
         \inst[buf_instruction][memb_offset][12] ,
         \inst[buf_instruction][memb_offset][11] ,
         \inst[buf_instruction][memb_offset][10] ,
         \inst[buf_instruction][memb_offset][9] ,
         \inst[buf_instruction][memb_offset][8] ,
         \inst[buf_instruction][memb_offset][7] ,
         \inst[buf_instruction][memb_offset][6] ,
         \inst[buf_instruction][memb_offset][5] ,
         \inst[buf_instruction][memb_offset][4] ,
         \inst[buf_instruction][memb_offset][3] ,
         \inst[buf_instruction][memb_offset][2] ,
         \inst[buf_instruction][memb_offset][1] ,
         \inst[buf_instruction][memb_offset][0] ,
         \inst[pe_instruction][opcode][1] , \inst[pe_instruction][opcode][0] ,
         \inst[pe_instruction][mode][1] , \inst[pe_instruction][mode][0] ,
         \inst[pe_instruction][value][4] , \inst[pe_instruction][value][3] ,
         \inst[pe_instruction][value][2] , \inst[pe_instruction][value][1] ,
         \inst[pe_instruction][value][0] , \inst[count][15] ,
         \inst[count][14] , \inst[count][13] , \inst[count][12] ,
         \inst[count][11] , \inst[count][10] , \inst[count][9] ,
         \inst[count][8] , \inst[count][7] , \inst[count][6] ,
         \inst[count][5] , \inst[count][4] , \inst[count][3] ,
         \inst[count][2] , \inst[count][1] , \inst[count][0] ,
         \inst[mema_inc][0] , \inst[memb_inc][0] , inst_valid;
  wire   N0, N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14, N15,
         N16, N17, N18, N19, N20, N21, N22, N23, N24, net5280;
  wire   [6:0] memory_address;
  wire   [6:0] program_counter;

  array_DW63_NW128_AW7 u_instruction_memory ( .clk(clk), .cen(1'b0), .wen({
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1}), .gwen(1'b1), .a(memory_address), .d({1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0}), .q({\inst[buf_instruction][opcode][1] , 
        \inst[buf_instruction][opcode][0] , \inst[buf_instruction][mode][1] , 
        \inst[buf_instruction][mode][0] , 
        \inst[buf_instruction][mema_offset][15] , 
        \inst[buf_instruction][mema_offset][14] , 
        \inst[buf_instruction][mema_offset][13] , 
        \inst[buf_instruction][mema_offset][12] , 
        \inst[buf_instruction][mema_offset][11] , 
        \inst[buf_instruction][mema_offset][10] , 
        \inst[buf_instruction][mema_offset][9] , 
        \inst[buf_instruction][mema_offset][8] , 
        \inst[buf_instruction][mema_offset][7] , 
        \inst[buf_instruction][mema_offset][6] , 
        \inst[buf_instruction][mema_offset][5] , 
        \inst[buf_instruction][mema_offset][4] , 
        \inst[buf_instruction][mema_offset][3] , 
        \inst[buf_instruction][mema_offset][2] , 
        \inst[buf_instruction][mema_offset][1] , 
        \inst[buf_instruction][mema_offset][0] , 
        \inst[buf_instruction][memb_offset][15] , 
        \inst[buf_instruction][memb_offset][14] , 
        \inst[buf_instruction][memb_offset][13] , 
        \inst[buf_instruction][memb_offset][12] , 
        \inst[buf_instruction][memb_offset][11] , 
        \inst[buf_instruction][memb_offset][10] , 
        \inst[buf_instruction][memb_offset][9] , 
        \inst[buf_instruction][memb_offset][8] , 
        \inst[buf_instruction][memb_offset][7] , 
        \inst[buf_instruction][memb_offset][6] , 
        \inst[buf_instruction][memb_offset][5] , 
        \inst[buf_instruction][memb_offset][4] , 
        \inst[buf_instruction][memb_offset][3] , 
        \inst[buf_instruction][memb_offset][2] , 
        \inst[buf_instruction][memb_offset][1] , 
        \inst[buf_instruction][memb_offset][0] , 
        \inst[pe_instruction][opcode][1] , \inst[pe_instruction][opcode][0] , 
        \inst[pe_instruction][mode][1] , \inst[pe_instruction][mode][0] , 
        \inst[pe_instruction][value][4] , \inst[pe_instruction][value][3] , 
        \inst[pe_instruction][value][2] , \inst[pe_instruction][value][1] , 
        \inst[pe_instruction][value][0] , \inst[count][15] , \inst[count][14] , 
        \inst[count][13] , \inst[count][12] , \inst[count][11] , 
        \inst[count][10] , \inst[count][9] , \inst[count][8] , 
        \inst[count][7] , \inst[count][6] , \inst[count][5] , \inst[count][4] , 
        \inst[count][3] , \inst[count][2] , \inst[count][1] , \inst[count][0] , 
        \inst[mema_inc][0] , \inst[memb_inc][0] }) );
  LT_UNS_OP lt_35 ( .A(program_counter), .B(instruction_count), .Z(N4) );
  LT_UNS_OP lt_36 ( .A(program_counter), .B(instruction_count), .Z(N5) );
  LT_UNS_OP lt_43 ( .A(program_counter), .B(instruction_count), .Z(N15) );
  \**SEQGEN**  \program_counter_reg[6]  ( .clear(N24), .preset(1'b0), 
        .next_state(N23), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        program_counter[6]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N16) );
  \**SEQGEN**  \program_counter_reg[5]  ( .clear(N24), .preset(1'b0), 
        .next_state(N22), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        program_counter[5]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N16) );
  \**SEQGEN**  \program_counter_reg[4]  ( .clear(N24), .preset(1'b0), 
        .next_state(N21), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        program_counter[4]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N16) );
  \**SEQGEN**  \program_counter_reg[3]  ( .clear(N24), .preset(1'b0), 
        .next_state(N20), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        program_counter[3]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N16) );
  \**SEQGEN**  \program_counter_reg[2]  ( .clear(N24), .preset(1'b0), 
        .next_state(N19), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        program_counter[2]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N16) );
  \**SEQGEN**  \program_counter_reg[1]  ( .clear(N24), .preset(1'b0), 
        .next_state(N18), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        program_counter[1]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N16) );
  \**SEQGEN**  \program_counter_reg[0]  ( .clear(N24), .preset(1'b0), 
        .next_state(N17), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        program_counter[0]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N16) );
  GTECH_NOT I_0 ( .A(rst_n), .Z(N24) );
  ADD_UNS_OP add_36 ( .A(program_counter), .B(1'b1), .Z({N14, N13, N12, N11, 
        N10, N9, N8}) );
  ADD_UNS_OP add_43 ( .A(program_counter), .B(1'b1), .Z({N23, N22, N21, N20, 
        N19, N18, N17}) );
  SELECT_OP C66 ( .DATA1(1'b0), .DATA2(N4), .CONTROL1(N0), .CONTROL2(N1), .Z(
        inst_valid) );
  GTECH_BUF B_0 ( .A(N24), .Z(N0) );
  GTECH_BUF B_1 ( .A(rst_n), .Z(N1) );
  SELECT_OP C67 ( .DATA1({N14, N13, N12, N11, N10, N9, N8}), .DATA2(
        program_counter), .CONTROL1(N2), .CONTROL2(N7), .Z(memory_address) );
  GTECH_BUF B_2 ( .A(N6), .Z(N2) );
  GTECH_BUF B_3 ( .A(rst_n), .Z(N3) );
  GTECH_AND2 C74 ( .A(advance_pointer), .B(N5), .Z(N6) );
  GTECH_NOT I_1 ( .A(N6), .Z(N7) );
  GTECH_BUF B_4 ( .A(N6) );
  GTECH_AND2 C78 ( .A(advance_pointer), .B(N15), .Z(N16) );
  GTECH_AND2 C81 ( .A(N3), .B(N16), .Z(net5280) );
endmodule


module controller ( clk, rst_n, .inst({\inst[buf_instruction][opcode][1] , 
        \inst[buf_instruction][opcode][0] , \inst[buf_instruction][mode][1] , 
        \inst[buf_instruction][mode][0] , 
        \inst[buf_instruction][mema_offset][15] , 
        \inst[buf_instruction][mema_offset][14] , 
        \inst[buf_instruction][mema_offset][13] , 
        \inst[buf_instruction][mema_offset][12] , 
        \inst[buf_instruction][mema_offset][11] , 
        \inst[buf_instruction][mema_offset][10] , 
        \inst[buf_instruction][mema_offset][9] , 
        \inst[buf_instruction][mema_offset][8] , 
        \inst[buf_instruction][mema_offset][7] , 
        \inst[buf_instruction][mema_offset][6] , 
        \inst[buf_instruction][mema_offset][5] , 
        \inst[buf_instruction][mema_offset][4] , 
        \inst[buf_instruction][mema_offset][3] , 
        \inst[buf_instruction][mema_offset][2] , 
        \inst[buf_instruction][mema_offset][1] , 
        \inst[buf_instruction][mema_offset][0] , 
        \inst[buf_instruction][memb_offset][15] , 
        \inst[buf_instruction][memb_offset][14] , 
        \inst[buf_instruction][memb_offset][13] , 
        \inst[buf_instruction][memb_offset][12] , 
        \inst[buf_instruction][memb_offset][11] , 
        \inst[buf_instruction][memb_offset][10] , 
        \inst[buf_instruction][memb_offset][9] , 
        \inst[buf_instruction][memb_offset][8] , 
        \inst[buf_instruction][memb_offset][7] , 
        \inst[buf_instruction][memb_offset][6] , 
        \inst[buf_instruction][memb_offset][5] , 
        \inst[buf_instruction][memb_offset][4] , 
        \inst[buf_instruction][memb_offset][3] , 
        \inst[buf_instruction][memb_offset][2] , 
        \inst[buf_instruction][memb_offset][1] , 
        \inst[buf_instruction][memb_offset][0] , 
        \inst[pe_instruction][opcode][1] , \inst[pe_instruction][opcode][0] , 
        \inst[pe_instruction][mode][1] , \inst[pe_instruction][mode][0] , 
        \inst[pe_instruction][value][4] , \inst[pe_instruction][value][3] , 
        \inst[pe_instruction][value][2] , \inst[pe_instruction][value][1] , 
        \inst[pe_instruction][value][0] , \inst[count][15] , \inst[count][14] , 
        \inst[count][13] , \inst[count][12] , \inst[count][11] , 
        \inst[count][10] , \inst[count][9] , \inst[count][8] , 
        \inst[count][7] , \inst[count][6] , \inst[count][5] , \inst[count][4] , 
        \inst[count][3] , \inst[count][2] , \inst[count][1] , \inst[count][0] , 
        \inst[mema_inc][0] , \inst[memb_inc][0] }), inst_valid, 
        inst_exec_begins, .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , 
        \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] , 
        \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] , 
        \pe_inst[value][0] }), pe_inst_valid, .buf_inst({\buf_inst[opcode][1] , 
        \buf_inst[opcode][0] , \buf_inst[mode][1] , \buf_inst[mode][0] , 
        \buf_inst[mema_offset][15] , \buf_inst[mema_offset][14] , 
        \buf_inst[mema_offset][13] , \buf_inst[mema_offset][12] , 
        \buf_inst[mema_offset][11] , \buf_inst[mema_offset][10] , 
        \buf_inst[mema_offset][9] , \buf_inst[mema_offset][8] , 
        \buf_inst[mema_offset][7] , \buf_inst[mema_offset][6] , 
        \buf_inst[mema_offset][5] , \buf_inst[mema_offset][4] , 
        \buf_inst[mema_offset][3] , \buf_inst[mema_offset][2] , 
        \buf_inst[mema_offset][1] , \buf_inst[mema_offset][0] , 
        \buf_inst[memb_offset][15] , \buf_inst[memb_offset][14] , 
        \buf_inst[memb_offset][13] , \buf_inst[memb_offset][12] , 
        \buf_inst[memb_offset][11] , \buf_inst[memb_offset][10] , 
        \buf_inst[memb_offset][9] , \buf_inst[memb_offset][8] , 
        \buf_inst[memb_offset][7] , \buf_inst[memb_offset][6] , 
        \buf_inst[memb_offset][5] , \buf_inst[memb_offset][4] , 
        \buf_inst[memb_offset][3] , \buf_inst[memb_offset][2] , 
        \buf_inst[memb_offset][1] , \buf_inst[memb_offset][0] }), 
        buf_inst_valid );
  input clk, rst_n, \inst[buf_instruction][opcode][1] ,
         \inst[buf_instruction][opcode][0] , \inst[buf_instruction][mode][1] ,
         \inst[buf_instruction][mode][0] ,
         \inst[buf_instruction][mema_offset][15] ,
         \inst[buf_instruction][mema_offset][14] ,
         \inst[buf_instruction][mema_offset][13] ,
         \inst[buf_instruction][mema_offset][12] ,
         \inst[buf_instruction][mema_offset][11] ,
         \inst[buf_instruction][mema_offset][10] ,
         \inst[buf_instruction][mema_offset][9] ,
         \inst[buf_instruction][mema_offset][8] ,
         \inst[buf_instruction][mema_offset][7] ,
         \inst[buf_instruction][mema_offset][6] ,
         \inst[buf_instruction][mema_offset][5] ,
         \inst[buf_instruction][mema_offset][4] ,
         \inst[buf_instruction][mema_offset][3] ,
         \inst[buf_instruction][mema_offset][2] ,
         \inst[buf_instruction][mema_offset][1] ,
         \inst[buf_instruction][mema_offset][0] ,
         \inst[buf_instruction][memb_offset][15] ,
         \inst[buf_instruction][memb_offset][14] ,
         \inst[buf_instruction][memb_offset][13] ,
         \inst[buf_instruction][memb_offset][12] ,
         \inst[buf_instruction][memb_offset][11] ,
         \inst[buf_instruction][memb_offset][10] ,
         \inst[buf_instruction][memb_offset][9] ,
         \inst[buf_instruction][memb_offset][8] ,
         \inst[buf_instruction][memb_offset][7] ,
         \inst[buf_instruction][memb_offset][6] ,
         \inst[buf_instruction][memb_offset][5] ,
         \inst[buf_instruction][memb_offset][4] ,
         \inst[buf_instruction][memb_offset][3] ,
         \inst[buf_instruction][memb_offset][2] ,
         \inst[buf_instruction][memb_offset][1] ,
         \inst[buf_instruction][memb_offset][0] ,
         \inst[pe_instruction][opcode][1] , \inst[pe_instruction][opcode][0] ,
         \inst[pe_instruction][mode][1] , \inst[pe_instruction][mode][0] ,
         \inst[pe_instruction][value][4] , \inst[pe_instruction][value][3] ,
         \inst[pe_instruction][value][2] , \inst[pe_instruction][value][1] ,
         \inst[pe_instruction][value][0] , \inst[count][15] ,
         \inst[count][14] , \inst[count][13] , \inst[count][12] ,
         \inst[count][11] , \inst[count][10] , \inst[count][9] ,
         \inst[count][8] , \inst[count][7] , \inst[count][6] ,
         \inst[count][5] , \inst[count][4] , \inst[count][3] ,
         \inst[count][2] , \inst[count][1] , \inst[count][0] ,
         \inst[mema_inc][0] , \inst[memb_inc][0] , inst_valid;
  output inst_exec_begins, \pe_inst[opcode][1] , \pe_inst[opcode][0] ,
         \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] ,
         \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] ,
         \pe_inst[value][0] , pe_inst_valid, \buf_inst[opcode][1] ,
         \buf_inst[opcode][0] , \buf_inst[mode][1] , \buf_inst[mode][0] ,
         \buf_inst[mema_offset][15] , \buf_inst[mema_offset][14] ,
         \buf_inst[mema_offset][13] , \buf_inst[mema_offset][12] ,
         \buf_inst[mema_offset][11] , \buf_inst[mema_offset][10] ,
         \buf_inst[mema_offset][9] , \buf_inst[mema_offset][8] ,
         \buf_inst[mema_offset][7] , \buf_inst[mema_offset][6] ,
         \buf_inst[mema_offset][5] , \buf_inst[mema_offset][4] ,
         \buf_inst[mema_offset][3] , \buf_inst[mema_offset][2] ,
         \buf_inst[mema_offset][1] , \buf_inst[mema_offset][0] ,
         \buf_inst[memb_offset][15] , \buf_inst[memb_offset][14] ,
         \buf_inst[memb_offset][13] , \buf_inst[memb_offset][12] ,
         \buf_inst[memb_offset][11] , \buf_inst[memb_offset][10] ,
         \buf_inst[memb_offset][9] , \buf_inst[memb_offset][8] ,
         \buf_inst[memb_offset][7] , \buf_inst[memb_offset][6] ,
         \buf_inst[memb_offset][5] , \buf_inst[memb_offset][4] ,
         \buf_inst[memb_offset][3] , \buf_inst[memb_offset][2] ,
         \buf_inst[memb_offset][1] , \buf_inst[memb_offset][0] ,
         buf_inst_valid;
  wire   N0, N1, N2, N3, \cur_pe[opcode][1] , \cur_pe[opcode][0] ,
         \cur_pe[mode][1] , \cur_pe[mode][0] , \cur_pe[value][4] ,
         \cur_pe[value][3] , \cur_pe[value][2] , \cur_pe[value][1] ,
         \cur_pe[value][0] , N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14,
         N15, N16, N17, N18, N19, N20, N21, N22, N23, N24, N25, N26, N27, N28,
         N29, N30, N31, N32, N33, N34, N35, N36, N37, N38, N39, N40, N41, N42,
         N43, N44, N45, N46, N47, N48, N49, N50, N51, N52, N53, N54, N55, N56,
         N57, N58, N59, N60, N61, N62, N63, N64, N65, N66, N67, N68, N69, N70,
         N71, N72, N73, N74, N75, N76, N77, N78, N79, N80, N81, N82, N83, N84,
         N85, N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98,
         N99, N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N114, N115, N116, N117, N118, N119, N120, N121,
         N122, N123, N124, N125, N126, N127, N128, N129, N130, N131, N132,
         N133, N134, N135, N136, N137, N138, N139, N140, N141, N142, N143,
         N144, N145, N146, N147, N148, N149, N150, N151, N152, N153, N154,
         N155, N156, N157, N158, N159, N160, N161, N162, N163, N164, N165,
         N166, N167, N168, N169, N170, N171, N172, N173, N174, N175, N176,
         N177, N178, N179, N180, N181, N182, N183, N184, N185, N186, N187,
         N188, N189, N190, N191, N192, N193, N194, N195, N196, N197, N198,
         N199, N200, N201, N202, N203, N204, N205, N206, N207, N208, N209,
         N210, N211, N212, N213, N214, N215, N216, N217, N218, N219, N220,
         N221, N222, N223, N224, N225, N226, N227, N228, N229, N230, N231,
         N232, N233, N234, N235, N236, N237, N238, N239, N240, N241, N242,
         N243, N244, N245, N246, N247, N248, N249, N250, N251, N252, N253,
         N254, N255, N256, N257, N258, N259, N260, N261, N262, N263, N264,
         N265, N266, N267, N268, N269, N270, N271, N272, N273, N274, N275,
         N276, N277, N278, N279, N280, N281, N282, N283, N284, N285, net5373;
  wire   [31:0] state;
  wire   [0:0] a_inc;
  wire   [0:0] b_inc;
  wire   [15:0] remaining;
  assign buf_inst_valid = N205;

  GTECH_AND2 C41 ( .A(N5), .B(N6), .Z(N36) );
  GTECH_AND2 C42 ( .A(N7), .B(N8), .Z(N37) );
  GTECH_AND2 C43 ( .A(N9), .B(N10), .Z(N38) );
  GTECH_AND2 C44 ( .A(N11), .B(N12), .Z(N39) );
  GTECH_AND2 C45 ( .A(N13), .B(N14), .Z(N40) );
  GTECH_AND2 C46 ( .A(N15), .B(N16), .Z(N41) );
  GTECH_AND2 C47 ( .A(N17), .B(N18), .Z(N42) );
  GTECH_AND2 C48 ( .A(N19), .B(N20), .Z(N43) );
  GTECH_AND2 C49 ( .A(N21), .B(N22), .Z(N44) );
  GTECH_AND2 C50 ( .A(N23), .B(N24), .Z(N45) );
  GTECH_AND2 C51 ( .A(N25), .B(N26), .Z(N46) );
  GTECH_AND2 C52 ( .A(N27), .B(N28), .Z(N47) );
  GTECH_AND2 C53 ( .A(N29), .B(N30), .Z(N48) );
  GTECH_AND2 C54 ( .A(N31), .B(N32), .Z(N49) );
  GTECH_AND2 C55 ( .A(N33), .B(N34), .Z(N50) );
  GTECH_AND2 C56 ( .A(N36), .B(N37), .Z(N51) );
  GTECH_AND2 C57 ( .A(N38), .B(N39), .Z(N52) );
  GTECH_AND2 C58 ( .A(N40), .B(N41), .Z(N53) );
  GTECH_AND2 C59 ( .A(N42), .B(N43), .Z(N54) );
  GTECH_AND2 C60 ( .A(N44), .B(N45), .Z(N55) );
  GTECH_AND2 C61 ( .A(N46), .B(N47), .Z(N56) );
  GTECH_AND2 C62 ( .A(N48), .B(N49), .Z(N57) );
  GTECH_AND2 C63 ( .A(N50), .B(N35), .Z(N58) );
  GTECH_AND2 C64 ( .A(N51), .B(N52), .Z(N59) );
  GTECH_AND2 C65 ( .A(N53), .B(N54), .Z(N60) );
  GTECH_AND2 C66 ( .A(N55), .B(N56), .Z(N61) );
  GTECH_AND2 C67 ( .A(N57), .B(N58), .Z(N62) );
  GTECH_AND2 C68 ( .A(N59), .B(N60), .Z(N63) );
  GTECH_AND2 C69 ( .A(N61), .B(N62), .Z(N64) );
  GTECH_AND2 C70 ( .A(N63), .B(N64), .Z(N65) );
  \**SEQGEN**  \remaining_reg[15]  ( .clear(N3), .preset(1'b0), .next_state(
        N167), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[15]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[14]  ( .clear(N3), .preset(1'b0), .next_state(
        N166), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[14]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[13]  ( .clear(N3), .preset(1'b0), .next_state(
        N165), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[13]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[12]  ( .clear(N3), .preset(1'b0), .next_state(
        N164), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[12]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[11]  ( .clear(N3), .preset(1'b0), .next_state(
        N163), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[11]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[10]  ( .clear(N3), .preset(1'b0), .next_state(
        N162), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[10]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[9]  ( .clear(N3), .preset(1'b0), .next_state(
        N161), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[9]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[8]  ( .clear(N3), .preset(1'b0), .next_state(
        N160), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[8]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[7]  ( .clear(N3), .preset(1'b0), .next_state(
        N159), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[7]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[6]  ( .clear(N3), .preset(1'b0), .next_state(
        N158), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[6]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[5]  ( .clear(N3), .preset(1'b0), .next_state(
        N157), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[5]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[4]  ( .clear(N3), .preset(1'b0), .next_state(
        N156), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[4]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[3]  ( .clear(N3), .preset(1'b0), .next_state(
        N155), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[3]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[2]  ( .clear(N3), .preset(1'b0), .next_state(
        N154), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[2]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[1]  ( .clear(N3), .preset(1'b0), .next_state(
        N153), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[1]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N170) );
  \**SEQGEN**  \remaining_reg[0]  ( .clear(N3), .preset(1'b0), .next_state(
        N152), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        remaining[0]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N170) );
  \**SEQGEN**  \state_reg[31]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[31]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[30]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[30]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[29]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[29]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[28]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[28]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[27]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[27]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[26]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[26]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[25]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[25]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[24]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[24]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[23]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[23]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[22]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[22]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[21]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[21]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[20]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[20]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[19]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[19]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[18]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[18]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[17]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[17]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[16]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[16]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[15]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[15]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[14]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[14]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[13]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[13]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[12]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[12]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[11]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[11]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[10]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[10]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[9]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[9]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[8]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[8]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[7]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[7]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[6]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[6]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[5]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[5]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[4]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[4]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[3]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[3]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[2]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[2]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[1]  ( .clear(N3), .preset(1'b0), .next_state(1'b0), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[1]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \state_reg[0]  ( .clear(N3), .preset(1'b0), .next_state(N173), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(state[0]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N171) );
  \**SEQGEN**  \cur_buf_reg[opcode][1]  ( .clear(N3), .preset(1'b0), 
        .next_state(\inst[buf_instruction][opcode][1] ), .clocked_on(clk), 
        .data_in(1'b0), .enable(1'b0), .Q(\buf_inst[opcode][1] ), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N169) );
  \**SEQGEN**  \cur_buf_reg[opcode][0]  ( .clear(N3), .preset(1'b0), 
        .next_state(\inst[buf_instruction][opcode][0] ), .clocked_on(clk), 
        .data_in(1'b0), .enable(1'b0), .Q(\buf_inst[opcode][0] ), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N169) );
  \**SEQGEN**  \cur_buf_reg[mode][1]  ( .clear(N3), .preset(1'b0), 
        .next_state(\inst[buf_instruction][mode][1] ), .clocked_on(clk), 
        .data_in(1'b0), .enable(1'b0), .Q(\buf_inst[mode][1] ), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N169)
         );
  \**SEQGEN**  \cur_buf_reg[mode][0]  ( .clear(N3), .preset(1'b0), 
        .next_state(\inst[buf_instruction][mode][0] ), .clocked_on(clk), 
        .data_in(1'b0), .enable(1'b0), .Q(\buf_inst[mode][0] ), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N169)
         );
  \**SEQGEN**  \cur_buf_reg[mema_offset][15]  ( .clear(N3), .preset(1'b0), 
        .next_state(N149), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][15] ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][14]  ( .clear(N3), .preset(1'b0), 
        .next_state(N148), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][14] ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][13]  ( .clear(N3), .preset(1'b0), 
        .next_state(N147), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][13] ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][12]  ( .clear(N3), .preset(1'b0), 
        .next_state(N146), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][12] ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][11]  ( .clear(N3), .preset(1'b0), 
        .next_state(N145), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][11] ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][10]  ( .clear(N3), .preset(1'b0), 
        .next_state(N144), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][10] ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][9]  ( .clear(N3), .preset(1'b0), 
        .next_state(N143), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][9] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][8]  ( .clear(N3), .preset(1'b0), 
        .next_state(N142), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][8] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][7]  ( .clear(N3), .preset(1'b0), 
        .next_state(N141), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][6]  ( .clear(N3), .preset(1'b0), 
        .next_state(N140), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][5]  ( .clear(N3), .preset(1'b0), 
        .next_state(N139), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][4]  ( .clear(N3), .preset(1'b0), 
        .next_state(N138), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][3]  ( .clear(N3), .preset(1'b0), 
        .next_state(N137), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][2]  ( .clear(N3), .preset(1'b0), 
        .next_state(N136), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][1]  ( .clear(N3), .preset(1'b0), 
        .next_state(N135), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[mema_offset][0]  ( .clear(N3), .preset(1'b0), 
        .next_state(N134), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[mema_offset][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][15]  ( .clear(N3), .preset(1'b0), 
        .next_state(N133), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][15] ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][14]  ( .clear(N3), .preset(1'b0), 
        .next_state(N132), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][14] ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][13]  ( .clear(N3), .preset(1'b0), 
        .next_state(N131), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][13] ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][12]  ( .clear(N3), .preset(1'b0), 
        .next_state(N130), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][12] ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][11]  ( .clear(N3), .preset(1'b0), 
        .next_state(N129), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][11] ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][10]  ( .clear(N3), .preset(1'b0), 
        .next_state(N128), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][10] ), .synch_clear(1'b0), .synch_preset(
        1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][9]  ( .clear(N3), .preset(1'b0), 
        .next_state(N127), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][9] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][8]  ( .clear(N3), .preset(1'b0), 
        .next_state(N126), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][8] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][7]  ( .clear(N3), .preset(1'b0), 
        .next_state(N125), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][6]  ( .clear(N3), .preset(1'b0), 
        .next_state(N124), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][5]  ( .clear(N3), .preset(1'b0), 
        .next_state(N123), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][4]  ( .clear(N3), .preset(1'b0), 
        .next_state(N122), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][3]  ( .clear(N3), .preset(1'b0), 
        .next_state(N121), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][2]  ( .clear(N3), .preset(1'b0), 
        .next_state(N120), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][1]  ( .clear(N3), .preset(1'b0), 
        .next_state(N119), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_buf_reg[memb_offset][0]  ( .clear(N3), .preset(1'b0), 
        .next_state(N118), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(\buf_inst[memb_offset][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N172) );
  \**SEQGEN**  \cur_pe_reg[opcode][1]  ( .clear(N3), .preset(1'b0), 
        .next_state(\inst[pe_instruction][opcode][1] ), .clocked_on(clk), 
        .data_in(1'b0), .enable(1'b0), .Q(\cur_pe[opcode][1] ), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N169)
         );
  \**SEQGEN**  \cur_pe_reg[opcode][0]  ( .clear(N3), .preset(1'b0), 
        .next_state(\inst[pe_instruction][opcode][0] ), .clocked_on(clk), 
        .data_in(1'b0), .enable(1'b0), .Q(\cur_pe[opcode][0] ), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N169)
         );
  \**SEQGEN**  \cur_pe_reg[mode][1]  ( .clear(N3), .preset(1'b0), .next_state(
        \inst[pe_instruction][mode][1] ), .clocked_on(clk), .data_in(1'b0), 
        .enable(1'b0), .Q(\cur_pe[mode][1] ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N169) );
  \**SEQGEN**  \cur_pe_reg[mode][0]  ( .clear(N3), .preset(1'b0), .next_state(
        \inst[pe_instruction][mode][0] ), .clocked_on(clk), .data_in(1'b0), 
        .enable(1'b0), .Q(\cur_pe[mode][0] ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N169) );
  \**SEQGEN**  \cur_pe_reg[value][4]  ( .clear(N3), .preset(1'b0), 
        .next_state(\inst[pe_instruction][value][4] ), .clocked_on(clk), 
        .data_in(1'b0), .enable(1'b0), .Q(\cur_pe[value][4] ), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N169)
         );
  \**SEQGEN**  \cur_pe_reg[value][3]  ( .clear(N3), .preset(1'b0), 
        .next_state(\inst[pe_instruction][value][3] ), .clocked_on(clk), 
        .data_in(1'b0), .enable(1'b0), .Q(\cur_pe[value][3] ), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N169)
         );
  \**SEQGEN**  \cur_pe_reg[value][2]  ( .clear(N3), .preset(1'b0), 
        .next_state(\inst[pe_instruction][value][2] ), .clocked_on(clk), 
        .data_in(1'b0), .enable(1'b0), .Q(\cur_pe[value][2] ), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N169)
         );
  \**SEQGEN**  \cur_pe_reg[value][1]  ( .clear(N3), .preset(1'b0), 
        .next_state(\inst[pe_instruction][value][1] ), .clocked_on(clk), 
        .data_in(1'b0), .enable(1'b0), .Q(\cur_pe[value][1] ), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N169)
         );
  \**SEQGEN**  \cur_pe_reg[value][0]  ( .clear(N3), .preset(1'b0), 
        .next_state(\inst[pe_instruction][value][0] ), .clocked_on(clk), 
        .data_in(1'b0), .enable(1'b0), .Q(\cur_pe[value][0] ), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N169)
         );
  \**SEQGEN**  \a_inc_reg[0]  ( .clear(N3), .preset(1'b0), .next_state(
        \inst[mema_inc][0] ), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(a_inc[0]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N169) );
  \**SEQGEN**  \b_inc_reg[0]  ( .clear(N3), .preset(1'b0), .next_state(
        \inst[memb_inc][0] ), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(b_inc[0]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N169) );
  \**SEQGEN**  pe_inst_valid_reg ( .clear(N3), .preset(1'b0), .next_state(N269), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(pe_inst_valid), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \pe_inst_reg[opcode][1]  ( .clear(N3), .preset(1'b0), 
        .next_state(\cur_pe[opcode][1] ), .clocked_on(clk), .data_in(1'b0), 
        .enable(1'b0), .Q(\pe_inst[opcode][1] ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \pe_inst_reg[opcode][0]  ( .clear(N3), .preset(1'b0), 
        .next_state(\cur_pe[opcode][0] ), .clocked_on(clk), .data_in(1'b0), 
        .enable(1'b0), .Q(\pe_inst[opcode][0] ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \pe_inst_reg[mode][1]  ( .clear(N3), .preset(1'b0), 
        .next_state(\cur_pe[mode][1] ), .clocked_on(clk), .data_in(1'b0), 
        .enable(1'b0), .Q(\pe_inst[mode][1] ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \pe_inst_reg[mode][0]  ( .clear(N3), .preset(1'b0), 
        .next_state(\cur_pe[mode][0] ), .clocked_on(clk), .data_in(1'b0), 
        .enable(1'b0), .Q(\pe_inst[mode][0] ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \pe_inst_reg[value][4]  ( .clear(N3), .preset(1'b0), 
        .next_state(\cur_pe[value][4] ), .clocked_on(clk), .data_in(1'b0), 
        .enable(1'b0), .Q(\pe_inst[value][4] ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \pe_inst_reg[value][3]  ( .clear(N3), .preset(1'b0), 
        .next_state(\cur_pe[value][3] ), .clocked_on(clk), .data_in(1'b0), 
        .enable(1'b0), .Q(\pe_inst[value][3] ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \pe_inst_reg[value][2]  ( .clear(N3), .preset(1'b0), 
        .next_state(\cur_pe[value][2] ), .clocked_on(clk), .data_in(1'b0), 
        .enable(1'b0), .Q(\pe_inst[value][2] ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \pe_inst_reg[value][1]  ( .clear(N3), .preset(1'b0), 
        .next_state(\cur_pe[value][1] ), .clocked_on(clk), .data_in(1'b0), 
        .enable(1'b0), .Q(\pe_inst[value][1] ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \pe_inst_reg[value][0]  ( .clear(N3), .preset(1'b0), 
        .next_state(\cur_pe[value][0] ), .clocked_on(clk), .data_in(1'b0), 
        .enable(1'b0), .Q(\pe_inst[value][0] ), .synch_clear(1'b0), 
        .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  GTECH_NOT I_0 ( .A(state[0]), .Z(N173) );
  GTECH_OR2 C971 ( .A(state[30]), .B(state[31]), .Z(N174) );
  GTECH_OR2 C972 ( .A(state[29]), .B(N174), .Z(N175) );
  GTECH_OR2 C973 ( .A(state[28]), .B(N175), .Z(N176) );
  GTECH_OR2 C974 ( .A(state[27]), .B(N176), .Z(N177) );
  GTECH_OR2 C975 ( .A(state[26]), .B(N177), .Z(N178) );
  GTECH_OR2 C976 ( .A(state[25]), .B(N178), .Z(N179) );
  GTECH_OR2 C977 ( .A(state[24]), .B(N179), .Z(N180) );
  GTECH_OR2 C978 ( .A(state[23]), .B(N180), .Z(N181) );
  GTECH_OR2 C979 ( .A(state[22]), .B(N181), .Z(N182) );
  GTECH_OR2 C980 ( .A(state[21]), .B(N182), .Z(N183) );
  GTECH_OR2 C981 ( .A(state[20]), .B(N183), .Z(N184) );
  GTECH_OR2 C982 ( .A(state[19]), .B(N184), .Z(N185) );
  GTECH_OR2 C983 ( .A(state[18]), .B(N185), .Z(N186) );
  GTECH_OR2 C984 ( .A(state[17]), .B(N186), .Z(N187) );
  GTECH_OR2 C985 ( .A(state[16]), .B(N187), .Z(N188) );
  GTECH_OR2 C986 ( .A(state[15]), .B(N188), .Z(N189) );
  GTECH_OR2 C987 ( .A(state[14]), .B(N189), .Z(N190) );
  GTECH_OR2 C988 ( .A(state[13]), .B(N190), .Z(N191) );
  GTECH_OR2 C989 ( .A(state[12]), .B(N191), .Z(N192) );
  GTECH_OR2 C990 ( .A(state[11]), .B(N192), .Z(N193) );
  GTECH_OR2 C991 ( .A(state[10]), .B(N193), .Z(N194) );
  GTECH_OR2 C992 ( .A(state[9]), .B(N194), .Z(N195) );
  GTECH_OR2 C993 ( .A(state[8]), .B(N195), .Z(N196) );
  GTECH_OR2 C994 ( .A(state[7]), .B(N196), .Z(N197) );
  GTECH_OR2 C995 ( .A(state[6]), .B(N197), .Z(N198) );
  GTECH_OR2 C996 ( .A(state[5]), .B(N198), .Z(N199) );
  GTECH_OR2 C997 ( .A(state[4]), .B(N199), .Z(N200) );
  GTECH_OR2 C998 ( .A(state[3]), .B(N200), .Z(N201) );
  GTECH_OR2 C999 ( .A(state[2]), .B(N201), .Z(N202) );
  GTECH_OR2 C1000 ( .A(state[1]), .B(N202), .Z(N203) );
  GTECH_OR2 C1001 ( .A(N173), .B(N203), .Z(N204) );
  GTECH_NOT I_1 ( .A(N204), .Z(N205) );
  GTECH_OR2 C1003 ( .A(state[30]), .B(state[31]), .Z(N206) );
  GTECH_OR2 C1004 ( .A(state[29]), .B(N206), .Z(N207) );
  GTECH_OR2 C1005 ( .A(state[28]), .B(N207), .Z(N208) );
  GTECH_OR2 C1006 ( .A(state[27]), .B(N208), .Z(N209) );
  GTECH_OR2 C1007 ( .A(state[26]), .B(N209), .Z(N210) );
  GTECH_OR2 C1008 ( .A(state[25]), .B(N210), .Z(N211) );
  GTECH_OR2 C1009 ( .A(state[24]), .B(N211), .Z(N212) );
  GTECH_OR2 C1010 ( .A(state[23]), .B(N212), .Z(N213) );
  GTECH_OR2 C1011 ( .A(state[22]), .B(N213), .Z(N214) );
  GTECH_OR2 C1012 ( .A(state[21]), .B(N214), .Z(N215) );
  GTECH_OR2 C1013 ( .A(state[20]), .B(N215), .Z(N216) );
  GTECH_OR2 C1014 ( .A(state[19]), .B(N216), .Z(N217) );
  GTECH_OR2 C1015 ( .A(state[18]), .B(N217), .Z(N218) );
  GTECH_OR2 C1016 ( .A(state[17]), .B(N218), .Z(N219) );
  GTECH_OR2 C1017 ( .A(state[16]), .B(N219), .Z(N220) );
  GTECH_OR2 C1018 ( .A(state[15]), .B(N220), .Z(N221) );
  GTECH_OR2 C1019 ( .A(state[14]), .B(N221), .Z(N222) );
  GTECH_OR2 C1020 ( .A(state[13]), .B(N222), .Z(N223) );
  GTECH_OR2 C1021 ( .A(state[12]), .B(N223), .Z(N224) );
  GTECH_OR2 C1022 ( .A(state[11]), .B(N224), .Z(N225) );
  GTECH_OR2 C1023 ( .A(state[10]), .B(N225), .Z(N226) );
  GTECH_OR2 C1024 ( .A(state[9]), .B(N226), .Z(N227) );
  GTECH_OR2 C1025 ( .A(state[8]), .B(N227), .Z(N228) );
  GTECH_OR2 C1026 ( .A(state[7]), .B(N228), .Z(N229) );
  GTECH_OR2 C1027 ( .A(state[6]), .B(N229), .Z(N230) );
  GTECH_OR2 C1028 ( .A(state[5]), .B(N230), .Z(N231) );
  GTECH_OR2 C1029 ( .A(state[4]), .B(N231), .Z(N232) );
  GTECH_OR2 C1030 ( .A(state[3]), .B(N232), .Z(N233) );
  GTECH_OR2 C1031 ( .A(state[2]), .B(N233), .Z(N234) );
  GTECH_OR2 C1032 ( .A(state[1]), .B(N234), .Z(N235) );
  GTECH_OR2 C1033 ( .A(state[0]), .B(N235), .Z(N236) );
  GTECH_NOT I_2 ( .A(N236), .Z(N237) );
  GTECH_OR2 C1036 ( .A(state[30]), .B(state[31]), .Z(N238) );
  GTECH_OR2 C1037 ( .A(state[29]), .B(N238), .Z(N239) );
  GTECH_OR2 C1038 ( .A(state[28]), .B(N239), .Z(N240) );
  GTECH_OR2 C1039 ( .A(state[27]), .B(N240), .Z(N241) );
  GTECH_OR2 C1040 ( .A(state[26]), .B(N241), .Z(N242) );
  GTECH_OR2 C1041 ( .A(state[25]), .B(N242), .Z(N243) );
  GTECH_OR2 C1042 ( .A(state[24]), .B(N243), .Z(N244) );
  GTECH_OR2 C1043 ( .A(state[23]), .B(N244), .Z(N245) );
  GTECH_OR2 C1044 ( .A(state[22]), .B(N245), .Z(N246) );
  GTECH_OR2 C1045 ( .A(state[21]), .B(N246), .Z(N247) );
  GTECH_OR2 C1046 ( .A(state[20]), .B(N247), .Z(N248) );
  GTECH_OR2 C1047 ( .A(state[19]), .B(N248), .Z(N249) );
  GTECH_OR2 C1048 ( .A(state[18]), .B(N249), .Z(N250) );
  GTECH_OR2 C1049 ( .A(state[17]), .B(N250), .Z(N251) );
  GTECH_OR2 C1050 ( .A(state[16]), .B(N251), .Z(N252) );
  GTECH_OR2 C1051 ( .A(state[15]), .B(N252), .Z(N253) );
  GTECH_OR2 C1052 ( .A(state[14]), .B(N253), .Z(N254) );
  GTECH_OR2 C1053 ( .A(state[13]), .B(N254), .Z(N255) );
  GTECH_OR2 C1054 ( .A(state[12]), .B(N255), .Z(N256) );
  GTECH_OR2 C1055 ( .A(state[11]), .B(N256), .Z(N257) );
  GTECH_OR2 C1056 ( .A(state[10]), .B(N257), .Z(N258) );
  GTECH_OR2 C1057 ( .A(state[9]), .B(N258), .Z(N259) );
  GTECH_OR2 C1058 ( .A(state[8]), .B(N259), .Z(N260) );
  GTECH_OR2 C1059 ( .A(state[7]), .B(N260), .Z(N261) );
  GTECH_OR2 C1060 ( .A(state[6]), .B(N261), .Z(N262) );
  GTECH_OR2 C1061 ( .A(state[5]), .B(N262), .Z(N263) );
  GTECH_OR2 C1062 ( .A(state[4]), .B(N263), .Z(N264) );
  GTECH_OR2 C1063 ( .A(state[3]), .B(N264), .Z(N265) );
  GTECH_OR2 C1064 ( .A(state[2]), .B(N265), .Z(N266) );
  GTECH_OR2 C1065 ( .A(state[1]), .B(N266), .Z(N267) );
  GTECH_OR2 C1066 ( .A(N173), .B(N267), .Z(N268) );
  GTECH_NOT I_3 ( .A(N268), .Z(N269) );
  GTECH_OR2 C1068 ( .A(remaining[14]), .B(remaining[15]), .Z(N270) );
  GTECH_OR2 C1069 ( .A(remaining[13]), .B(N270), .Z(N271) );
  GTECH_OR2 C1070 ( .A(remaining[12]), .B(N271), .Z(N272) );
  GTECH_OR2 C1071 ( .A(remaining[11]), .B(N272), .Z(N273) );
  GTECH_OR2 C1072 ( .A(remaining[10]), .B(N273), .Z(N274) );
  GTECH_OR2 C1073 ( .A(remaining[9]), .B(N274), .Z(N275) );
  GTECH_OR2 C1074 ( .A(remaining[8]), .B(N275), .Z(N276) );
  GTECH_OR2 C1075 ( .A(remaining[7]), .B(N276), .Z(N277) );
  GTECH_OR2 C1076 ( .A(remaining[6]), .B(N277), .Z(N278) );
  GTECH_OR2 C1077 ( .A(remaining[5]), .B(N278), .Z(N279) );
  GTECH_OR2 C1078 ( .A(remaining[4]), .B(N279), .Z(N280) );
  GTECH_OR2 C1079 ( .A(remaining[3]), .B(N280), .Z(N281) );
  GTECH_OR2 C1080 ( .A(remaining[2]), .B(N281), .Z(N282) );
  GTECH_OR2 C1081 ( .A(remaining[1]), .B(N282), .Z(N283) );
  GTECH_OR2 C1082 ( .A(remaining[0]), .B(N283), .Z(N284) );
  GTECH_NOT I_4 ( .A(N284), .Z(N285) );
  ADD_UNS_OP add_68 ( .A({\buf_inst[mema_offset][15] , 
        \buf_inst[mema_offset][14] , \buf_inst[mema_offset][13] , 
        \buf_inst[mema_offset][12] , \buf_inst[mema_offset][11] , 
        \buf_inst[mema_offset][10] , \buf_inst[mema_offset][9] , 
        \buf_inst[mema_offset][8] , \buf_inst[mema_offset][7] , 
        \buf_inst[mema_offset][6] , \buf_inst[mema_offset][5] , 
        \buf_inst[mema_offset][4] , \buf_inst[mema_offset][3] , 
        \buf_inst[mema_offset][2] , \buf_inst[mema_offset][1] , 
        \buf_inst[mema_offset][0] }), .B(a_inc[0]), .Z({N83, N82, N81, N80, 
        N79, N78, N77, N76, N75, N74, N73, N72, N71, N70, N69, N68}) );
  ADD_UNS_OP add_69 ( .A({\buf_inst[memb_offset][15] , 
        \buf_inst[memb_offset][14] , \buf_inst[memb_offset][13] , 
        \buf_inst[memb_offset][12] , \buf_inst[memb_offset][11] , 
        \buf_inst[memb_offset][10] , \buf_inst[memb_offset][9] , 
        \buf_inst[memb_offset][8] , \buf_inst[memb_offset][7] , 
        \buf_inst[memb_offset][6] , \buf_inst[memb_offset][5] , 
        \buf_inst[memb_offset][4] , \buf_inst[memb_offset][3] , 
        \buf_inst[memb_offset][2] , \buf_inst[memb_offset][1] , 
        \buf_inst[memb_offset][0] }), .B(b_inc[0]), .Z({N99, N98, N97, N96, 
        N95, N94, N93, N92, N91, N90, N89, N88, N87, N86, N85, N84}) );
  SUB_UNS_OP sub_73 ( .A(remaining), .B(1'b1), .Z({N115, N114, N113, N112, 
        N111, N110, N109, N108, N107, N106, N105, N104, N103, N102, N101, N100}) );
  SELECT_OP C1085 ( .DATA1(inst_valid), .DATA2(N285), .CONTROL1(N0), 
        .CONTROL2(N1), .Z(N116) );
  GTECH_BUF B_0 ( .A(N173), .Z(N0) );
  GTECH_BUF B_1 ( .A(state[0]), .Z(N1) );
  SELECT_OP C1086 ( .DATA1({inst_valid, inst_valid}), .DATA2({1'b0, 1'b1}), 
        .CONTROL1(N0), .CONTROL2(N1), .Z({N150, N117}) );
  SELECT_OP C1087 ( .DATA1({\inst[buf_instruction][mema_offset][15] , 
        \inst[buf_instruction][mema_offset][14] , 
        \inst[buf_instruction][mema_offset][13] , 
        \inst[buf_instruction][mema_offset][12] , 
        \inst[buf_instruction][mema_offset][11] , 
        \inst[buf_instruction][mema_offset][10] , 
        \inst[buf_instruction][mema_offset][9] , 
        \inst[buf_instruction][mema_offset][8] , 
        \inst[buf_instruction][mema_offset][7] , 
        \inst[buf_instruction][mema_offset][6] , 
        \inst[buf_instruction][mema_offset][5] , 
        \inst[buf_instruction][mema_offset][4] , 
        \inst[buf_instruction][mema_offset][3] , 
        \inst[buf_instruction][mema_offset][2] , 
        \inst[buf_instruction][mema_offset][1] , 
        \inst[buf_instruction][mema_offset][0] , 
        \inst[buf_instruction][memb_offset][15] , 
        \inst[buf_instruction][memb_offset][14] , 
        \inst[buf_instruction][memb_offset][13] , 
        \inst[buf_instruction][memb_offset][12] , 
        \inst[buf_instruction][memb_offset][11] , 
        \inst[buf_instruction][memb_offset][10] , 
        \inst[buf_instruction][memb_offset][9] , 
        \inst[buf_instruction][memb_offset][8] , 
        \inst[buf_instruction][memb_offset][7] , 
        \inst[buf_instruction][memb_offset][6] , 
        \inst[buf_instruction][memb_offset][5] , 
        \inst[buf_instruction][memb_offset][4] , 
        \inst[buf_instruction][memb_offset][3] , 
        \inst[buf_instruction][memb_offset][2] , 
        \inst[buf_instruction][memb_offset][1] , 
        \inst[buf_instruction][memb_offset][0] }), .DATA2({N83, N82, N81, N80, 
        N79, N78, N77, N76, N75, N74, N73, N72, N71, N70, N69, N68, N99, N98, 
        N97, N96, N95, N94, N93, N92, N91, N90, N89, N88, N87, N86, N85, N84}), 
        .CONTROL1(N0), .CONTROL2(N1), .Z({N149, N148, N147, N146, N145, N144, 
        N143, N142, N141, N140, N139, N138, N137, N136, N135, N134, N133, N132, 
        N131, N130, N129, N128, N127, N126, N125, N124, N123, N122, N121, N120, 
        N119, N118}) );
  SELECT_OP C1088 ( .DATA1(inst_valid), .DATA2(N284), .CONTROL1(N0), 
        .CONTROL2(N1), .Z(N151) );
  SELECT_OP C1089 ( .DATA1({\inst[count][15] , \inst[count][14] , 
        \inst[count][13] , \inst[count][12] , \inst[count][11] , 
        \inst[count][10] , \inst[count][9] , \inst[count][8] , 
        \inst[count][7] , \inst[count][6] , \inst[count][5] , \inst[count][4] , 
        \inst[count][3] , \inst[count][2] , \inst[count][1] , \inst[count][0] }), .DATA2({N115, N114, N113, N112, N111, N110, N109, N108, N107, N106, N105, 
        N104, N103, N102, N101, N100}), .CONTROL1(N0), .CONTROL2(N1), .Z({N167, 
        N166, N165, N164, N163, N162, N161, N160, N159, N158, N157, N156, N155, 
        N154, N153, N152}) );
  SELECT_OP C1090 ( .DATA1(N150), .DATA2(1'b0), .CONTROL1(N2), .CONTROL2(N168), 
        .Z(N169) );
  GTECH_BUF B_2 ( .A(N65), .Z(N2) );
  SELECT_OP C1091 ( .DATA1(N151), .DATA2(1'b0), .CONTROL1(N2), .CONTROL2(N168), 
        .Z(N170) );
  SELECT_OP C1092 ( .DATA1(N116), .DATA2(1'b0), .CONTROL1(N2), .CONTROL2(N168), 
        .Z(N171) );
  SELECT_OP C1093 ( .DATA1(N117), .DATA2(1'b0), .CONTROL1(N2), .CONTROL2(N168), 
        .Z(N172) );
  GTECH_AND2 C1096 ( .A(N237), .B(inst_valid), .Z(inst_exec_begins) );
  GTECH_NOT I_5 ( .A(rst_n), .Z(N3) );
  GTECH_BUF B_3 ( .A(rst_n), .Z(N4) );
  GTECH_NOT I_6 ( .A(state[31]), .Z(N5) );
  GTECH_NOT I_7 ( .A(state[30]), .Z(N6) );
  GTECH_NOT I_8 ( .A(state[29]), .Z(N7) );
  GTECH_NOT I_9 ( .A(state[28]), .Z(N8) );
  GTECH_NOT I_10 ( .A(state[27]), .Z(N9) );
  GTECH_NOT I_11 ( .A(state[26]), .Z(N10) );
  GTECH_NOT I_12 ( .A(state[25]), .Z(N11) );
  GTECH_NOT I_13 ( .A(state[24]), .Z(N12) );
  GTECH_NOT I_14 ( .A(state[23]), .Z(N13) );
  GTECH_NOT I_15 ( .A(state[22]), .Z(N14) );
  GTECH_NOT I_16 ( .A(state[21]), .Z(N15) );
  GTECH_NOT I_17 ( .A(state[20]), .Z(N16) );
  GTECH_NOT I_18 ( .A(state[19]), .Z(N17) );
  GTECH_NOT I_19 ( .A(state[18]), .Z(N18) );
  GTECH_NOT I_20 ( .A(state[17]), .Z(N19) );
  GTECH_NOT I_21 ( .A(state[16]), .Z(N20) );
  GTECH_NOT I_22 ( .A(state[15]), .Z(N21) );
  GTECH_NOT I_23 ( .A(state[14]), .Z(N22) );
  GTECH_NOT I_24 ( .A(state[13]), .Z(N23) );
  GTECH_NOT I_25 ( .A(state[12]), .Z(N24) );
  GTECH_NOT I_26 ( .A(state[11]), .Z(N25) );
  GTECH_NOT I_27 ( .A(state[10]), .Z(N26) );
  GTECH_NOT I_28 ( .A(state[9]), .Z(N27) );
  GTECH_NOT I_29 ( .A(state[8]), .Z(N28) );
  GTECH_NOT I_30 ( .A(state[7]), .Z(N29) );
  GTECH_NOT I_31 ( .A(state[6]), .Z(N30) );
  GTECH_NOT I_32 ( .A(state[5]), .Z(N31) );
  GTECH_NOT I_33 ( .A(state[4]), .Z(N32) );
  GTECH_NOT I_34 ( .A(state[3]), .Z(N33) );
  GTECH_NOT I_35 ( .A(state[2]), .Z(N34) );
  GTECH_NOT I_36 ( .A(state[1]), .Z(N35) );
  GTECH_AND2 C1132 ( .A(N4), .B(N65), .Z(N66) );
  GTECH_AND2 C1137 ( .A(N66), .B(state[0]), .Z(N67) );
  GTECH_AND2 C1140 ( .A(N67), .B(N284), .Z(net5373) );
  GTECH_NOT I_37 ( .A(N65), .Z(N168) );
endmodule


module buffer ( clk, rst_n, .buf_inst({\buf_inst[opcode][1] , 
        \buf_inst[opcode][0] , \buf_inst[mode][1] , \buf_inst[mode][0] , 
        \buf_inst[mema_offset][15] , \buf_inst[mema_offset][14] , 
        \buf_inst[mema_offset][13] , \buf_inst[mema_offset][12] , 
        \buf_inst[mema_offset][11] , \buf_inst[mema_offset][10] , 
        \buf_inst[mema_offset][9] , \buf_inst[mema_offset][8] , 
        \buf_inst[mema_offset][7] , \buf_inst[mema_offset][6] , 
        \buf_inst[mema_offset][5] , \buf_inst[mema_offset][4] , 
        \buf_inst[mema_offset][3] , \buf_inst[mema_offset][2] , 
        \buf_inst[mema_offset][1] , \buf_inst[mema_offset][0] , 
        \buf_inst[memb_offset][15] , \buf_inst[memb_offset][14] , 
        \buf_inst[memb_offset][13] , \buf_inst[memb_offset][12] , 
        \buf_inst[memb_offset][11] , \buf_inst[memb_offset][10] , 
        \buf_inst[memb_offset][9] , \buf_inst[memb_offset][8] , 
        \buf_inst[memb_offset][7] , \buf_inst[memb_offset][6] , 
        \buf_inst[memb_offset][5] , \buf_inst[memb_offset][4] , 
        \buf_inst[memb_offset][3] , \buf_inst[memb_offset][2] , 
        \buf_inst[memb_offset][1] , \buf_inst[memb_offset][0] }), 
        buf_inst_valid, matrix_data, vector_data, output_data );
  output [511:0] matrix_data;
  output [31:0] vector_data;
  input [511:0] output_data;
  input clk, rst_n, \buf_inst[opcode][1] , \buf_inst[opcode][0] ,
         \buf_inst[mode][1] , \buf_inst[mode][0] , \buf_inst[mema_offset][15] ,
         \buf_inst[mema_offset][14] , \buf_inst[mema_offset][13] ,
         \buf_inst[mema_offset][12] , \buf_inst[mema_offset][11] ,
         \buf_inst[mema_offset][10] , \buf_inst[mema_offset][9] ,
         \buf_inst[mema_offset][8] , \buf_inst[mema_offset][7] ,
         \buf_inst[mema_offset][6] , \buf_inst[mema_offset][5] ,
         \buf_inst[mema_offset][4] , \buf_inst[mema_offset][3] ,
         \buf_inst[mema_offset][2] , \buf_inst[mema_offset][1] ,
         \buf_inst[mema_offset][0] , \buf_inst[memb_offset][15] ,
         \buf_inst[memb_offset][14] , \buf_inst[memb_offset][13] ,
         \buf_inst[memb_offset][12] , \buf_inst[memb_offset][11] ,
         \buf_inst[memb_offset][10] , \buf_inst[memb_offset][9] ,
         \buf_inst[memb_offset][8] , \buf_inst[memb_offset][7] ,
         \buf_inst[memb_offset][6] , \buf_inst[memb_offset][5] ,
         \buf_inst[memb_offset][4] , \buf_inst[memb_offset][3] ,
         \buf_inst[memb_offset][2] , \buf_inst[memb_offset][1] ,
         \buf_inst[memb_offset][0] , buf_inst_valid;
  wire   N0, N1, N2, N3, N4, N5, N6, N7, N8, N9, is_read, is_write, _0_net_,
         N10, N11, N12, N13, N14, N15, N16, N17, N18, N19, N20, N21, N22, N23,
         N24, N25, _5_net_, N26, N27, N28, N29, N30, N31, N32, N33, N34, N35,
         N36, N37, N38, N39, N40, N41, N42, N43, N44, N45, N46, N47, N48, N49,
         N50, N51, N52, N53, N54, N55, N56, N57, N58, N59, N60, N61, N62, N63,
         N64, N65, N66, N67, N68, N69, N70, N71, N72, N73, N74, N75, N76, N77,
         N78, N79, N80, N81, N82, N83, N84, N85, N86, write_control_n, N87,
         N88, N89, N90, N91;
  wire   [13:0] mem1_addr;
  wire   [31:0] mem1_q;
  wire   [1:0] mode_q;
  wire   [1:0] select_q;

  array_DW512_NW65536_AW16 u_matrix_mem ( .clk(clk), .cen(_0_net_), .wen({1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1}), .gwen(1'b1), .a({
        \buf_inst[mema_offset][15] , \buf_inst[mema_offset][14] , 
        \buf_inst[mema_offset][13] , \buf_inst[mema_offset][12] , 
        \buf_inst[mema_offset][11] , \buf_inst[mema_offset][10] , 
        \buf_inst[mema_offset][9] , \buf_inst[mema_offset][8] , 
        \buf_inst[mema_offset][7] , \buf_inst[mema_offset][6] , 
        \buf_inst[mema_offset][5] , \buf_inst[mema_offset][4] , 
        \buf_inst[mema_offset][3] , \buf_inst[mema_offset][2] , 
        \buf_inst[mema_offset][1] , \buf_inst[mema_offset][0] }), .d({1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .q(matrix_data) );
  array_DW32_NW16384_AW14 u_vector_mem ( .clk(clk), .cen(_5_net_), .wen({1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1}), .gwen(1'b1), .a(mem1_addr), 
        .d({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .q(mem1_q) );
  \**SEQGEN**  \select_q_reg[1]  ( .clear(N26), .preset(1'b0), .next_state(
        \buf_inst[memb_offset][1] ), .clocked_on(clk), .data_in(1'b0), 
        .enable(1'b0), .Q(select_q[1]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(is_read) );
  \**SEQGEN**  \select_q_reg[0]  ( .clear(N26), .preset(1'b0), .next_state(
        \buf_inst[memb_offset][0] ), .clocked_on(clk), .data_in(1'b0), 
        .enable(1'b0), .Q(select_q[0]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(is_read) );
  \**SEQGEN**  \mode_q_reg[1]  ( .clear(1'b0), .preset(N26), .next_state(
        \buf_inst[mode][1] ), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(mode_q[1]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(is_read) );
  \**SEQGEN**  \mode_q_reg[0]  ( .clear(N26), .preset(1'b0), .next_state(
        \buf_inst[mode][0] ), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), 
        .Q(mode_q[0]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(is_read) );
  array_DW512_NW65536_AW16_INITIALIZE_MEMORY1 u_output_mem ( .clk(clk), .cen(
        1'b0), .wen({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), 
        .gwen(write_control_n), .a({\buf_inst[mema_offset][15] , 
        \buf_inst[mema_offset][14] , \buf_inst[mema_offset][13] , 
        \buf_inst[mema_offset][12] , \buf_inst[mema_offset][11] , 
        \buf_inst[mema_offset][10] , \buf_inst[mema_offset][9] , 
        \buf_inst[mema_offset][8] , \buf_inst[mema_offset][7] , 
        \buf_inst[mema_offset][6] , \buf_inst[mema_offset][5] , 
        \buf_inst[mema_offset][4] , \buf_inst[mema_offset][3] , 
        \buf_inst[mema_offset][2] , \buf_inst[mema_offset][1] , 
        \buf_inst[mema_offset][0] }), .d(output_data) );
  GTECH_NOT I_0 ( .A(\buf_inst[opcode][0] ), .Z(N87) );
  GTECH_OR2 C254 ( .A(N87), .B(\buf_inst[opcode][1] ), .Z(N88) );
  GTECH_NOT I_1 ( .A(N88), .Z(N89) );
  GTECH_OR2 C256 ( .A(\buf_inst[opcode][0] ), .B(\buf_inst[opcode][1] ), .Z(
        N90) );
  GTECH_NOT I_2 ( .A(N90), .Z(N91) );
  SELECT_OP C258 ( .DATA1({\buf_inst[memb_offset][15] , 
        \buf_inst[memb_offset][14] , \buf_inst[memb_offset][13] , 
        \buf_inst[memb_offset][12] , \buf_inst[memb_offset][11] , 
        \buf_inst[memb_offset][10] , \buf_inst[memb_offset][9] , 
        \buf_inst[memb_offset][8] , \buf_inst[memb_offset][7] , 
        \buf_inst[memb_offset][6] , \buf_inst[memb_offset][5] , 
        \buf_inst[memb_offset][4] , \buf_inst[memb_offset][3] , 
        \buf_inst[memb_offset][2] }), .DATA2({\buf_inst[memb_offset][14] , 
        \buf_inst[memb_offset][13] , \buf_inst[memb_offset][12] , 
        \buf_inst[memb_offset][11] , \buf_inst[memb_offset][10] , 
        \buf_inst[memb_offset][9] , \buf_inst[memb_offset][8] , 
        \buf_inst[memb_offset][7] , \buf_inst[memb_offset][6] , 
        \buf_inst[memb_offset][5] , \buf_inst[memb_offset][4] , 
        \buf_inst[memb_offset][3] , \buf_inst[memb_offset][2] , 
        \buf_inst[memb_offset][1] }), .CONTROL1(N0), .CONTROL2(N1), .Z({N25, 
        N24, N23, N22, N21, N20, N19, N18, N17, N16, N15, N14, N13, N12}) );
  GTECH_BUF B_0 ( .A(N11), .Z(N0) );
  GTECH_BUF B_1 ( .A(\buf_inst[mode][0] ), .Z(N1) );
  SELECT_OP C259 ( .DATA1({N25, N24, N23, N22, N21, N20, N19, N18, N17, N16, 
        N15, N14, N13, N12}), .DATA2({\buf_inst[memb_offset][13] , 
        \buf_inst[memb_offset][12] , \buf_inst[memb_offset][11] , 
        \buf_inst[memb_offset][10] , \buf_inst[memb_offset][9] , 
        \buf_inst[memb_offset][8] , \buf_inst[memb_offset][7] , 
        \buf_inst[memb_offset][6] , \buf_inst[memb_offset][5] , 
        \buf_inst[memb_offset][4] , \buf_inst[memb_offset][3] , 
        \buf_inst[memb_offset][2] , \buf_inst[memb_offset][1] , 
        \buf_inst[memb_offset][0] }), .CONTROL1(N2), .CONTROL2(N3), .Z(
        mem1_addr) );
  GTECH_BUF B_2 ( .A(N10), .Z(N2) );
  GTECH_BUF B_3 ( .A(\buf_inst[mode][1] ), .Z(N3) );
  SELECT_OP C260 ( .DATA1(mem1_q[31:16]), .DATA2(mem1_q[15:0]), .CONTROL1(N4), 
        .CONTROL2(N29), .Z({N45, N44, N43, N42, N41, N40, N39, N38, N37, N36, 
        N35, N34, N33, N32, N31, N30}) );
  GTECH_BUF B_4 ( .A(select_q[1]), .Z(N4) );
  SELECT_OP C261 ( .DATA1({N45, N44, N43, N42, N41, N40, N39, N38}), .DATA2({
        N37, N36, N35, N34, N33, N32, N31, N30}), .CONTROL1(N5), .CONTROL2(N46), .Z({N54, N53, N52, N51, N50, N49, N48, N47}) );
  GTECH_BUF B_5 ( .A(select_q[0]), .Z(N5) );
  SELECT_OP C262 ( .DATA1(mem1_q[31:16]), .DATA2(mem1_q[15:0]), .CONTROL1(N5), 
        .CONTROL2(N46), .Z({N70, N69, N68, N67, N66, N65, N64, N63, N62, N61, 
        N60, N59, N58, N57, N56, N55}) );
  SELECT_OP C263 ( .DATA1({N54, N53, N52, N51, N50, N49, N48, N47, N54, N53, 
        N52, N51, N50, N49, N48, N47}), .DATA2({N70, N69, N68, N67, N66, N65, 
        N64, N63, N62, N61, N60, N59, N58, N57, N56, N55}), .CONTROL1(N6), 
        .CONTROL2(N7), .Z({N86, N85, N84, N83, N82, N81, N80, N79, N78, N77, 
        N76, N75, N74, N73, N72, N71}) );
  GTECH_BUF B_6 ( .A(N28), .Z(N6) );
  GTECH_BUF B_7 ( .A(mode_q[0]), .Z(N7) );
  SELECT_OP C264 ( .DATA1({N86, N85, N84, N83, N82, N81, N80, N79, N78, N77, 
        N76, N75, N74, N73, N72, N71, N86, N85, N84, N83, N82, N81, N80, N79, 
        N78, N77, N76, N75, N74, N73, N72, N71}), .DATA2(mem1_q), .CONTROL1(N8), .CONTROL2(N9), .Z(vector_data) );
  GTECH_BUF B_8 ( .A(N27), .Z(N8) );
  GTECH_BUF B_9 ( .A(mode_q[1]), .Z(N9) );
  GTECH_AND2 C267 ( .A(buf_inst_valid), .B(N91), .Z(is_read) );
  GTECH_AND2 C268 ( .A(buf_inst_valid), .B(N89), .Z(is_write) );
  GTECH_NOT I_3 ( .A(is_read), .Z(_0_net_) );
  GTECH_NOT I_4 ( .A(\buf_inst[mode][1] ), .Z(N10) );
  GTECH_NOT I_5 ( .A(\buf_inst[mode][0] ), .Z(N11) );
  GTECH_NOT I_6 ( .A(is_read), .Z(_5_net_) );
  GTECH_NOT I_7 ( .A(rst_n), .Z(N26) );
  GTECH_NOT I_8 ( .A(mode_q[1]), .Z(N27) );
  GTECH_NOT I_9 ( .A(mode_q[0]), .Z(N28) );
  GTECH_NOT I_10 ( .A(select_q[1]), .Z(N29) );
  GTECH_NOT I_11 ( .A(select_q[0]), .Z(N46) );
  GTECH_NOT I_12 ( .A(is_write), .Z(write_control_n) );
endmodule


module pe_out_lane_W16_OW8 ( x, y );
  input [15:0] x;
  output [7:0] y;
  wire   N0, fits, N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14,
         N15, N16, N17, N18, N19, N20, N21;

  SELECT_OP C26 ( .DATA1(x[7:0]), .DATA2({1'b1, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0}), .DATA3({1'b0, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1}), 
        .CONTROL1(N0), .CONTROL2(N4), .CONTROL3(N2), .Z(y) );
  GTECH_BUF B_0 ( .A(fits), .Z(N0) );
  GTECH_OR2 C29 ( .A(N12), .B(N21), .Z(fits) );
  GTECH_AND2 C30 ( .A(N11), .B(x[7]), .Z(N12) );
  GTECH_AND2 C31 ( .A(N10), .B(x[8]), .Z(N11) );
  GTECH_AND2 C32 ( .A(N9), .B(x[9]), .Z(N10) );
  GTECH_AND2 C33 ( .A(N8), .B(x[10]), .Z(N9) );
  GTECH_AND2 C34 ( .A(N7), .B(x[11]), .Z(N8) );
  GTECH_AND2 C35 ( .A(N6), .B(x[12]), .Z(N7) );
  GTECH_AND2 C36 ( .A(N5), .B(x[13]), .Z(N6) );
  GTECH_AND2 C37 ( .A(x[15]), .B(x[14]), .Z(N5) );
  GTECH_NOT I_0 ( .A(N20), .Z(N21) );
  GTECH_OR2 C39 ( .A(N19), .B(x[7]), .Z(N20) );
  GTECH_OR2 C40 ( .A(N18), .B(x[8]), .Z(N19) );
  GTECH_OR2 C41 ( .A(N17), .B(x[9]), .Z(N18) );
  GTECH_OR2 C42 ( .A(N16), .B(x[10]), .Z(N17) );
  GTECH_OR2 C43 ( .A(N15), .B(x[11]), .Z(N16) );
  GTECH_OR2 C44 ( .A(N14), .B(x[12]), .Z(N15) );
  GTECH_OR2 C45 ( .A(N13), .B(x[13]), .Z(N14) );
  GTECH_OR2 C46 ( .A(x[15]), .B(x[14]), .Z(N13) );
  GTECH_OR2 C49 ( .A(x[15]), .B(fits), .Z(N1) );
  GTECH_NOT I_1 ( .A(N1), .Z(N2) );
  GTECH_NOT I_2 ( .A(fits), .Z(N3) );
  GTECH_AND2 C52 ( .A(x[15]), .B(N3), .Z(N4) );
endmodule


module pe_out_lane_W32_OW16 ( x, y );
  input [31:0] x;
  output [15:0] y;
  wire   N0, fits, N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14,
         N15, N16, N17, N18, N19, N20, N21, N22, N23, N24, N25, N26, N27, N28,
         N29, N30, N31, N32, N33, N34, N35, N36, N37;

  SELECT_OP C34 ( .DATA1(x[15:0]), .DATA2({1'b1, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .DATA3({
        1'b0, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1}), .CONTROL1(N0), .CONTROL2(N4), .CONTROL3(N2), 
        .Z(y) );
  GTECH_BUF B_0 ( .A(fits), .Z(N0) );
  GTECH_OR2 C37 ( .A(N20), .B(N37), .Z(fits) );
  GTECH_AND2 C38 ( .A(N19), .B(x[15]), .Z(N20) );
  GTECH_AND2 C39 ( .A(N18), .B(x[16]), .Z(N19) );
  GTECH_AND2 C40 ( .A(N17), .B(x[17]), .Z(N18) );
  GTECH_AND2 C41 ( .A(N16), .B(x[18]), .Z(N17) );
  GTECH_AND2 C42 ( .A(N15), .B(x[19]), .Z(N16) );
  GTECH_AND2 C43 ( .A(N14), .B(x[20]), .Z(N15) );
  GTECH_AND2 C44 ( .A(N13), .B(x[21]), .Z(N14) );
  GTECH_AND2 C45 ( .A(N12), .B(x[22]), .Z(N13) );
  GTECH_AND2 C46 ( .A(N11), .B(x[23]), .Z(N12) );
  GTECH_AND2 C47 ( .A(N10), .B(x[24]), .Z(N11) );
  GTECH_AND2 C48 ( .A(N9), .B(x[25]), .Z(N10) );
  GTECH_AND2 C49 ( .A(N8), .B(x[26]), .Z(N9) );
  GTECH_AND2 C50 ( .A(N7), .B(x[27]), .Z(N8) );
  GTECH_AND2 C51 ( .A(N6), .B(x[28]), .Z(N7) );
  GTECH_AND2 C52 ( .A(N5), .B(x[29]), .Z(N6) );
  GTECH_AND2 C53 ( .A(x[31]), .B(x[30]), .Z(N5) );
  GTECH_NOT I_0 ( .A(N36), .Z(N37) );
  GTECH_OR2 C55 ( .A(N35), .B(x[15]), .Z(N36) );
  GTECH_OR2 C56 ( .A(N34), .B(x[16]), .Z(N35) );
  GTECH_OR2 C57 ( .A(N33), .B(x[17]), .Z(N34) );
  GTECH_OR2 C58 ( .A(N32), .B(x[18]), .Z(N33) );
  GTECH_OR2 C59 ( .A(N31), .B(x[19]), .Z(N32) );
  GTECH_OR2 C60 ( .A(N30), .B(x[20]), .Z(N31) );
  GTECH_OR2 C61 ( .A(N29), .B(x[21]), .Z(N30) );
  GTECH_OR2 C62 ( .A(N28), .B(x[22]), .Z(N29) );
  GTECH_OR2 C63 ( .A(N27), .B(x[23]), .Z(N28) );
  GTECH_OR2 C64 ( .A(N26), .B(x[24]), .Z(N27) );
  GTECH_OR2 C65 ( .A(N25), .B(x[25]), .Z(N26) );
  GTECH_OR2 C66 ( .A(N24), .B(x[26]), .Z(N25) );
  GTECH_OR2 C67 ( .A(N23), .B(x[27]), .Z(N24) );
  GTECH_OR2 C68 ( .A(N22), .B(x[28]), .Z(N23) );
  GTECH_OR2 C69 ( .A(N21), .B(x[29]), .Z(N22) );
  GTECH_OR2 C70 ( .A(x[31]), .B(x[30]), .Z(N21) );
  GTECH_OR2 C73 ( .A(x[31]), .B(fits), .Z(N1) );
  GTECH_NOT I_1 ( .A(N1), .Z(N2) );
  GTECH_NOT I_2 ( .A(fits), .Z(N3) );
  GTECH_AND2 C76 ( .A(x[31]), .B(N3), .Z(N4) );
endmodule


module pe_out_lane_W64_OW32 ( x, y );
  input [63:0] x;
  output [31:0] y;
  wire   N0, fits, N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14,
         N15, N16, N17, N18, N19, N20, N21, N22, N23, N24, N25, N26, N27, N28,
         N29, N30, N31, N32, N33, N34, N35, N36, N37, N38, N39, N40, N41, N42,
         N43, N44, N45, N46, N47, N48, N49, N50, N51, N52, N53, N54, N55, N56,
         N57, N58, N59, N60, N61, N62, N63, N64, N65, N66, N67, N68, N69;

  SELECT_OP C50 ( .DATA1(x[31:0]), .DATA2({1'b1, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0}), .DATA3({1'b0, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1}), .CONTROL1(N0), .CONTROL2(N4), .CONTROL3(N2), .Z(y) );
  GTECH_BUF B_0 ( .A(fits), .Z(N0) );
  GTECH_OR2 C53 ( .A(N36), .B(N69), .Z(fits) );
  GTECH_AND2 C54 ( .A(N35), .B(x[31]), .Z(N36) );
  GTECH_AND2 C55 ( .A(N34), .B(x[32]), .Z(N35) );
  GTECH_AND2 C56 ( .A(N33), .B(x[33]), .Z(N34) );
  GTECH_AND2 C57 ( .A(N32), .B(x[34]), .Z(N33) );
  GTECH_AND2 C58 ( .A(N31), .B(x[35]), .Z(N32) );
  GTECH_AND2 C59 ( .A(N30), .B(x[36]), .Z(N31) );
  GTECH_AND2 C60 ( .A(N29), .B(x[37]), .Z(N30) );
  GTECH_AND2 C61 ( .A(N28), .B(x[38]), .Z(N29) );
  GTECH_AND2 C62 ( .A(N27), .B(x[39]), .Z(N28) );
  GTECH_AND2 C63 ( .A(N26), .B(x[40]), .Z(N27) );
  GTECH_AND2 C64 ( .A(N25), .B(x[41]), .Z(N26) );
  GTECH_AND2 C65 ( .A(N24), .B(x[42]), .Z(N25) );
  GTECH_AND2 C66 ( .A(N23), .B(x[43]), .Z(N24) );
  GTECH_AND2 C67 ( .A(N22), .B(x[44]), .Z(N23) );
  GTECH_AND2 C68 ( .A(N21), .B(x[45]), .Z(N22) );
  GTECH_AND2 C69 ( .A(N20), .B(x[46]), .Z(N21) );
  GTECH_AND2 C70 ( .A(N19), .B(x[47]), .Z(N20) );
  GTECH_AND2 C71 ( .A(N18), .B(x[48]), .Z(N19) );
  GTECH_AND2 C72 ( .A(N17), .B(x[49]), .Z(N18) );
  GTECH_AND2 C73 ( .A(N16), .B(x[50]), .Z(N17) );
  GTECH_AND2 C74 ( .A(N15), .B(x[51]), .Z(N16) );
  GTECH_AND2 C75 ( .A(N14), .B(x[52]), .Z(N15) );
  GTECH_AND2 C76 ( .A(N13), .B(x[53]), .Z(N14) );
  GTECH_AND2 C77 ( .A(N12), .B(x[54]), .Z(N13) );
  GTECH_AND2 C78 ( .A(N11), .B(x[55]), .Z(N12) );
  GTECH_AND2 C79 ( .A(N10), .B(x[56]), .Z(N11) );
  GTECH_AND2 C80 ( .A(N9), .B(x[57]), .Z(N10) );
  GTECH_AND2 C81 ( .A(N8), .B(x[58]), .Z(N9) );
  GTECH_AND2 C82 ( .A(N7), .B(x[59]), .Z(N8) );
  GTECH_AND2 C83 ( .A(N6), .B(x[60]), .Z(N7) );
  GTECH_AND2 C84 ( .A(N5), .B(x[61]), .Z(N6) );
  GTECH_AND2 C85 ( .A(x[63]), .B(x[62]), .Z(N5) );
  GTECH_NOT I_0 ( .A(N68), .Z(N69) );
  GTECH_OR2 C87 ( .A(N67), .B(x[31]), .Z(N68) );
  GTECH_OR2 C88 ( .A(N66), .B(x[32]), .Z(N67) );
  GTECH_OR2 C89 ( .A(N65), .B(x[33]), .Z(N66) );
  GTECH_OR2 C90 ( .A(N64), .B(x[34]), .Z(N65) );
  GTECH_OR2 C91 ( .A(N63), .B(x[35]), .Z(N64) );
  GTECH_OR2 C92 ( .A(N62), .B(x[36]), .Z(N63) );
  GTECH_OR2 C93 ( .A(N61), .B(x[37]), .Z(N62) );
  GTECH_OR2 C94 ( .A(N60), .B(x[38]), .Z(N61) );
  GTECH_OR2 C95 ( .A(N59), .B(x[39]), .Z(N60) );
  GTECH_OR2 C96 ( .A(N58), .B(x[40]), .Z(N59) );
  GTECH_OR2 C97 ( .A(N57), .B(x[41]), .Z(N58) );
  GTECH_OR2 C98 ( .A(N56), .B(x[42]), .Z(N57) );
  GTECH_OR2 C99 ( .A(N55), .B(x[43]), .Z(N56) );
  GTECH_OR2 C100 ( .A(N54), .B(x[44]), .Z(N55) );
  GTECH_OR2 C101 ( .A(N53), .B(x[45]), .Z(N54) );
  GTECH_OR2 C102 ( .A(N52), .B(x[46]), .Z(N53) );
  GTECH_OR2 C103 ( .A(N51), .B(x[47]), .Z(N52) );
  GTECH_OR2 C104 ( .A(N50), .B(x[48]), .Z(N51) );
  GTECH_OR2 C105 ( .A(N49), .B(x[49]), .Z(N50) );
  GTECH_OR2 C106 ( .A(N48), .B(x[50]), .Z(N49) );
  GTECH_OR2 C107 ( .A(N47), .B(x[51]), .Z(N48) );
  GTECH_OR2 C108 ( .A(N46), .B(x[52]), .Z(N47) );
  GTECH_OR2 C109 ( .A(N45), .B(x[53]), .Z(N46) );
  GTECH_OR2 C110 ( .A(N44), .B(x[54]), .Z(N45) );
  GTECH_OR2 C111 ( .A(N43), .B(x[55]), .Z(N44) );
  GTECH_OR2 C112 ( .A(N42), .B(x[56]), .Z(N43) );
  GTECH_OR2 C113 ( .A(N41), .B(x[57]), .Z(N42) );
  GTECH_OR2 C114 ( .A(N40), .B(x[58]), .Z(N41) );
  GTECH_OR2 C115 ( .A(N39), .B(x[59]), .Z(N40) );
  GTECH_OR2 C116 ( .A(N38), .B(x[60]), .Z(N39) );
  GTECH_OR2 C117 ( .A(N37), .B(x[61]), .Z(N38) );
  GTECH_OR2 C118 ( .A(x[63]), .B(x[62]), .Z(N37) );
  GTECH_OR2 C121 ( .A(x[63]), .B(fits), .Z(N1) );
  GTECH_NOT I_1 ( .A(N1), .Z(N2) );
  GTECH_NOT I_2 ( .A(fits), .Z(N3) );
  GTECH_AND2 C124 ( .A(x[63]), .B(N3), .Z(N4) );
endmodule


module pe_rnd_lane_W16 ( x, s, y );
  input [15:0] x;
  input [4:0] s;
  output [15:0] y;
  wire   N0, N1, N2, N3, N4, N5, N6, N7, N8, round_bit, N9, N10, N11, N12, N13,
         N14, N15, N16, N17, N18, N19, N20, N21, N22, N23, N24, sticky, N25,
         inc, N26, N27, N28, N29, N30, N31, N32, N33, N34, N35, N36, N37, N38,
         N39, N40, N41, N42, N43, N44, N45, N46, N47, N48, N49, N50, N51, N52,
         N53, N54, N55, N56, N57, N58, N59, N60, N61, N62, N63, N64, N65, N66,
         N67, N68, N69, N70, N71, N72, N73, N74, N75, N76, N77, N78, net31630,
         net31631, net31632, net31633, net31634, net31635, net31636, net31637,
         net31638, net31639, net31640, net31641, net31642, net31643, net31644;
  wire   [15:0] q;
  wire   [15:0] below_mask;

  ASHR_TC_UNS_OP sra_293 ( .A(x), .SH(s), .Z(q) );
  ASHR_UNS_UNS_OP srl_294 ( .A(x), .SH({N7, N6, N5, N4, N3}), .Z({net31630, 
        net31631, net31632, net31633, net31634, net31635, net31636, net31637, 
        net31638, net31639, net31640, net31641, net31642, net31643, net31644, 
        N8}) );
  ASH_UNS_UNS_OP sll_296 ( .A({1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1}), .SH({N7, N6, N5, N4, 
        N3}), .Z({N24, N23, N22, N21, N20, N19, N18, N17, N16, N15, N14, N13, 
        N12, N11, N10, N9}) );
  GTECH_OR2 C54 ( .A(s[3]), .B(s[4]), .Z(N43) );
  GTECH_OR2 C55 ( .A(s[2]), .B(N43), .Z(N44) );
  GTECH_OR2 C56 ( .A(s[1]), .B(N44), .Z(N45) );
  GTECH_OR2 C57 ( .A(s[0]), .B(N45), .Z(N46) );
  GTECH_NOT I_0 ( .A(N46), .Z(N47) );
  SUB_UNS_OP sub_294 ( .A(s), .B(1'b1), .Z({N7, N6, N5, N4, N3}) );
  ADD_UNS_OP add_301 ( .A(q), .B(inc), .Z({N42, N41, N40, N39, N38, N37, N36, 
        N35, N34, N33, N32, N31, N30, N29, N28, N27}) );
  SELECT_OP C64 ( .DATA1(1'b0), .DATA2(N8), .CONTROL1(N0), .CONTROL2(N1), .Z(
        round_bit) );
  GTECH_BUF B_0 ( .A(N47), .Z(N0) );
  GTECH_BUF B_1 ( .A(N46), .Z(N1) );
  SELECT_OP C65 ( .DATA1(1'b0), .DATA2(N25), .CONTROL1(N0), .CONTROL2(N1), .Z(
        sticky) );
  SELECT_OP C66 ( .DATA1({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .DATA2({N42, N41, N40, N39, 
        N38, N37, N36, N35, N34, N33, N32, N31, N30, N29, N28, N27}), 
        .CONTROL1(N2), .CONTROL2(N26), .Z(y) );
  GTECH_BUF B_2 ( .A(s[4]), .Z(N2) );
  GTECH_NOT I_1 ( .A(N24), .Z(below_mask[15]) );
  GTECH_NOT I_2 ( .A(N23), .Z(below_mask[14]) );
  GTECH_NOT I_3 ( .A(N22), .Z(below_mask[13]) );
  GTECH_NOT I_4 ( .A(N21), .Z(below_mask[12]) );
  GTECH_NOT I_5 ( .A(N20), .Z(below_mask[11]) );
  GTECH_NOT I_6 ( .A(N19), .Z(below_mask[10]) );
  GTECH_NOT I_7 ( .A(N18), .Z(below_mask[9]) );
  GTECH_NOT I_8 ( .A(N17), .Z(below_mask[8]) );
  GTECH_NOT I_9 ( .A(N16), .Z(below_mask[7]) );
  GTECH_NOT I_10 ( .A(N15), .Z(below_mask[6]) );
  GTECH_NOT I_11 ( .A(N14), .Z(below_mask[5]) );
  GTECH_NOT I_12 ( .A(N13), .Z(below_mask[4]) );
  GTECH_NOT I_13 ( .A(N12), .Z(below_mask[3]) );
  GTECH_NOT I_14 ( .A(N11), .Z(below_mask[2]) );
  GTECH_NOT I_15 ( .A(N10), .Z(below_mask[1]) );
  GTECH_NOT I_16 ( .A(N9), .Z(below_mask[0]) );
  GTECH_OR2 C87 ( .A(N76), .B(N77), .Z(N25) );
  GTECH_OR2 C88 ( .A(N74), .B(N75), .Z(N76) );
  GTECH_OR2 C89 ( .A(N72), .B(N73), .Z(N74) );
  GTECH_OR2 C90 ( .A(N70), .B(N71), .Z(N72) );
  GTECH_OR2 C91 ( .A(N68), .B(N69), .Z(N70) );
  GTECH_OR2 C92 ( .A(N66), .B(N67), .Z(N68) );
  GTECH_OR2 C93 ( .A(N64), .B(N65), .Z(N66) );
  GTECH_OR2 C94 ( .A(N62), .B(N63), .Z(N64) );
  GTECH_OR2 C95 ( .A(N60), .B(N61), .Z(N62) );
  GTECH_OR2 C96 ( .A(N58), .B(N59), .Z(N60) );
  GTECH_OR2 C97 ( .A(N56), .B(N57), .Z(N58) );
  GTECH_OR2 C98 ( .A(N54), .B(N55), .Z(N56) );
  GTECH_OR2 C99 ( .A(N52), .B(N53), .Z(N54) );
  GTECH_OR2 C100 ( .A(N50), .B(N51), .Z(N52) );
  GTECH_OR2 C101 ( .A(N48), .B(N49), .Z(N50) );
  GTECH_AND2 C102 ( .A(x[15]), .B(below_mask[15]), .Z(N48) );
  GTECH_AND2 C103 ( .A(x[14]), .B(below_mask[14]), .Z(N49) );
  GTECH_AND2 C104 ( .A(x[13]), .B(below_mask[13]), .Z(N51) );
  GTECH_AND2 C105 ( .A(x[12]), .B(below_mask[12]), .Z(N53) );
  GTECH_AND2 C106 ( .A(x[11]), .B(below_mask[11]), .Z(N55) );
  GTECH_AND2 C107 ( .A(x[10]), .B(below_mask[10]), .Z(N57) );
  GTECH_AND2 C108 ( .A(x[9]), .B(below_mask[9]), .Z(N59) );
  GTECH_AND2 C109 ( .A(x[8]), .B(below_mask[8]), .Z(N61) );
  GTECH_AND2 C110 ( .A(x[7]), .B(below_mask[7]), .Z(N63) );
  GTECH_AND2 C111 ( .A(x[6]), .B(below_mask[6]), .Z(N65) );
  GTECH_AND2 C112 ( .A(x[5]), .B(below_mask[5]), .Z(N67) );
  GTECH_AND2 C113 ( .A(x[4]), .B(below_mask[4]), .Z(N69) );
  GTECH_AND2 C114 ( .A(x[3]), .B(below_mask[3]), .Z(N71) );
  GTECH_AND2 C115 ( .A(x[2]), .B(below_mask[2]), .Z(N73) );
  GTECH_AND2 C116 ( .A(x[1]), .B(below_mask[1]), .Z(N75) );
  GTECH_AND2 C117 ( .A(x[0]), .B(below_mask[0]), .Z(N77) );
  GTECH_AND2 C118 ( .A(round_bit), .B(N78), .Z(inc) );
  GTECH_OR2 C119 ( .A(sticky), .B(q[0]), .Z(N78) );
  GTECH_NOT I_17 ( .A(s[4]), .Z(N26) );
  GTECH_BUF B_3 ( .A(N26) );
endmodule


module pe_rnd_lane_W32 ( x, s, y );
  input [31:0] x;
  input [4:0] s;
  output [31:0] y;
  wire   N0, N1, N2, N3, N4, N5, N6, N7, round_bit, N8, N9, N10, N11, N12, N13,
         N14, N15, N16, N17, N18, N19, N20, N21, N22, N23, N24, N25, N26, N27,
         N28, N29, N30, N31, N32, N33, N34, N35, N36, N37, N38, N39, sticky,
         N40, inc, N41, N42, N43, N44, N45, N46, N47, N48, N49, N50, N51, N52,
         N53, N54, N55, N56, N57, N58, N59, N60, N61, N62, N63, N64, N65, N66,
         N67, N68, N69, N70, N71, N72, N73, N74, N75, N76, N77, N78, N79, N80,
         N81, N82, N83, N84, N85, N86, N87, N88, N89, N90, N91, N92, N93, N94,
         N95, N96, N97, N98, N99, N100, N101, N102, N103, N104, N105, N106,
         N107, N108, net32298, net32299, net32300, net32301, net32302,
         net32303, net32304, net32305, net32306, net32307, net32308, net32309,
         net32310, net32311, net32312, net32313, net32314, net32315, net32316,
         net32317, net32318, net32319, net32320, net32321, net32322, net32323,
         net32324, net32325, net32326, net32327, net32328;
  wire   [31:0] q;
  wire   [31:0] below_mask;

  ASHR_TC_UNS_OP sra_293 ( .A(x), .SH(s), .Z(q) );
  ASHR_UNS_UNS_OP srl_294 ( .A(x), .SH({N6, N5, N4, N3, N2}), .Z({net32298, 
        net32299, net32300, net32301, net32302, net32303, net32304, net32305, 
        net32306, net32307, net32308, net32309, net32310, net32311, net32312, 
        net32313, net32314, net32315, net32316, net32317, net32318, net32319, 
        net32320, net32321, net32322, net32323, net32324, net32325, net32326, 
        net32327, net32328, N7}) );
  ASH_UNS_UNS_OP sll_296 ( .A({1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1}), .SH({N6, N5, N4, N3, N2}), .Z({N39, N38, N37, N36, N35, N34, N33, N32, N31, 
        N30, N29, N28, N27, N26, N25, N24, N23, N22, N21, N20, N19, N18, N17, 
        N16, N15, N14, N13, N12, N11, N10, N9, N8}) );
  GTECH_OR2 C49 ( .A(s[3]), .B(s[4]), .Z(N41) );
  GTECH_OR2 C50 ( .A(s[2]), .B(N41), .Z(N42) );
  GTECH_OR2 C51 ( .A(s[1]), .B(N42), .Z(N43) );
  GTECH_OR2 C52 ( .A(s[0]), .B(N43), .Z(N44) );
  GTECH_NOT I_0 ( .A(N44), .Z(N45) );
  SUB_UNS_OP sub_294 ( .A(s), .B(1'b1), .Z({N6, N5, N4, N3, N2}) );
  ADD_UNS_OP add_301 ( .A(q), .B(inc), .Z(y) );
  SELECT_OP C59 ( .DATA1(1'b0), .DATA2(N7), .CONTROL1(N0), .CONTROL2(N1), .Z(
        round_bit) );
  GTECH_BUF B_0 ( .A(N45), .Z(N0) );
  GTECH_BUF B_1 ( .A(N44), .Z(N1) );
  SELECT_OP C60 ( .DATA1(1'b0), .DATA2(N40), .CONTROL1(N0), .CONTROL2(N1), .Z(
        sticky) );
  GTECH_NOT I_1 ( .A(N39), .Z(below_mask[31]) );
  GTECH_NOT I_2 ( .A(N38), .Z(below_mask[30]) );
  GTECH_NOT I_3 ( .A(N37), .Z(below_mask[29]) );
  GTECH_NOT I_4 ( .A(N36), .Z(below_mask[28]) );
  GTECH_NOT I_5 ( .A(N35), .Z(below_mask[27]) );
  GTECH_NOT I_6 ( .A(N34), .Z(below_mask[26]) );
  GTECH_NOT I_7 ( .A(N33), .Z(below_mask[25]) );
  GTECH_NOT I_8 ( .A(N32), .Z(below_mask[24]) );
  GTECH_NOT I_9 ( .A(N31), .Z(below_mask[23]) );
  GTECH_NOT I_10 ( .A(N30), .Z(below_mask[22]) );
  GTECH_NOT I_11 ( .A(N29), .Z(below_mask[21]) );
  GTECH_NOT I_12 ( .A(N28), .Z(below_mask[20]) );
  GTECH_NOT I_13 ( .A(N27), .Z(below_mask[19]) );
  GTECH_NOT I_14 ( .A(N26), .Z(below_mask[18]) );
  GTECH_NOT I_15 ( .A(N25), .Z(below_mask[17]) );
  GTECH_NOT I_16 ( .A(N24), .Z(below_mask[16]) );
  GTECH_NOT I_17 ( .A(N23), .Z(below_mask[15]) );
  GTECH_NOT I_18 ( .A(N22), .Z(below_mask[14]) );
  GTECH_NOT I_19 ( .A(N21), .Z(below_mask[13]) );
  GTECH_NOT I_20 ( .A(N20), .Z(below_mask[12]) );
  GTECH_NOT I_21 ( .A(N19), .Z(below_mask[11]) );
  GTECH_NOT I_22 ( .A(N18), .Z(below_mask[10]) );
  GTECH_NOT I_23 ( .A(N17), .Z(below_mask[9]) );
  GTECH_NOT I_24 ( .A(N16), .Z(below_mask[8]) );
  GTECH_NOT I_25 ( .A(N15), .Z(below_mask[7]) );
  GTECH_NOT I_26 ( .A(N14), .Z(below_mask[6]) );
  GTECH_NOT I_27 ( .A(N13), .Z(below_mask[5]) );
  GTECH_NOT I_28 ( .A(N12), .Z(below_mask[4]) );
  GTECH_NOT I_29 ( .A(N11), .Z(below_mask[3]) );
  GTECH_NOT I_30 ( .A(N10), .Z(below_mask[2]) );
  GTECH_NOT I_31 ( .A(N9), .Z(below_mask[1]) );
  GTECH_NOT I_32 ( .A(N8), .Z(below_mask[0]) );
  GTECH_OR2 C97 ( .A(N106), .B(N107), .Z(N40) );
  GTECH_OR2 C98 ( .A(N104), .B(N105), .Z(N106) );
  GTECH_OR2 C99 ( .A(N102), .B(N103), .Z(N104) );
  GTECH_OR2 C100 ( .A(N100), .B(N101), .Z(N102) );
  GTECH_OR2 C101 ( .A(N98), .B(N99), .Z(N100) );
  GTECH_OR2 C102 ( .A(N96), .B(N97), .Z(N98) );
  GTECH_OR2 C103 ( .A(N94), .B(N95), .Z(N96) );
  GTECH_OR2 C104 ( .A(N92), .B(N93), .Z(N94) );
  GTECH_OR2 C105 ( .A(N90), .B(N91), .Z(N92) );
  GTECH_OR2 C106 ( .A(N88), .B(N89), .Z(N90) );
  GTECH_OR2 C107 ( .A(N86), .B(N87), .Z(N88) );
  GTECH_OR2 C108 ( .A(N84), .B(N85), .Z(N86) );
  GTECH_OR2 C109 ( .A(N82), .B(N83), .Z(N84) );
  GTECH_OR2 C110 ( .A(N80), .B(N81), .Z(N82) );
  GTECH_OR2 C111 ( .A(N78), .B(N79), .Z(N80) );
  GTECH_OR2 C112 ( .A(N76), .B(N77), .Z(N78) );
  GTECH_OR2 C113 ( .A(N74), .B(N75), .Z(N76) );
  GTECH_OR2 C114 ( .A(N72), .B(N73), .Z(N74) );
  GTECH_OR2 C115 ( .A(N70), .B(N71), .Z(N72) );
  GTECH_OR2 C116 ( .A(N68), .B(N69), .Z(N70) );
  GTECH_OR2 C117 ( .A(N66), .B(N67), .Z(N68) );
  GTECH_OR2 C118 ( .A(N64), .B(N65), .Z(N66) );
  GTECH_OR2 C119 ( .A(N62), .B(N63), .Z(N64) );
  GTECH_OR2 C120 ( .A(N60), .B(N61), .Z(N62) );
  GTECH_OR2 C121 ( .A(N58), .B(N59), .Z(N60) );
  GTECH_OR2 C122 ( .A(N56), .B(N57), .Z(N58) );
  GTECH_OR2 C123 ( .A(N54), .B(N55), .Z(N56) );
  GTECH_OR2 C124 ( .A(N52), .B(N53), .Z(N54) );
  GTECH_OR2 C125 ( .A(N50), .B(N51), .Z(N52) );
  GTECH_OR2 C126 ( .A(N48), .B(N49), .Z(N50) );
  GTECH_OR2 C127 ( .A(N46), .B(N47), .Z(N48) );
  GTECH_AND2 C128 ( .A(x[31]), .B(below_mask[31]), .Z(N46) );
  GTECH_AND2 C129 ( .A(x[30]), .B(below_mask[30]), .Z(N47) );
  GTECH_AND2 C130 ( .A(x[29]), .B(below_mask[29]), .Z(N49) );
  GTECH_AND2 C131 ( .A(x[28]), .B(below_mask[28]), .Z(N51) );
  GTECH_AND2 C132 ( .A(x[27]), .B(below_mask[27]), .Z(N53) );
  GTECH_AND2 C133 ( .A(x[26]), .B(below_mask[26]), .Z(N55) );
  GTECH_AND2 C134 ( .A(x[25]), .B(below_mask[25]), .Z(N57) );
  GTECH_AND2 C135 ( .A(x[24]), .B(below_mask[24]), .Z(N59) );
  GTECH_AND2 C136 ( .A(x[23]), .B(below_mask[23]), .Z(N61) );
  GTECH_AND2 C137 ( .A(x[22]), .B(below_mask[22]), .Z(N63) );
  GTECH_AND2 C138 ( .A(x[21]), .B(below_mask[21]), .Z(N65) );
  GTECH_AND2 C139 ( .A(x[20]), .B(below_mask[20]), .Z(N67) );
  GTECH_AND2 C140 ( .A(x[19]), .B(below_mask[19]), .Z(N69) );
  GTECH_AND2 C141 ( .A(x[18]), .B(below_mask[18]), .Z(N71) );
  GTECH_AND2 C142 ( .A(x[17]), .B(below_mask[17]), .Z(N73) );
  GTECH_AND2 C143 ( .A(x[16]), .B(below_mask[16]), .Z(N75) );
  GTECH_AND2 C144 ( .A(x[15]), .B(below_mask[15]), .Z(N77) );
  GTECH_AND2 C145 ( .A(x[14]), .B(below_mask[14]), .Z(N79) );
  GTECH_AND2 C146 ( .A(x[13]), .B(below_mask[13]), .Z(N81) );
  GTECH_AND2 C147 ( .A(x[12]), .B(below_mask[12]), .Z(N83) );
  GTECH_AND2 C148 ( .A(x[11]), .B(below_mask[11]), .Z(N85) );
  GTECH_AND2 C149 ( .A(x[10]), .B(below_mask[10]), .Z(N87) );
  GTECH_AND2 C150 ( .A(x[9]), .B(below_mask[9]), .Z(N89) );
  GTECH_AND2 C151 ( .A(x[8]), .B(below_mask[8]), .Z(N91) );
  GTECH_AND2 C152 ( .A(x[7]), .B(below_mask[7]), .Z(N93) );
  GTECH_AND2 C153 ( .A(x[6]), .B(below_mask[6]), .Z(N95) );
  GTECH_AND2 C154 ( .A(x[5]), .B(below_mask[5]), .Z(N97) );
  GTECH_AND2 C155 ( .A(x[4]), .B(below_mask[4]), .Z(N99) );
  GTECH_AND2 C156 ( .A(x[3]), .B(below_mask[3]), .Z(N101) );
  GTECH_AND2 C157 ( .A(x[2]), .B(below_mask[2]), .Z(N103) );
  GTECH_AND2 C158 ( .A(x[1]), .B(below_mask[1]), .Z(N105) );
  GTECH_AND2 C159 ( .A(x[0]), .B(below_mask[0]), .Z(N107) );
  GTECH_AND2 C160 ( .A(round_bit), .B(N108), .Z(inc) );
  GTECH_OR2 C161 ( .A(sticky), .B(q[0]), .Z(N108) );
endmodule


module pe_rnd_lane_W64 ( x, s, y );
  input [63:0] x;
  input [4:0] s;
  output [63:0] y;
  wire   N0, N1, N2, N3, N4, N5, N6, N7, round_bit, N8, N9, N10, N11, N12, N13,
         N14, N15, N16, N17, N18, N19, N20, N21, N22, N23, N24, N25, N26, N27,
         N28, N29, N30, N31, N32, N33, N34, N35, N36, N37, N38, N39, N40, N41,
         N42, N43, N44, N45, N46, N47, N48, N49, N50, N51, N52, N53, N54, N55,
         N56, N57, N58, N59, N60, N61, N62, N63, N64, N65, N66, N67, N68, N69,
         N70, N71, sticky, N72, inc, N73, N74, N75, N76, N77, N78, N79, N80,
         N81, N82, N83, N84, N85, N86, N87, N88, N89, N90, N91, N92, N93, N94,
         N95, N96, N97, N98, N99, N100, N101, N102, N103, N104, N105, N106,
         N107, N108, N109, N110, N111, N112, N113, N114, N115, N116, N117,
         N118, N119, N120, N121, N122, N123, N124, N125, N126, N127, N128,
         N129, N130, N131, N132, N133, N134, N135, N136, N137, N138, N139,
         N140, N141, N142, N143, N144, N145, N146, N147, N148, N149, N150,
         N151, N152, N153, N154, N155, N156, N157, N158, N159, N160, N161,
         N162, N163, N164, N165, N166, N167, N168, N169, N170, N171, N172,
         N173, N174, N175, N176, N177, N178, N179, N180, N181, N182, N183,
         N184, N185, N186, N187, N188, N189, N190, N191, N192, N193, N194,
         N195, N196, N197, N198, N199, N200, N201, N202, N203, N204, net32888,
         net32889, net32890, net32891, net32892, net32893, net32894, net32895,
         net32896, net32897, net32898, net32899, net32900, net32901, net32902,
         net32903, net32904, net32905, net32906, net32907, net32908, net32909,
         net32910, net32911, net32912, net32913, net32914, net32915, net32916,
         net32917, net32918;
  wire   [63:0] q;
  wire   [63:0] below_mask;

  ASHR_TC_UNS_OP sra_293 ( .A(x), .SH(s), .Z(q) );
  ASH_UNS_UNS_OP sll_296 ( .A({1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 
        1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1, 1'b1}), .SH({N6, N5, N4, N3, 
        N2}), .Z({N71, N70, N69, N68, N67, N66, N65, N64, N63, N62, N61, N60, 
        N59, N58, N57, N56, N55, N54, N53, N52, N51, N50, N49, N48, N47, N46, 
        N45, N44, N43, N42, N41, N40, N39, N38, N37, N36, N35, N34, N33, N32, 
        N31, N30, N29, N28, N27, N26, N25, N24, N23, N22, N21, N20, N19, N18, 
        N17, N16, N15, N14, N13, N12, N11, N10, N9, N8}) );
  ASHR_UNS_UNS_OP srl_294 ( .A(x[31:0]), .SH({N6, N5, N4, N3, N2}), .Z({
        net32888, net32889, net32890, net32891, net32892, net32893, net32894, 
        net32895, net32896, net32897, net32898, net32899, net32900, net32901, 
        net32902, net32903, net32904, net32905, net32906, net32907, net32908, 
        net32909, net32910, net32911, net32912, net32913, net32914, net32915, 
        net32916, net32917, net32918, N7}) );
  GTECH_OR2 C81 ( .A(s[3]), .B(s[4]), .Z(N73) );
  GTECH_OR2 C82 ( .A(s[2]), .B(N73), .Z(N74) );
  GTECH_OR2 C83 ( .A(s[1]), .B(N74), .Z(N75) );
  GTECH_OR2 C84 ( .A(s[0]), .B(N75), .Z(N76) );
  GTECH_NOT I_0 ( .A(N76), .Z(N77) );
  SUB_UNS_OP sub_294 ( .A(s), .B(1'b1), .Z({N6, N5, N4, N3, N2}) );
  ADD_UNS_OP add_301 ( .A(q), .B(inc), .Z(y) );
  SELECT_OP C91 ( .DATA1(1'b0), .DATA2(N7), .CONTROL1(N0), .CONTROL2(N1), .Z(
        round_bit) );
  GTECH_BUF B_0 ( .A(N77), .Z(N0) );
  GTECH_BUF B_1 ( .A(N76), .Z(N1) );
  SELECT_OP C92 ( .DATA1(1'b0), .DATA2(N72), .CONTROL1(N0), .CONTROL2(N1), .Z(
        sticky) );
  GTECH_NOT I_1 ( .A(N71), .Z(below_mask[63]) );
  GTECH_NOT I_2 ( .A(N70), .Z(below_mask[62]) );
  GTECH_NOT I_3 ( .A(N69), .Z(below_mask[61]) );
  GTECH_NOT I_4 ( .A(N68), .Z(below_mask[60]) );
  GTECH_NOT I_5 ( .A(N67), .Z(below_mask[59]) );
  GTECH_NOT I_6 ( .A(N66), .Z(below_mask[58]) );
  GTECH_NOT I_7 ( .A(N65), .Z(below_mask[57]) );
  GTECH_NOT I_8 ( .A(N64), .Z(below_mask[56]) );
  GTECH_NOT I_9 ( .A(N63), .Z(below_mask[55]) );
  GTECH_NOT I_10 ( .A(N62), .Z(below_mask[54]) );
  GTECH_NOT I_11 ( .A(N61), .Z(below_mask[53]) );
  GTECH_NOT I_12 ( .A(N60), .Z(below_mask[52]) );
  GTECH_NOT I_13 ( .A(N59), .Z(below_mask[51]) );
  GTECH_NOT I_14 ( .A(N58), .Z(below_mask[50]) );
  GTECH_NOT I_15 ( .A(N57), .Z(below_mask[49]) );
  GTECH_NOT I_16 ( .A(N56), .Z(below_mask[48]) );
  GTECH_NOT I_17 ( .A(N55), .Z(below_mask[47]) );
  GTECH_NOT I_18 ( .A(N54), .Z(below_mask[46]) );
  GTECH_NOT I_19 ( .A(N53), .Z(below_mask[45]) );
  GTECH_NOT I_20 ( .A(N52), .Z(below_mask[44]) );
  GTECH_NOT I_21 ( .A(N51), .Z(below_mask[43]) );
  GTECH_NOT I_22 ( .A(N50), .Z(below_mask[42]) );
  GTECH_NOT I_23 ( .A(N49), .Z(below_mask[41]) );
  GTECH_NOT I_24 ( .A(N48), .Z(below_mask[40]) );
  GTECH_NOT I_25 ( .A(N47), .Z(below_mask[39]) );
  GTECH_NOT I_26 ( .A(N46), .Z(below_mask[38]) );
  GTECH_NOT I_27 ( .A(N45), .Z(below_mask[37]) );
  GTECH_NOT I_28 ( .A(N44), .Z(below_mask[36]) );
  GTECH_NOT I_29 ( .A(N43), .Z(below_mask[35]) );
  GTECH_NOT I_30 ( .A(N42), .Z(below_mask[34]) );
  GTECH_NOT I_31 ( .A(N41), .Z(below_mask[33]) );
  GTECH_NOT I_32 ( .A(N40), .Z(below_mask[32]) );
  GTECH_NOT I_33 ( .A(N39), .Z(below_mask[31]) );
  GTECH_NOT I_34 ( .A(N38), .Z(below_mask[30]) );
  GTECH_NOT I_35 ( .A(N37), .Z(below_mask[29]) );
  GTECH_NOT I_36 ( .A(N36), .Z(below_mask[28]) );
  GTECH_NOT I_37 ( .A(N35), .Z(below_mask[27]) );
  GTECH_NOT I_38 ( .A(N34), .Z(below_mask[26]) );
  GTECH_NOT I_39 ( .A(N33), .Z(below_mask[25]) );
  GTECH_NOT I_40 ( .A(N32), .Z(below_mask[24]) );
  GTECH_NOT I_41 ( .A(N31), .Z(below_mask[23]) );
  GTECH_NOT I_42 ( .A(N30), .Z(below_mask[22]) );
  GTECH_NOT I_43 ( .A(N29), .Z(below_mask[21]) );
  GTECH_NOT I_44 ( .A(N28), .Z(below_mask[20]) );
  GTECH_NOT I_45 ( .A(N27), .Z(below_mask[19]) );
  GTECH_NOT I_46 ( .A(N26), .Z(below_mask[18]) );
  GTECH_NOT I_47 ( .A(N25), .Z(below_mask[17]) );
  GTECH_NOT I_48 ( .A(N24), .Z(below_mask[16]) );
  GTECH_NOT I_49 ( .A(N23), .Z(below_mask[15]) );
  GTECH_NOT I_50 ( .A(N22), .Z(below_mask[14]) );
  GTECH_NOT I_51 ( .A(N21), .Z(below_mask[13]) );
  GTECH_NOT I_52 ( .A(N20), .Z(below_mask[12]) );
  GTECH_NOT I_53 ( .A(N19), .Z(below_mask[11]) );
  GTECH_NOT I_54 ( .A(N18), .Z(below_mask[10]) );
  GTECH_NOT I_55 ( .A(N17), .Z(below_mask[9]) );
  GTECH_NOT I_56 ( .A(N16), .Z(below_mask[8]) );
  GTECH_NOT I_57 ( .A(N15), .Z(below_mask[7]) );
  GTECH_NOT I_58 ( .A(N14), .Z(below_mask[6]) );
  GTECH_NOT I_59 ( .A(N13), .Z(below_mask[5]) );
  GTECH_NOT I_60 ( .A(N12), .Z(below_mask[4]) );
  GTECH_NOT I_61 ( .A(N11), .Z(below_mask[3]) );
  GTECH_NOT I_62 ( .A(N10), .Z(below_mask[2]) );
  GTECH_NOT I_63 ( .A(N9), .Z(below_mask[1]) );
  GTECH_NOT I_64 ( .A(N8), .Z(below_mask[0]) );
  GTECH_OR2 C161 ( .A(N202), .B(N203), .Z(N72) );
  GTECH_OR2 C162 ( .A(N200), .B(N201), .Z(N202) );
  GTECH_OR2 C163 ( .A(N198), .B(N199), .Z(N200) );
  GTECH_OR2 C164 ( .A(N196), .B(N197), .Z(N198) );
  GTECH_OR2 C165 ( .A(N194), .B(N195), .Z(N196) );
  GTECH_OR2 C166 ( .A(N192), .B(N193), .Z(N194) );
  GTECH_OR2 C167 ( .A(N190), .B(N191), .Z(N192) );
  GTECH_OR2 C168 ( .A(N188), .B(N189), .Z(N190) );
  GTECH_OR2 C169 ( .A(N186), .B(N187), .Z(N188) );
  GTECH_OR2 C170 ( .A(N184), .B(N185), .Z(N186) );
  GTECH_OR2 C171 ( .A(N182), .B(N183), .Z(N184) );
  GTECH_OR2 C172 ( .A(N180), .B(N181), .Z(N182) );
  GTECH_OR2 C173 ( .A(N178), .B(N179), .Z(N180) );
  GTECH_OR2 C174 ( .A(N176), .B(N177), .Z(N178) );
  GTECH_OR2 C175 ( .A(N174), .B(N175), .Z(N176) );
  GTECH_OR2 C176 ( .A(N172), .B(N173), .Z(N174) );
  GTECH_OR2 C177 ( .A(N170), .B(N171), .Z(N172) );
  GTECH_OR2 C178 ( .A(N168), .B(N169), .Z(N170) );
  GTECH_OR2 C179 ( .A(N166), .B(N167), .Z(N168) );
  GTECH_OR2 C180 ( .A(N164), .B(N165), .Z(N166) );
  GTECH_OR2 C181 ( .A(N162), .B(N163), .Z(N164) );
  GTECH_OR2 C182 ( .A(N160), .B(N161), .Z(N162) );
  GTECH_OR2 C183 ( .A(N158), .B(N159), .Z(N160) );
  GTECH_OR2 C184 ( .A(N156), .B(N157), .Z(N158) );
  GTECH_OR2 C185 ( .A(N154), .B(N155), .Z(N156) );
  GTECH_OR2 C186 ( .A(N152), .B(N153), .Z(N154) );
  GTECH_OR2 C187 ( .A(N150), .B(N151), .Z(N152) );
  GTECH_OR2 C188 ( .A(N148), .B(N149), .Z(N150) );
  GTECH_OR2 C189 ( .A(N146), .B(N147), .Z(N148) );
  GTECH_OR2 C190 ( .A(N144), .B(N145), .Z(N146) );
  GTECH_OR2 C191 ( .A(N142), .B(N143), .Z(N144) );
  GTECH_OR2 C192 ( .A(N140), .B(N141), .Z(N142) );
  GTECH_OR2 C193 ( .A(N138), .B(N139), .Z(N140) );
  GTECH_OR2 C194 ( .A(N136), .B(N137), .Z(N138) );
  GTECH_OR2 C195 ( .A(N134), .B(N135), .Z(N136) );
  GTECH_OR2 C196 ( .A(N132), .B(N133), .Z(N134) );
  GTECH_OR2 C197 ( .A(N130), .B(N131), .Z(N132) );
  GTECH_OR2 C198 ( .A(N128), .B(N129), .Z(N130) );
  GTECH_OR2 C199 ( .A(N126), .B(N127), .Z(N128) );
  GTECH_OR2 C200 ( .A(N124), .B(N125), .Z(N126) );
  GTECH_OR2 C201 ( .A(N122), .B(N123), .Z(N124) );
  GTECH_OR2 C202 ( .A(N120), .B(N121), .Z(N122) );
  GTECH_OR2 C203 ( .A(N118), .B(N119), .Z(N120) );
  GTECH_OR2 C204 ( .A(N116), .B(N117), .Z(N118) );
  GTECH_OR2 C205 ( .A(N114), .B(N115), .Z(N116) );
  GTECH_OR2 C206 ( .A(N112), .B(N113), .Z(N114) );
  GTECH_OR2 C207 ( .A(N110), .B(N111), .Z(N112) );
  GTECH_OR2 C208 ( .A(N108), .B(N109), .Z(N110) );
  GTECH_OR2 C209 ( .A(N106), .B(N107), .Z(N108) );
  GTECH_OR2 C210 ( .A(N104), .B(N105), .Z(N106) );
  GTECH_OR2 C211 ( .A(N102), .B(N103), .Z(N104) );
  GTECH_OR2 C212 ( .A(N100), .B(N101), .Z(N102) );
  GTECH_OR2 C213 ( .A(N98), .B(N99), .Z(N100) );
  GTECH_OR2 C214 ( .A(N96), .B(N97), .Z(N98) );
  GTECH_OR2 C215 ( .A(N94), .B(N95), .Z(N96) );
  GTECH_OR2 C216 ( .A(N92), .B(N93), .Z(N94) );
  GTECH_OR2 C217 ( .A(N90), .B(N91), .Z(N92) );
  GTECH_OR2 C218 ( .A(N88), .B(N89), .Z(N90) );
  GTECH_OR2 C219 ( .A(N86), .B(N87), .Z(N88) );
  GTECH_OR2 C220 ( .A(N84), .B(N85), .Z(N86) );
  GTECH_OR2 C221 ( .A(N82), .B(N83), .Z(N84) );
  GTECH_OR2 C222 ( .A(N80), .B(N81), .Z(N82) );
  GTECH_OR2 C223 ( .A(N78), .B(N79), .Z(N80) );
  GTECH_AND2 C224 ( .A(x[63]), .B(below_mask[63]), .Z(N78) );
  GTECH_AND2 C225 ( .A(x[62]), .B(below_mask[62]), .Z(N79) );
  GTECH_AND2 C226 ( .A(x[61]), .B(below_mask[61]), .Z(N81) );
  GTECH_AND2 C227 ( .A(x[60]), .B(below_mask[60]), .Z(N83) );
  GTECH_AND2 C228 ( .A(x[59]), .B(below_mask[59]), .Z(N85) );
  GTECH_AND2 C229 ( .A(x[58]), .B(below_mask[58]), .Z(N87) );
  GTECH_AND2 C230 ( .A(x[57]), .B(below_mask[57]), .Z(N89) );
  GTECH_AND2 C231 ( .A(x[56]), .B(below_mask[56]), .Z(N91) );
  GTECH_AND2 C232 ( .A(x[55]), .B(below_mask[55]), .Z(N93) );
  GTECH_AND2 C233 ( .A(x[54]), .B(below_mask[54]), .Z(N95) );
  GTECH_AND2 C234 ( .A(x[53]), .B(below_mask[53]), .Z(N97) );
  GTECH_AND2 C235 ( .A(x[52]), .B(below_mask[52]), .Z(N99) );
  GTECH_AND2 C236 ( .A(x[51]), .B(below_mask[51]), .Z(N101) );
  GTECH_AND2 C237 ( .A(x[50]), .B(below_mask[50]), .Z(N103) );
  GTECH_AND2 C238 ( .A(x[49]), .B(below_mask[49]), .Z(N105) );
  GTECH_AND2 C239 ( .A(x[48]), .B(below_mask[48]), .Z(N107) );
  GTECH_AND2 C240 ( .A(x[47]), .B(below_mask[47]), .Z(N109) );
  GTECH_AND2 C241 ( .A(x[46]), .B(below_mask[46]), .Z(N111) );
  GTECH_AND2 C242 ( .A(x[45]), .B(below_mask[45]), .Z(N113) );
  GTECH_AND2 C243 ( .A(x[44]), .B(below_mask[44]), .Z(N115) );
  GTECH_AND2 C244 ( .A(x[43]), .B(below_mask[43]), .Z(N117) );
  GTECH_AND2 C245 ( .A(x[42]), .B(below_mask[42]), .Z(N119) );
  GTECH_AND2 C246 ( .A(x[41]), .B(below_mask[41]), .Z(N121) );
  GTECH_AND2 C247 ( .A(x[40]), .B(below_mask[40]), .Z(N123) );
  GTECH_AND2 C248 ( .A(x[39]), .B(below_mask[39]), .Z(N125) );
  GTECH_AND2 C249 ( .A(x[38]), .B(below_mask[38]), .Z(N127) );
  GTECH_AND2 C250 ( .A(x[37]), .B(below_mask[37]), .Z(N129) );
  GTECH_AND2 C251 ( .A(x[36]), .B(below_mask[36]), .Z(N131) );
  GTECH_AND2 C252 ( .A(x[35]), .B(below_mask[35]), .Z(N133) );
  GTECH_AND2 C253 ( .A(x[34]), .B(below_mask[34]), .Z(N135) );
  GTECH_AND2 C254 ( .A(x[33]), .B(below_mask[33]), .Z(N137) );
  GTECH_AND2 C255 ( .A(x[32]), .B(below_mask[32]), .Z(N139) );
  GTECH_AND2 C256 ( .A(x[31]), .B(below_mask[31]), .Z(N141) );
  GTECH_AND2 C257 ( .A(x[30]), .B(below_mask[30]), .Z(N143) );
  GTECH_AND2 C258 ( .A(x[29]), .B(below_mask[29]), .Z(N145) );
  GTECH_AND2 C259 ( .A(x[28]), .B(below_mask[28]), .Z(N147) );
  GTECH_AND2 C260 ( .A(x[27]), .B(below_mask[27]), .Z(N149) );
  GTECH_AND2 C261 ( .A(x[26]), .B(below_mask[26]), .Z(N151) );
  GTECH_AND2 C262 ( .A(x[25]), .B(below_mask[25]), .Z(N153) );
  GTECH_AND2 C263 ( .A(x[24]), .B(below_mask[24]), .Z(N155) );
  GTECH_AND2 C264 ( .A(x[23]), .B(below_mask[23]), .Z(N157) );
  GTECH_AND2 C265 ( .A(x[22]), .B(below_mask[22]), .Z(N159) );
  GTECH_AND2 C266 ( .A(x[21]), .B(below_mask[21]), .Z(N161) );
  GTECH_AND2 C267 ( .A(x[20]), .B(below_mask[20]), .Z(N163) );
  GTECH_AND2 C268 ( .A(x[19]), .B(below_mask[19]), .Z(N165) );
  GTECH_AND2 C269 ( .A(x[18]), .B(below_mask[18]), .Z(N167) );
  GTECH_AND2 C270 ( .A(x[17]), .B(below_mask[17]), .Z(N169) );
  GTECH_AND2 C271 ( .A(x[16]), .B(below_mask[16]), .Z(N171) );
  GTECH_AND2 C272 ( .A(x[15]), .B(below_mask[15]), .Z(N173) );
  GTECH_AND2 C273 ( .A(x[14]), .B(below_mask[14]), .Z(N175) );
  GTECH_AND2 C274 ( .A(x[13]), .B(below_mask[13]), .Z(N177) );
  GTECH_AND2 C275 ( .A(x[12]), .B(below_mask[12]), .Z(N179) );
  GTECH_AND2 C276 ( .A(x[11]), .B(below_mask[11]), .Z(N181) );
  GTECH_AND2 C277 ( .A(x[10]), .B(below_mask[10]), .Z(N183) );
  GTECH_AND2 C278 ( .A(x[9]), .B(below_mask[9]), .Z(N185) );
  GTECH_AND2 C279 ( .A(x[8]), .B(below_mask[8]), .Z(N187) );
  GTECH_AND2 C280 ( .A(x[7]), .B(below_mask[7]), .Z(N189) );
  GTECH_AND2 C281 ( .A(x[6]), .B(below_mask[6]), .Z(N191) );
  GTECH_AND2 C282 ( .A(x[5]), .B(below_mask[5]), .Z(N193) );
  GTECH_AND2 C283 ( .A(x[4]), .B(below_mask[4]), .Z(N195) );
  GTECH_AND2 C284 ( .A(x[3]), .B(below_mask[3]), .Z(N197) );
  GTECH_AND2 C285 ( .A(x[2]), .B(below_mask[2]), .Z(N199) );
  GTECH_AND2 C286 ( .A(x[1]), .B(below_mask[1]), .Z(N201) );
  GTECH_AND2 C287 ( .A(x[0]), .B(below_mask[0]), .Z(N203) );
  GTECH_AND2 C288 ( .A(round_bit), .B(N204), .Z(inc) );
  GTECH_OR2 C289 ( .A(sticky), .B(q[0]), .Z(N204) );
endmodule


module processing_element ( clk, rst_n, .pe_inst({\pe_inst[opcode][1] , 
        \pe_inst[opcode][0] , \pe_inst[mode][1] , \pe_inst[mode][0] , 
        \pe_inst[value][4] , \pe_inst[value][3] , \pe_inst[value][2] , 
        \pe_inst[value][1] , \pe_inst[value][0] }), pe_inst_valid, 
        vector_input, matrix_input, vector_output );
  input [31:0] vector_input;
  input [31:0] matrix_input;
  output [31:0] vector_output;
  input clk, rst_n, \pe_inst[opcode][1] , \pe_inst[opcode][0] ,
         \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] ,
         \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] ,
         \pe_inst[value][0] , pe_inst_valid;
  wire   N0, N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14, N15,
         mb1_16, N16, m2_33, prod_base_31, prod_base_30, prod_base_29,
         prod_base_28, prod_base_27, prod_base_26, prod_base_25, prod_base_24,
         prod_base_23, prod_base_22, prod_base_21, prod_base_20, prod_base_19,
         prod_base_18, prod_base_17, prod_base_16, N17, N18, N19, N20, N21,
         N22, N23, N24, N25, N26, N27, N28, N29, N30, N31, N32, N33, N34, N35,
         N36, N37, N38, N39, N40, N41, N42, N43, N44, N45, N46, N47, N48, N49,
         N50, N51, N52, N53, N54, N55, N56, N57, N58, N59, N60, N61, N62, N63,
         N64, N65, mac_a_15, mac_a_14, mac_a_13, mac_a_12, mac_a_11, mac_a_10,
         mac_a_9, mac_a_8, mac_a_7, mac_a_6, mac_a_5, mac_a_4, mac_a_3,
         mac_a_2, mac_a_1, mac_a_0, mac_s_49, mac_s_48, mac_s_47, mac_s_46,
         mac_s_45, mac_s_44, mac_s_43, mac_s_42, mac_s_41, mac_s_40, mac_s_39,
         mac_s_38, mac_s_37, mac_s_36, mac_s_35, mac_s_34, mac_s_32, mac_s_31,
         mac_s_30, mac_s_29, mac_s_28, mac_s_27, mac_s_26, mac_s_25, mac_s_24,
         mac_s_23, mac_s_22, mac_s_21, mac_s_20, mac_s_19, mac_s_18, mac_s_17,
         mac_s_15, mac_s_14, mac_s_13, mac_s_12, mac_s_11, mac_s_10, mac_s_9,
         mac_s_8, mac_s_7, mac_s_6, mac_s_5, mac_s_4, mac_s_3, mac_s_2,
         mac_s_1, mac_s_0, N66, N67, N68, N69, N70, N71, N72, N73, N74, N75,
         N76, N77, N78, N79, N80, N81, N82, N83, N84, N85, N86, N87, N88, N89,
         N90, N91, N92, N93, N94, N95, N96, N97, N98, N99, N100, N101, N102,
         N103, N104, N105, N106, N107, N108, N109, N110, N111, N112, N113,
         N114, N115, N116, N117, N118, N119, N120, N121, N122, N123, N124,
         N125, N126, N127, N128, N129, N130, N131, N132, N133, N134, N135,
         N136, N137, N138, N139, N140, N141, N142, N143, N144, N145, N146,
         N147, N148, N149, N150, N151, N152, N153, N154, N155, N156, N157,
         N158, N159, N160, N161, N162, N163, N164, N165, N166, N167, N168,
         N169, N170, N171, N172, N173, N174, N175, N176, N177, N178, N179,
         N180, N181, N182, N183, N184, N185, N186, N187, N188, N189, N190,
         N191, N192, N193, N194, N195, N196, N197, N198, N199, N200, N201,
         N202, N203, N204, N205, N206, N207, N208, N209, N210, N211, N212,
         N213, N214, N215, N216, N217, N218, N219, N220, N221, N222, N223,
         N224, N225, N226, N227, N228, N229, N230, N231, N232, N233, N234,
         N235, N236, N237, N238, N239, N240, N241, N242, N243, N244, N245,
         N246, N247, N248, N249, N250, N251, N252, N253, N254, N255, N256,
         N257, N258, N259, N260, N261, N262, N263, N264, N265, N266, N267,
         N268, N269, N270, N271, N272, N273, N274, N275, N276, N277, N278,
         N279, N280, N281, N282, N283, N284, N285, N286, N287, N288, N289,
         N290, N291, N292, N293, N294, N295, N296, N297, N298, N299, N300,
         N301, N302, N303, N304, N305, N306, N307, N308, N309, N310, N311,
         N312, N313, N314, N315, N316, N317, N318, N319, N320, N321, N322,
         N323, N324, N325, N326, N327, N328, N329, N330, N331, N332, N333,
         N334, N335, N336, N337, N338, N339, N340, N341, N342, N343, N344,
         N345, N346, N347, N348, N349, N350, N351, N352, N353, N354, N355,
         N356, N357, N358, N359, N360, N361, N362, N363, N364, N365, N366,
         N367, N368, N369, N370, N371, N372, N373, N374, N375, N376, N377,
         N378, N379, N380, N381, N382, N383, N384, N385, N386, N387, N388,
         N389, N390, N391, N392, N393, N394, N395, N396, N397, N398, N399,
         N400, N401, N402, N403, N404, N405, N406, N407, N408, N409, N410,
         N411, N412, N413, N414, N415, N416, N417, N418, N419, N420, N421,
         N422, N423, N424, N425, N426, N427, N428, N429, N430, N431, N432,
         N433, N434, N435, N436, N437, N438, N439, N440, net5479, net5480,
         net5481;
  wire   [16:8] ma0;
  wire   [16:8] mb0;
  wire   [16:0] ma1;
  wire   [14:0] mb1;
  wire   [16:0] ma2;
  wire   [14:0] mb2;
  wire   [16:8] ma3;
  wire   [16:8] mb3;
  wire   [31:0] m0;
  wire   [33:0] m1;
  wire   [31:0] m2;
  wire   [31:0] m3;
  wire   [63:48] prod_base;
  wire   [63:16] prod_cross;
  wire   [63:0] prod;
  wire   [66:17] mac_a;
  wire   [66:51] mac_s;
  wire   [54:8] pass_result;
  wire   [31:0] out8;
  wire   [31:0] out16;
  wire   [31:0] out32;
  wire   [31:0] out_result;
  wire   [63:0] rnd8;
  wire   [63:0] rnd16;
  wire   [63:0] rnd32;
  wire   [63:0] rnd_result;

  pe_out_lane_W16_OW8 \g_out8[0].u_lane  ( .x({mac_a_15, mac_a_14, mac_a_13, 
        mac_a_12, mac_a_11, mac_a_10, mac_a_9, mac_a_8, mac_a_7, mac_a_6, 
        mac_a_5, mac_a_4, mac_a_3, mac_a_2, mac_a_1, mac_a_0}), .y(out8[7:0])
         );
  pe_out_lane_W16_OW8 \g_out8[1].u_lane  ( .x(mac_a[32:17]), .y(out8[15:8]) );
  pe_out_lane_W16_OW8 \g_out8[2].u_lane  ( .x(mac_a[49:34]), .y(out8[23:16])
         );
  pe_out_lane_W16_OW8 \g_out8[3].u_lane  ( .x(mac_a[66:51]), .y(out8[31:24])
         );
  pe_out_lane_W32_OW16 \g_out16[0].u_lane  ( .x({mac_a[32:17], mac_a_15, 
        mac_a_14, mac_a_13, mac_a_12, mac_a_11, mac_a_10, mac_a_9, mac_a_8, 
        mac_a_7, mac_a_6, mac_a_5, mac_a_4, mac_a_3, mac_a_2, mac_a_1, mac_a_0}), .y(out16[15:0]) );
  pe_out_lane_W32_OW16 \g_out16[1].u_lane  ( .x({mac_a[66:51], mac_a[49:34]}), 
        .y(out16[31:16]) );
  pe_out_lane_W64_OW32 u_out32 ( .x({mac_a[66:51], mac_a[49:34], mac_a[32:17], 
        mac_a_15, mac_a_14, mac_a_13, mac_a_12, mac_a_11, mac_a_10, mac_a_9, 
        mac_a_8, mac_a_7, mac_a_6, mac_a_5, mac_a_4, mac_a_3, mac_a_2, mac_a_1, 
        mac_a_0}), .y(out32) );
  pe_rnd_lane_W16 \g_rnd8[0].u_lane  ( .x({mac_a_15, mac_a_14, mac_a_13, 
        mac_a_12, mac_a_11, mac_a_10, mac_a_9, mac_a_8, mac_a_7, mac_a_6, 
        mac_a_5, mac_a_4, mac_a_3, mac_a_2, mac_a_1, mac_a_0}), .s({
        \pe_inst[value][4] , \pe_inst[value][3] , \pe_inst[value][2] , 
        \pe_inst[value][1] , \pe_inst[value][0] }), .y(rnd8[15:0]) );
  pe_rnd_lane_W16 \g_rnd8[1].u_lane  ( .x(mac_a[32:17]), .s({
        \pe_inst[value][4] , \pe_inst[value][3] , \pe_inst[value][2] , 
        \pe_inst[value][1] , \pe_inst[value][0] }), .y(rnd8[31:16]) );
  pe_rnd_lane_W16 \g_rnd8[2].u_lane  ( .x(mac_a[49:34]), .s({
        \pe_inst[value][4] , \pe_inst[value][3] , \pe_inst[value][2] , 
        \pe_inst[value][1] , \pe_inst[value][0] }), .y(rnd8[47:32]) );
  pe_rnd_lane_W16 \g_rnd8[3].u_lane  ( .x(mac_a[66:51]), .s({
        \pe_inst[value][4] , \pe_inst[value][3] , \pe_inst[value][2] , 
        \pe_inst[value][1] , \pe_inst[value][0] }), .y(rnd8[63:48]) );
  pe_rnd_lane_W32 \g_rnd16[0].u_lane  ( .x({mac_a[32:17], mac_a_15, mac_a_14, 
        mac_a_13, mac_a_12, mac_a_11, mac_a_10, mac_a_9, mac_a_8, mac_a_7, 
        mac_a_6, mac_a_5, mac_a_4, mac_a_3, mac_a_2, mac_a_1, mac_a_0}), .s({
        \pe_inst[value][4] , \pe_inst[value][3] , \pe_inst[value][2] , 
        \pe_inst[value][1] , \pe_inst[value][0] }), .y(rnd16[31:0]) );
  pe_rnd_lane_W32 \g_rnd16[1].u_lane  ( .x({mac_a[66:51], mac_a[49:34]}), .s({
        \pe_inst[value][4] , \pe_inst[value][3] , \pe_inst[value][2] , 
        \pe_inst[value][1] , \pe_inst[value][0] }), .y(rnd16[63:32]) );
  pe_rnd_lane_W64 u_rnd32 ( .x({mac_a[66:51], mac_a[49:34], mac_a[32:17], 
        mac_a_15, mac_a_14, mac_a_13, mac_a_12, mac_a_11, mac_a_10, mac_a_9, 
        mac_a_8, mac_a_7, mac_a_6, mac_a_5, mac_a_4, mac_a_3, mac_a_2, mac_a_1, 
        mac_a_0}), .s({\pe_inst[value][4] , \pe_inst[value][3] , 
        \pe_inst[value][2] , \pe_inst[value][1] , \pe_inst[value][0] }), .y(
        rnd32) );
  GTECH_AND2 C539 ( .A(N196), .B(N197), .Z(N199) );
  GTECH_AND2 C540 ( .A(N209), .B(N216), .Z(N200) );
  GTECH_AND2 C541 ( .A(N199), .B(N200), .Z(N201) );
  GTECH_AND2 C542 ( .A(N201), .B(N198), .Z(N202) );
  GTECH_OR2 C548 ( .A(N206), .B(N198), .Z(N203) );
  GTECH_OR2 C552 ( .A(\pe_inst[value][2] ), .B(N216), .Z(N205) );
  GTECH_OR2 C553 ( .A(N210), .B(N205), .Z(N206) );
  GTECH_OR2 C554 ( .A(N206), .B(\pe_inst[value][0] ), .Z(N207) );
  GTECH_OR2 C557 ( .A(\pe_inst[value][4] ), .B(\pe_inst[value][3] ), .Z(N210)
         );
  GTECH_OR2 C558 ( .A(N209), .B(\pe_inst[value][1] ), .Z(N211) );
  GTECH_OR2 C559 ( .A(N210), .B(N211), .Z(N212) );
  GTECH_OR2 C560 ( .A(N212), .B(\pe_inst[value][0] ), .Z(N213) );
  GTECH_AND2 C562 ( .A(\pe_inst[value][2] ), .B(\pe_inst[value][1] ), .Z(N215)
         );
  GTECH_AND2 C564 ( .A(N216), .B(\pe_inst[value][0] ), .Z(N217) );
  \**SEQGEN**  \out_q_reg[31]  ( .clear(N428), .preset(1'b0), .next_state(N314), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[31]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N392) );
  \**SEQGEN**  \out_q_reg[30]  ( .clear(N428), .preset(1'b0), .next_state(N313), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[30]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N400) );
  \**SEQGEN**  \out_q_reg[29]  ( .clear(N428), .preset(1'b0), .next_state(N312), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[29]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N400) );
  \**SEQGEN**  \out_q_reg[28]  ( .clear(N428), .preset(1'b0), .next_state(N311), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[28]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N400) );
  \**SEQGEN**  \out_q_reg[27]  ( .clear(N428), .preset(1'b0), .next_state(N310), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[27]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N400) );
  \**SEQGEN**  \out_q_reg[26]  ( .clear(N428), .preset(1'b0), .next_state(N309), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[26]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N400) );
  \**SEQGEN**  \out_q_reg[25]  ( .clear(N428), .preset(1'b0), .next_state(N308), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[25]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N400) );
  \**SEQGEN**  \out_q_reg[24]  ( .clear(N428), .preset(1'b0), .next_state(N307), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[24]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N400) );
  \**SEQGEN**  \out_q_reg[23]  ( .clear(N428), .preset(1'b0), .next_state(N306), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[23]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N405) );
  \**SEQGEN**  \out_q_reg[22]  ( .clear(N428), .preset(1'b0), .next_state(N305), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[22]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[21]  ( .clear(N428), .preset(1'b0), .next_state(N304), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[21]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[20]  ( .clear(N428), .preset(1'b0), .next_state(N303), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[20]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[19]  ( .clear(N428), .preset(1'b0), .next_state(N302), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[19]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[18]  ( .clear(N428), .preset(1'b0), .next_state(N301), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[18]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[17]  ( .clear(N428), .preset(1'b0), .next_state(N300), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[17]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[16]  ( .clear(N428), .preset(1'b0), .next_state(N299), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[16]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[15]  ( .clear(N428), .preset(1'b0), .next_state(N298), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[15]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[14]  ( .clear(N428), .preset(1'b0), .next_state(N297), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[14]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[13]  ( .clear(N428), .preset(1'b0), .next_state(N296), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[13]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[12]  ( .clear(N428), .preset(1'b0), .next_state(N295), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[12]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[11]  ( .clear(N428), .preset(1'b0), .next_state(N294), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[11]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[10]  ( .clear(N428), .preset(1'b0), .next_state(N293), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[10]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[9]  ( .clear(N428), .preset(1'b0), .next_state(N292), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[9]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[8]  ( .clear(N428), .preset(1'b0), .next_state(N291), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[8]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[7]  ( .clear(N428), .preset(1'b0), .next_state(N290), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[7]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[6]  ( .clear(N428), .preset(1'b0), .next_state(N289), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[6]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[5]  ( .clear(N428), .preset(1'b0), .next_state(N288), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[5]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[4]  ( .clear(N428), .preset(1'b0), .next_state(N287), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[4]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[3]  ( .clear(N428), .preset(1'b0), .next_state(N286), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[3]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[2]  ( .clear(N428), .preset(1'b0), .next_state(N285), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[2]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[1]  ( .clear(N428), .preset(1'b0), .next_state(N284), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[1]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \out_q_reg[0]  ( .clear(N428), .preset(1'b0), .next_state(N283), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(vector_output[0]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N412) );
  \**SEQGEN**  \acc_q_reg[63]  ( .clear(N428), .preset(1'b0), .next_state(N378), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[66]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[62]  ( .clear(N428), .preset(1'b0), .next_state(N377), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[65]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[61]  ( .clear(N428), .preset(1'b0), .next_state(N376), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[64]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[60]  ( .clear(N428), .preset(1'b0), .next_state(N375), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[63]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[59]  ( .clear(N428), .preset(1'b0), .next_state(N374), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[62]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[58]  ( .clear(N428), .preset(1'b0), .next_state(N373), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[61]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[57]  ( .clear(N428), .preset(1'b0), .next_state(N372), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[60]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[56]  ( .clear(N428), .preset(1'b0), .next_state(N371), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[59]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[55]  ( .clear(N428), .preset(1'b0), .next_state(N370), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[58]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[54]  ( .clear(N428), .preset(1'b0), .next_state(N369), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[57]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[53]  ( .clear(N428), .preset(1'b0), .next_state(N368), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[56]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[52]  ( .clear(N428), .preset(1'b0), .next_state(N367), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[55]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[51]  ( .clear(N428), .preset(1'b0), .next_state(N366), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[54]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[50]  ( .clear(N428), .preset(1'b0), .next_state(N365), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[53]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N417) );
  \**SEQGEN**  \acc_q_reg[49]  ( .clear(N428), .preset(1'b0), .next_state(N364), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[52]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N422) );
  \**SEQGEN**  \acc_q_reg[48]  ( .clear(N428), .preset(1'b0), .next_state(N363), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[51]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[47]  ( .clear(N428), .preset(1'b0), .next_state(N362), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[49]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[46]  ( .clear(N428), .preset(1'b0), .next_state(N361), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[48]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[45]  ( .clear(N428), .preset(1'b0), .next_state(N360), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[47]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[44]  ( .clear(N428), .preset(1'b0), .next_state(N359), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[46]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[43]  ( .clear(N428), .preset(1'b0), .next_state(N358), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[45]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[42]  ( .clear(N428), .preset(1'b0), .next_state(N357), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[44]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[41]  ( .clear(N428), .preset(1'b0), .next_state(N356), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[43]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[40]  ( .clear(N428), .preset(1'b0), .next_state(N355), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[42]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[39]  ( .clear(N428), .preset(1'b0), .next_state(N354), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[41]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[38]  ( .clear(N428), .preset(1'b0), .next_state(N353), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[40]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[37]  ( .clear(N428), .preset(1'b0), .next_state(N352), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[39]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[36]  ( .clear(N428), .preset(1'b0), .next_state(N351), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[38]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[35]  ( .clear(N428), .preset(1'b0), .next_state(N350), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[37]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[34]  ( .clear(N428), .preset(1'b0), .next_state(N349), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[36]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[33]  ( .clear(N428), .preset(1'b0), .next_state(N348), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[35]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[32]  ( .clear(N428), .preset(1'b0), .next_state(N347), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[34]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[31]  ( .clear(N428), .preset(1'b0), .next_state(N346), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[32]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[30]  ( .clear(N428), .preset(1'b0), .next_state(N345), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[31]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[29]  ( .clear(N428), .preset(1'b0), .next_state(N344), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[30]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[28]  ( .clear(N428), .preset(1'b0), .next_state(N343), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[29]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[27]  ( .clear(N428), .preset(1'b0), .next_state(N342), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[28]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[26]  ( .clear(N428), .preset(1'b0), .next_state(N341), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[27]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[25]  ( .clear(N428), .preset(1'b0), .next_state(N340), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[26]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[24]  ( .clear(N428), .preset(1'b0), .next_state(N339), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[25]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[23]  ( .clear(N428), .preset(1'b0), .next_state(N338), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[24]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[22]  ( .clear(N428), .preset(1'b0), .next_state(N337), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[23]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[21]  ( .clear(N428), .preset(1'b0), .next_state(N336), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[22]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[20]  ( .clear(N428), .preset(1'b0), .next_state(N335), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[21]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[19]  ( .clear(N428), .preset(1'b0), .next_state(N334), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[20]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[18]  ( .clear(N428), .preset(1'b0), .next_state(N333), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[19]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[17]  ( .clear(N428), .preset(1'b0), .next_state(N332), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[18]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[16]  ( .clear(N428), .preset(1'b0), .next_state(N331), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a[17]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[15]  ( .clear(N428), .preset(1'b0), .next_state(N330), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_15), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N427)
         );
  \**SEQGEN**  \acc_q_reg[14]  ( .clear(N428), .preset(1'b0), .next_state(N329), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_14), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N427)
         );
  \**SEQGEN**  \acc_q_reg[13]  ( .clear(N428), .preset(1'b0), .next_state(N328), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_13), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N427)
         );
  \**SEQGEN**  \acc_q_reg[12]  ( .clear(N428), .preset(1'b0), .next_state(N327), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_12), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N427)
         );
  \**SEQGEN**  \acc_q_reg[11]  ( .clear(N428), .preset(1'b0), .next_state(N326), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_11), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N427)
         );
  \**SEQGEN**  \acc_q_reg[10]  ( .clear(N428), .preset(1'b0), .next_state(N325), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_10), .synch_clear(
        1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(N427)
         );
  \**SEQGEN**  \acc_q_reg[9]  ( .clear(N428), .preset(1'b0), .next_state(N324), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_9), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[8]  ( .clear(N428), .preset(1'b0), .next_state(N323), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_8), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[7]  ( .clear(N428), .preset(1'b0), .next_state(N322), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_7), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[6]  ( .clear(N428), .preset(1'b0), .next_state(N321), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_6), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[5]  ( .clear(N428), .preset(1'b0), .next_state(N320), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_5), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[4]  ( .clear(N428), .preset(1'b0), .next_state(N319), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_4), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[3]  ( .clear(N428), .preset(1'b0), .next_state(N318), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_3), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[2]  ( .clear(N428), .preset(1'b0), .next_state(N317), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_2), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[1]  ( .clear(N428), .preset(1'b0), .next_state(N316), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_1), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  \**SEQGEN**  \acc_q_reg[0]  ( .clear(N428), .preset(1'b0), .next_state(N315), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(mac_a_0), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N427) );
  GTECH_NOT I_0 ( .A(rst_n), .Z(N428) );
  MULT_TC_OP mult_101 ( .A({ma3, vector_input[23:16]}), .B({mb3, 
        matrix_input[23:16]}), .Z(m3) );
  GTECH_NOT I_1 ( .A(\pe_inst[opcode][0] ), .Z(N429) );
  GTECH_OR2 C2090 ( .A(N429), .B(\pe_inst[opcode][1] ), .Z(N430) );
  GTECH_NOT I_2 ( .A(N430), .Z(N431) );
  GTECH_OR2 C2092 ( .A(\pe_inst[opcode][0] ), .B(\pe_inst[opcode][1] ), .Z(
        N432) );
  GTECH_NOT I_3 ( .A(N432), .Z(N433) );
  GTECH_NOT I_4 ( .A(\pe_inst[mode][0] ), .Z(N434) );
  GTECH_OR2 C2095 ( .A(N434), .B(\pe_inst[mode][1] ), .Z(N435) );
  GTECH_NOT I_5 ( .A(N435), .Z(N436) );
  GTECH_OR2 C2097 ( .A(\pe_inst[mode][0] ), .B(\pe_inst[mode][1] ), .Z(N437)
         );
  GTECH_NOT I_6 ( .A(N437), .Z(N438) );
  MULT_TC_OP mult_98 ( .A({ma0, vector_input[7:0]}), .B({mb0, 
        matrix_input[7:0]}), .Z(m0) );
  MULT_TC_OP mult_99 ( .A(ma1), .B({mb1_16, matrix_input[15], mb1}), .Z(m1) );
  MULT_TC_OP mult_100 ( .A(ma2), .B({matrix_input[31], mb2}), .Z({m2_33, m2})
         );
  ADD_UNS_OP add_114 ( .A({m1[33], m1[33], m1[33], m1[33], m1[33], m1[33], 
        m1[33], m1[33], m1[33], m1[33], m1[33], m1[33], m1[33], m1[33], m1}), 
        .B({m2_33, m2_33, m2_33, m2_33, m2_33, m2_33, m2_33, m2_33, m2_33, 
        m2_33, m2_33, m2_33, m2_33, m2_33, m2_33, m2_33, m2}), .Z({N65, N64, 
        N63, N62, N61, N60, N59, N58, N57, N56, N55, N54, N53, N52, N51, N50, 
        N49, N48, N47, N46, N45, N44, N43, N42, N41, N40, N39, N38, N37, N36, 
        N35, N34, N33, N32, N31, N30, N29, N28, N27, N26, N25, N24, N23, N22, 
        N21, N20, N19, N18}) );
  ADD_UNS_OP add_115 ( .A({prod_base, m3[15:0], prod_base_31, prod_base_30, 
        prod_base_29, prod_base_28, prod_base_27, prod_base_26, prod_base_25, 
        prod_base_24, prod_base_23, prod_base_22, prod_base_21, prod_base_20, 
        prod_base_19, prod_base_18, prod_base_17, prod_base_16, m0[15:0]}), 
        .B({prod_cross, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .Z(prod) );
  ADD_UNS_OP add_134 ( .A({mac_a, mac_a[50], mac_a_15, mac_a_14, mac_a_13, 
        mac_a_12, mac_a_11, mac_a_10, mac_a_9, mac_a_8, mac_a_7, mac_a_6, 
        mac_a_5, mac_a_4, mac_a_3, mac_a_2, mac_a_1, mac_a_0}), .B({
        prod[63:48], 1'b0, prod[47:32], 1'b0, prod[31:16], 1'b0, prod[15:0]}), 
        .Z({mac_s, net5479, mac_s_49, mac_s_48, mac_s_47, mac_s_46, mac_s_45, 
        mac_s_44, mac_s_43, mac_s_42, mac_s_41, mac_s_40, mac_s_39, mac_s_38, 
        mac_s_37, mac_s_36, mac_s_35, mac_s_34, net5480, mac_s_32, mac_s_31, 
        mac_s_30, mac_s_29, mac_s_28, mac_s_27, mac_s_26, mac_s_25, mac_s_24, 
        mac_s_23, mac_s_22, mac_s_21, mac_s_20, mac_s_19, mac_s_18, mac_s_17, 
        net5481, mac_s_15, mac_s_14, mac_s_13, mac_s_12, mac_s_11, mac_s_10, 
        mac_s_9, mac_s_8, mac_s_7, mac_s_6, mac_s_5, mac_s_4, mac_s_3, mac_s_2, 
        mac_s_1, mac_s_0}) );
  SELECT_OP C2259 ( .DATA1({vector_input[7], vector_input[7], vector_input[7], 
        vector_input[7], vector_input[7], vector_input[7], vector_input[7], 
        vector_input[7], vector_input[7]}), .DATA2({vector_input[15], 
        vector_input[15:8]}), .DATA3({1'b0, vector_input[15:8]}), .CONTROL1(N0), .CONTROL2(N16), .CONTROL3(N15), .Z(ma0) );
  GTECH_BUF B_0 ( .A(N438), .Z(N0) );
  SELECT_OP C2260 ( .DATA1({matrix_input[7], matrix_input[7], matrix_input[7], 
        matrix_input[7], matrix_input[7], matrix_input[7], matrix_input[7], 
        matrix_input[7], matrix_input[7]}), .DATA2({matrix_input[15], 
        matrix_input[15:8]}), .DATA3({1'b0, matrix_input[15:8]}), .CONTROL1(N0), .CONTROL2(N16), .CONTROL3(N15), .Z(mb0) );
  SELECT_OP C2261 ( .DATA1({vector_input[15], vector_input[15], 
        vector_input[15], vector_input[15], vector_input[15], vector_input[15], 
        vector_input[15], vector_input[15], vector_input[15], 
        vector_input[15:8]}), .DATA2({vector_input[31], vector_input[31:16]}), 
        .CONTROL1(N0), .CONTROL2(N1), .Z(ma1) );
  GTECH_BUF B_1 ( .A(N437), .Z(N1) );
  SELECT_OP C2262 ( .DATA1({matrix_input[15], matrix_input[15], 
        matrix_input[15], matrix_input[15], matrix_input[15], matrix_input[15], 
        matrix_input[15], matrix_input[15], matrix_input[15:8]}), .DATA2({1'b0, 
        matrix_input[14:0]}), .CONTROL1(N0), .CONTROL2(N1), .Z({mb1_16, mb1})
         );
  SELECT_OP C2263 ( .DATA1({vector_input[31], vector_input[31], 
        vector_input[31], vector_input[31], vector_input[31], vector_input[31], 
        vector_input[31], vector_input[31], vector_input[31], 
        vector_input[31:24]}), .DATA2({1'b0, vector_input[15:0]}), .CONTROL1(
        N0), .CONTROL2(N1), .Z(ma2) );
  SELECT_OP C2264 ( .DATA1({matrix_input[31], matrix_input[31], 
        matrix_input[31], matrix_input[31], matrix_input[31], matrix_input[31], 
        matrix_input[31], matrix_input[31:24]}), .DATA2(matrix_input[30:16]), 
        .CONTROL1(N0), .CONTROL2(N1), .Z(mb2) );
  SELECT_OP C2265 ( .DATA1({vector_input[23], vector_input[23], 
        vector_input[23], vector_input[23], vector_input[23], vector_input[23], 
        vector_input[23], vector_input[23], vector_input[23]}), .DATA2({
        vector_input[31], vector_input[31:24]}), .CONTROL1(N0), .CONTROL2(N1), 
        .Z(ma3) );
  SELECT_OP C2266 ( .DATA1({matrix_input[23], matrix_input[23], 
        matrix_input[23], matrix_input[23], matrix_input[23], matrix_input[23], 
        matrix_input[23], matrix_input[23], matrix_input[23]}), .DATA2({
        matrix_input[31], matrix_input[31:24]}), .CONTROL1(N0), .CONTROL2(N1), 
        .Z(mb3) );
  SELECT_OP C2267 ( .DATA1({m2[15:0], m1[15:0]}), .DATA2({m3[31:16], m0[31:16]}), .CONTROL1(N0), .CONTROL2(N1), .Z({prod_base, prod_base_31, prod_base_30, 
        prod_base_29, prod_base_28, prod_base_27, prod_base_26, prod_base_25, 
        prod_base_24, prod_base_23, prod_base_22, prod_base_21, prod_base_20, 
        prod_base_19, prod_base_18, prod_base_17, prod_base_16}) );
  SELECT_OP C2268 ( .DATA1({N65, N64, N63, N62, N61, N60, N59, N58, N57, N56, 
        N55, N54, N53, N52, N51, N50, N49, N48, N47, N46, N45, N44, N43, N42, 
        N41, N40, N39, N38, N37, N36, N35, N34, N33, N32, N31, N30, N29, N28, 
        N27, N26, N25, N24, N23, N22, N21, N20, N19, N18}), .DATA2({1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), 
        .CONTROL1(N2), .CONTROL2(N3), .Z(prod_cross) );
  GTECH_BUF B_2 ( .A(mac_a[33]), .Z(N2) );
  GTECH_BUF B_3 ( .A(N17), .Z(N3) );
  SELECT_OP C2269 ( .DATA1({vector_input[30:23], vector_input[23], 
        vector_input[23], vector_input[23], vector_input[23], vector_input[23], 
        vector_input[23], vector_input[23], vector_input[14:7], 
        vector_input[7], vector_input[7], vector_input[7], vector_input[7], 
        vector_input[7], vector_input[7], vector_input[7]}), .DATA2({
        vector_input[31], vector_input[31], vector_input[31], vector_input[31], 
        vector_input[31], vector_input[31], vector_input[31], 
        vector_input[31:24], vector_input[15], vector_input[15], 
        vector_input[15], vector_input[15], vector_input[15], vector_input[15], 
        vector_input[15], vector_input[15:8]}), .CONTROL1(N4), .CONTROL2(N5), 
        .Z({N95, N94, N93, N92, N91, N90, N89, N88, N87, N86, N85, N84, N83, 
        N82, N81, N80, N79, N78, N77, N76, N75, N74, N73, N72, N71, N70, N69, 
        N68, N67, N66}) );
  GTECH_BUF B_4 ( .A(N434), .Z(N4) );
  GTECH_BUF B_5 ( .A(\pe_inst[mode][0] ), .Z(N5) );
  SELECT_OP C2270 ( .DATA1({N95, N94, N93, N92, N91, N90, N89, N88, N87, N86, 
        N85, N84, N83, N82, N81, vector_input[23:15], vector_input[15], 
        vector_input[15], vector_input[15], vector_input[15], vector_input[15], 
        vector_input[15], vector_input[15], vector_input[15], N80, N79, N78, 
        N77, N76, N75, N74, N73, N72, N71, N70, N69, N68, N67, N66}), .DATA2({
        vector_input[31], vector_input[31], vector_input[31], vector_input[31], 
        vector_input[31], vector_input[31], vector_input[31], vector_input[31], 
        vector_input[31], vector_input[31], vector_input[31], vector_input[31], 
        vector_input[31], vector_input[31], vector_input[31], vector_input[31], 
        vector_input[31], vector_input[31], vector_input[31], vector_input[31], 
        vector_input[31], vector_input[31], vector_input[31], 
        vector_input[31:8]}), .CONTROL1(N6), .CONTROL2(N7), .Z(pass_result) );
  GTECH_BUF B_6 ( .A(N96), .Z(N6) );
  GTECH_BUF B_7 ( .A(\pe_inst[mode][1] ), .Z(N7) );
  SELECT_OP C2271 ( .DATA1(out8), .DATA2(out16), .CONTROL1(N4), .CONTROL2(N5), 
        .Z({N128, N127, N126, N125, N124, N123, N122, N121, N120, N119, N118, 
        N117, N116, N115, N114, N113, N112, N111, N110, N109, N108, N107, N106, 
        N105, N104, N103, N102, N101, N100, N99, N98, N97}) );
  SELECT_OP C2272 ( .DATA1({N128, N127, N126, N125, N124, N123, N122, N121, 
        N120, N119, N118, N117, N116, N115, N114, N113, N112, N111, N110, N109, 
        N108, N107, N106, N105, N104, N103, N102, N101, N100, N99, N98, N97}), 
        .DATA2(out32), .CONTROL1(N6), .CONTROL2(N7), .Z(out_result) );
  SELECT_OP C2273 ( .DATA1(rnd8), .DATA2(rnd16), .CONTROL1(N4), .CONTROL2(N5), 
        .Z({N192, N191, N190, N189, N188, N187, N186, N185, N184, N183, N182, 
        N181, N180, N179, N178, N177, N176, N175, N174, N173, N172, N171, N170, 
        N169, N168, N167, N166, N165, N164, N163, N162, N161, N160, N159, N158, 
        N157, N156, N155, N154, N153, N152, N151, N150, N149, N148, N147, N146, 
        N145, N144, N143, N142, N141, N140, N139, N138, N137, N136, N135, N134, 
        N133, N132, N131, N130, N129}) );
  SELECT_OP C2274 ( .DATA1({N192, N191, N190, N189, N188, N187, N186, N185, 
        N184, N183, N182, N181, N180, N179, N178, N177, N176, N175, N174, N173, 
        N172, N171, N170, N169, N168, N167, N166, N165, N164, N163, N162, N161, 
        N160, N159, N158, N157, N156, N155, N154, N153, N152, N151, N150, N149, 
        N148, N147, N146, N145, N144, N143, N142, N141, N140, N139, N138, N137, 
        N136, N135, N134, N133, N132, N131, N130, N129}), .DATA2(rnd32), 
        .CONTROL1(N6), .CONTROL2(N7), .Z(rnd_result) );
  SELECT_OP C2275 ( .DATA1({mac_s, mac_s_49, mac_s_48, mac_s_47, mac_s_46, 
        mac_s_45, mac_s_44, mac_s_43, mac_s_42, mac_s_41, mac_s_40, mac_s_39, 
        mac_s_38, mac_s_37, mac_s_36, mac_s_35, mac_s_34, mac_s_32, mac_s_31, 
        mac_s_30, mac_s_29, mac_s_28, mac_s_27, mac_s_26, mac_s_25, mac_s_24, 
        mac_s_23, mac_s_22, mac_s_21, mac_s_20, mac_s_19, mac_s_18, mac_s_17, 
        mac_s_15, mac_s_14, mac_s_13, mac_s_12, mac_s_11, mac_s_10, mac_s_9, 
        mac_s_8, mac_s_7, mac_s_6, mac_s_5, mac_s_4, mac_s_3, mac_s_2, mac_s_1, 
        mac_s_0}), .DATA2({vector_input[31], vector_input[31], 
        vector_input[31], vector_input[31], vector_input[31], vector_input[31], 
        vector_input[31], vector_input[31], vector_input[31], pass_result, 
        vector_input[7:0]}), .DATA3({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .CONTROL1(N8), 
        .CONTROL2(N9), .CONTROL3(N10), .Z({N282, N281, N280, N279, N278, N277, 
        N276, N275, N274, N273, N272, N271, N270, N269, N268, N267, N266, N265, 
        N264, N263, N262, N261, N260, N259, N258, N257, N256, N255, N254, N253, 
        N252, N251, N250, N249, N248, N247, N246, N245, N244, N243, N242, N241, 
        N240, N239, N238, N237, N236, N235, N234, N233, N232, N231, N230, N229, 
        N228, N227, N226, N225, N224, N223, N222, N221, N220, N219}) );
  GTECH_BUF B_8 ( .A(N202), .Z(N8) );
  GTECH_BUF B_9 ( .A(N204), .Z(N9) );
  GTECH_BUF B_10 ( .A(N214), .Z(N10) );
  SELECT_OP C2276 ( .DATA1(out_result), .DATA2({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0}), .CONTROL1(N11), .CONTROL2(N10), .Z({N314, N313, 
        N312, N311, N310, N309, N308, N307, N306, N305, N304, N303, N302, N301, 
        N300, N299, N298, N297, N296, N295, N294, N293, N292, N291, N290, N289, 
        N288, N287, N286, N285, N284, N283}) );
  GTECH_BUF B_11 ( .A(N208), .Z(N11) );
  SELECT_OP C2277 ( .DATA1(rnd_result), .DATA2({N282, N281, N280, N279, N278, 
        N277, N276, N275, N274, N273, N272, N271, N270, N269, N268, N267, N266, 
        N265, N264, N263, N262, N261, N260, N259, N258, N257, N256, N255, N254, 
        N253, N252, N251, N250, N249, N248, N247, N246, N245, N244, N243, N242, 
        N241, N240, N239, N238, N237, N236, N235, N234, N233, N232, N231, N230, 
        N229, N228, N227, N226, N225, N224, N223, N222, N221, N220, N219}), 
        .CONTROL1(N12), .CONTROL2(N13), .Z({N378, N377, N376, N375, N374, N373, 
        N372, N371, N370, N369, N368, N367, N366, N365, N364, N363, N362, N361, 
        N360, N359, N358, N357, N356, N355, N354, N353, N352, N351, N350, N349, 
        N348, N347, N346, N345, N344, N343, N342, N341, N340, N339, N338, N337, 
        N336, N335, N334, N333, N332, N331, N330, N329, N328, N327, N326, N325, 
        N324, N323, N322, N321, N320, N319, N318, N317, N316, N315}) );
  GTECH_BUF B_12 ( .A(N431), .Z(N12) );
  GTECH_BUF B_13 ( .A(N433), .Z(N13) );
  GTECH_AND2 C2280 ( .A(N437), .B(N435), .Z(mac_a[33]) );
  GTECH_OR2 C2285 ( .A(N436), .B(N438), .Z(N14) );
  GTECH_NOT I_7 ( .A(N14), .Z(N15) );
  GTECH_AND2 C2291 ( .A(N436), .B(N437), .Z(N16) );
  GTECH_NOT I_8 ( .A(mac_a[33]), .Z(N17) );
  GTECH_BUF B_14 ( .A(mac_a[33]) );
  GTECH_NOT I_9 ( .A(N438), .Z(mac_a[50]) );
  GTECH_NOT I_10 ( .A(\pe_inst[mode][1] ), .Z(N96) );
  GTECH_NOT I_11 ( .A(pe_inst_valid), .Z(N193) );
  GTECH_OR2 C2313 ( .A(N433), .B(N431), .Z(N194) );
  GTECH_NOT I_12 ( .A(N194), .Z(N195) );
  GTECH_NOT I_13 ( .A(\pe_inst[value][4] ), .Z(N196) );
  GTECH_NOT I_14 ( .A(\pe_inst[value][3] ), .Z(N197) );
  GTECH_NOT I_15 ( .A(\pe_inst[value][0] ), .Z(N198) );
  GTECH_NOT I_16 ( .A(N203), .Z(N204) );
  GTECH_NOT I_17 ( .A(N207), .Z(N208) );
  GTECH_NOT I_18 ( .A(\pe_inst[value][2] ), .Z(N209) );
  GTECH_NOT I_19 ( .A(N213), .Z(N214) );
  GTECH_NOT I_20 ( .A(\pe_inst[value][1] ), .Z(N216) );
  GTECH_OR2 C2323 ( .A(\pe_inst[value][4] ), .B(N440), .Z(N218) );
  GTECH_OR2 C2324 ( .A(\pe_inst[value][3] ), .B(N439), .Z(N440) );
  GTECH_OR2 C2325 ( .A(N215), .B(N217), .Z(N439) );
  GTECH_AND2 C2331 ( .A(N431), .B(pe_inst_valid), .Z(N379) );
  GTECH_AND2 C2332 ( .A(N433), .B(pe_inst_valid), .Z(N380) );
  GTECH_AND2 C2333 ( .A(N202), .B(N380), .Z(N381) );
  GTECH_OR2 C2334 ( .A(N379), .B(N381), .Z(N382) );
  GTECH_AND2 C2335 ( .A(N433), .B(pe_inst_valid), .Z(N383) );
  GTECH_AND2 C2336 ( .A(N204), .B(N383), .Z(N384) );
  GTECH_OR2 C2337 ( .A(N382), .B(N384), .Z(N385) );
  GTECH_AND2 C2338 ( .A(N433), .B(pe_inst_valid), .Z(N386) );
  GTECH_AND2 C2339 ( .A(N218), .B(N386), .Z(N387) );
  GTECH_OR2 C2340 ( .A(N385), .B(N387), .Z(N388) );
  GTECH_AND2 C2341 ( .A(N195), .B(pe_inst_valid), .Z(N389) );
  GTECH_OR2 C2342 ( .A(N388), .B(N389), .Z(N390) );
  GTECH_OR2 C2343 ( .A(N390), .B(N193), .Z(N391) );
  GTECH_NOT I_21 ( .A(N391), .Z(N392) );
  GTECH_AND2 C2345 ( .A(N202), .B(N386), .Z(N393) );
  GTECH_OR2 C2346 ( .A(N379), .B(N393), .Z(N394) );
  GTECH_AND2 C2347 ( .A(N204), .B(N386), .Z(N395) );
  GTECH_OR2 C2348 ( .A(N394), .B(N395), .Z(N396) );
  GTECH_OR2 C2349 ( .A(N396), .B(N387), .Z(N397) );
  GTECH_OR2 C2350 ( .A(N397), .B(N389), .Z(N398) );
  GTECH_OR2 C2351 ( .A(N398), .B(N193), .Z(N399) );
  GTECH_NOT I_22 ( .A(N399), .Z(N400) );
  GTECH_AND2 C2353 ( .A(N218), .B(N383), .Z(N401) );
  GTECH_OR2 C2354 ( .A(N396), .B(N401), .Z(N402) );
  GTECH_OR2 C2355 ( .A(N402), .B(N389), .Z(N403) );
  GTECH_OR2 C2356 ( .A(N403), .B(N193), .Z(N404) );
  GTECH_NOT I_23 ( .A(N404), .Z(N405) );
  GTECH_AND2 C2358 ( .A(N202), .B(N383), .Z(N406) );
  GTECH_OR2 C2359 ( .A(N379), .B(N406), .Z(N407) );
  GTECH_OR2 C2360 ( .A(N407), .B(N384), .Z(N408) );
  GTECH_OR2 C2361 ( .A(N408), .B(N401), .Z(N409) );
  GTECH_OR2 C2362 ( .A(N409), .B(N389), .Z(N410) );
  GTECH_OR2 C2363 ( .A(N410), .B(N193), .Z(N411) );
  GTECH_NOT I_24 ( .A(N411), .Z(N412) );
  GTECH_AND2 C2365 ( .A(N208), .B(N383), .Z(N413) );
  GTECH_OR2 C2366 ( .A(N413), .B(N401), .Z(N414) );
  GTECH_OR2 C2367 ( .A(N414), .B(N389), .Z(N415) );
  GTECH_OR2 C2368 ( .A(N415), .B(N193), .Z(N416) );
  GTECH_NOT I_25 ( .A(N416), .Z(N417) );
  GTECH_AND2 C2370 ( .A(N218), .B(N380), .Z(N418) );
  GTECH_OR2 C2371 ( .A(N413), .B(N418), .Z(N419) );
  GTECH_OR2 C2372 ( .A(N419), .B(N389), .Z(N420) );
  GTECH_OR2 C2373 ( .A(N420), .B(N193), .Z(N421) );
  GTECH_NOT I_26 ( .A(N421), .Z(N422) );
  GTECH_AND2 C2375 ( .A(N208), .B(N380), .Z(N423) );
  GTECH_OR2 C2376 ( .A(N423), .B(N418), .Z(N424) );
  GTECH_OR2 C2377 ( .A(N424), .B(N389), .Z(N425) );
  GTECH_OR2 C2378 ( .A(N425), .B(N193), .Z(N426) );
  GTECH_NOT I_27 ( .A(N426), .Z(N427) );
endmodule


module top ( clk, rst_n, instruction_count );
  input [6:0] instruction_count;
  input clk, rst_n;
  wire   \inst[buf_instruction][opcode][1] ,
         \inst[buf_instruction][opcode][0] , \inst[buf_instruction][mode][1] ,
         \inst[buf_instruction][mode][0] ,
         \inst[buf_instruction][mema_offset][15] ,
         \inst[buf_instruction][mema_offset][14] ,
         \inst[buf_instruction][mema_offset][13] ,
         \inst[buf_instruction][mema_offset][12] ,
         \inst[buf_instruction][mema_offset][11] ,
         \inst[buf_instruction][mema_offset][10] ,
         \inst[buf_instruction][mema_offset][9] ,
         \inst[buf_instruction][mema_offset][8] ,
         \inst[buf_instruction][mema_offset][7] ,
         \inst[buf_instruction][mema_offset][6] ,
         \inst[buf_instruction][mema_offset][5] ,
         \inst[buf_instruction][mema_offset][4] ,
         \inst[buf_instruction][mema_offset][3] ,
         \inst[buf_instruction][mema_offset][2] ,
         \inst[buf_instruction][mema_offset][1] ,
         \inst[buf_instruction][mema_offset][0] ,
         \inst[buf_instruction][memb_offset][15] ,
         \inst[buf_instruction][memb_offset][14] ,
         \inst[buf_instruction][memb_offset][13] ,
         \inst[buf_instruction][memb_offset][12] ,
         \inst[buf_instruction][memb_offset][11] ,
         \inst[buf_instruction][memb_offset][10] ,
         \inst[buf_instruction][memb_offset][9] ,
         \inst[buf_instruction][memb_offset][8] ,
         \inst[buf_instruction][memb_offset][7] ,
         \inst[buf_instruction][memb_offset][6] ,
         \inst[buf_instruction][memb_offset][5] ,
         \inst[buf_instruction][memb_offset][4] ,
         \inst[buf_instruction][memb_offset][3] ,
         \inst[buf_instruction][memb_offset][2] ,
         \inst[buf_instruction][memb_offset][1] ,
         \inst[buf_instruction][memb_offset][0] ,
         \inst[pe_instruction][opcode][1] , \inst[pe_instruction][opcode][0] ,
         \inst[pe_instruction][mode][1] , \inst[pe_instruction][mode][0] ,
         \inst[pe_instruction][value][4] , \inst[pe_instruction][value][3] ,
         \inst[pe_instruction][value][2] , \inst[pe_instruction][value][1] ,
         \inst[pe_instruction][value][0] , \inst[count][15] ,
         \inst[count][14] , \inst[count][13] , \inst[count][12] ,
         \inst[count][11] , \inst[count][10] , \inst[count][9] ,
         \inst[count][8] , \inst[count][7] , \inst[count][6] ,
         \inst[count][5] , \inst[count][4] , \inst[count][3] ,
         \inst[count][2] , \inst[count][1] , \inst[count][0] ,
         \inst[mema_inc][0] , \inst[memb_inc][0] , inst_valid,
         inst_exec_begins, \pe_inst[opcode][1] , \pe_inst[opcode][0] ,
         \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] ,
         \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] ,
         \pe_inst[value][0] , pe_inst_valid, \buf_inst[opcode][1] ,
         \buf_inst[opcode][0] , \buf_inst[mode][1] , \buf_inst[mode][0] ,
         \buf_inst[mema_offset][15] , \buf_inst[mema_offset][14] ,
         \buf_inst[mema_offset][13] , \buf_inst[mema_offset][12] ,
         \buf_inst[mema_offset][11] , \buf_inst[mema_offset][10] ,
         \buf_inst[mema_offset][9] , \buf_inst[mema_offset][8] ,
         \buf_inst[mema_offset][7] , \buf_inst[mema_offset][6] ,
         \buf_inst[mema_offset][5] , \buf_inst[mema_offset][4] ,
         \buf_inst[mema_offset][3] , \buf_inst[mema_offset][2] ,
         \buf_inst[mema_offset][1] , \buf_inst[mema_offset][0] ,
         \buf_inst[memb_offset][15] , \buf_inst[memb_offset][14] ,
         \buf_inst[memb_offset][13] , \buf_inst[memb_offset][12] ,
         \buf_inst[memb_offset][11] , \buf_inst[memb_offset][10] ,
         \buf_inst[memb_offset][9] , \buf_inst[memb_offset][8] ,
         \buf_inst[memb_offset][7] , \buf_inst[memb_offset][6] ,
         \buf_inst[memb_offset][5] , \buf_inst[memb_offset][4] ,
         \buf_inst[memb_offset][3] , \buf_inst[memb_offset][2] ,
         \buf_inst[memb_offset][1] , \buf_inst[memb_offset][0] ,
         buf_inst_valid;
  wire   [511:0] matrix_data;
  wire   [31:0] vector_data;
  wire   [511:0] output_data;

  instruction_memory u_instruction_memory ( .clk(clk), .rst_n(rst_n), .inst({
        \inst[buf_instruction][opcode][1] , \inst[buf_instruction][opcode][0] , 
        \inst[buf_instruction][mode][1] , \inst[buf_instruction][mode][0] , 
        \inst[buf_instruction][mema_offset][15] , 
        \inst[buf_instruction][mema_offset][14] , 
        \inst[buf_instruction][mema_offset][13] , 
        \inst[buf_instruction][mema_offset][12] , 
        \inst[buf_instruction][mema_offset][11] , 
        \inst[buf_instruction][mema_offset][10] , 
        \inst[buf_instruction][mema_offset][9] , 
        \inst[buf_instruction][mema_offset][8] , 
        \inst[buf_instruction][mema_offset][7] , 
        \inst[buf_instruction][mema_offset][6] , 
        \inst[buf_instruction][mema_offset][5] , 
        \inst[buf_instruction][mema_offset][4] , 
        \inst[buf_instruction][mema_offset][3] , 
        \inst[buf_instruction][mema_offset][2] , 
        \inst[buf_instruction][mema_offset][1] , 
        \inst[buf_instruction][mema_offset][0] , 
        \inst[buf_instruction][memb_offset][15] , 
        \inst[buf_instruction][memb_offset][14] , 
        \inst[buf_instruction][memb_offset][13] , 
        \inst[buf_instruction][memb_offset][12] , 
        \inst[buf_instruction][memb_offset][11] , 
        \inst[buf_instruction][memb_offset][10] , 
        \inst[buf_instruction][memb_offset][9] , 
        \inst[buf_instruction][memb_offset][8] , 
        \inst[buf_instruction][memb_offset][7] , 
        \inst[buf_instruction][memb_offset][6] , 
        \inst[buf_instruction][memb_offset][5] , 
        \inst[buf_instruction][memb_offset][4] , 
        \inst[buf_instruction][memb_offset][3] , 
        \inst[buf_instruction][memb_offset][2] , 
        \inst[buf_instruction][memb_offset][1] , 
        \inst[buf_instruction][memb_offset][0] , 
        \inst[pe_instruction][opcode][1] , \inst[pe_instruction][opcode][0] , 
        \inst[pe_instruction][mode][1] , \inst[pe_instruction][mode][0] , 
        \inst[pe_instruction][value][4] , \inst[pe_instruction][value][3] , 
        \inst[pe_instruction][value][2] , \inst[pe_instruction][value][1] , 
        \inst[pe_instruction][value][0] , \inst[count][15] , \inst[count][14] , 
        \inst[count][13] , \inst[count][12] , \inst[count][11] , 
        \inst[count][10] , \inst[count][9] , \inst[count][8] , 
        \inst[count][7] , \inst[count][6] , \inst[count][5] , \inst[count][4] , 
        \inst[count][3] , \inst[count][2] , \inst[count][1] , \inst[count][0] , 
        \inst[mema_inc][0] , \inst[memb_inc][0] }), .inst_valid(inst_valid), 
        .advance_pointer(inst_exec_begins), .instruction_count(
        instruction_count) );
  controller u_controller ( .clk(clk), .rst_n(rst_n), .inst({
        \inst[buf_instruction][opcode][1] , \inst[buf_instruction][opcode][0] , 
        \inst[buf_instruction][mode][1] , \inst[buf_instruction][mode][0] , 
        \inst[buf_instruction][mema_offset][15] , 
        \inst[buf_instruction][mema_offset][14] , 
        \inst[buf_instruction][mema_offset][13] , 
        \inst[buf_instruction][mema_offset][12] , 
        \inst[buf_instruction][mema_offset][11] , 
        \inst[buf_instruction][mema_offset][10] , 
        \inst[buf_instruction][mema_offset][9] , 
        \inst[buf_instruction][mema_offset][8] , 
        \inst[buf_instruction][mema_offset][7] , 
        \inst[buf_instruction][mema_offset][6] , 
        \inst[buf_instruction][mema_offset][5] , 
        \inst[buf_instruction][mema_offset][4] , 
        \inst[buf_instruction][mema_offset][3] , 
        \inst[buf_instruction][mema_offset][2] , 
        \inst[buf_instruction][mema_offset][1] , 
        \inst[buf_instruction][mema_offset][0] , 
        \inst[buf_instruction][memb_offset][15] , 
        \inst[buf_instruction][memb_offset][14] , 
        \inst[buf_instruction][memb_offset][13] , 
        \inst[buf_instruction][memb_offset][12] , 
        \inst[buf_instruction][memb_offset][11] , 
        \inst[buf_instruction][memb_offset][10] , 
        \inst[buf_instruction][memb_offset][9] , 
        \inst[buf_instruction][memb_offset][8] , 
        \inst[buf_instruction][memb_offset][7] , 
        \inst[buf_instruction][memb_offset][6] , 
        \inst[buf_instruction][memb_offset][5] , 
        \inst[buf_instruction][memb_offset][4] , 
        \inst[buf_instruction][memb_offset][3] , 
        \inst[buf_instruction][memb_offset][2] , 
        \inst[buf_instruction][memb_offset][1] , 
        \inst[buf_instruction][memb_offset][0] , 
        \inst[pe_instruction][opcode][1] , \inst[pe_instruction][opcode][0] , 
        \inst[pe_instruction][mode][1] , \inst[pe_instruction][mode][0] , 
        \inst[pe_instruction][value][4] , \inst[pe_instruction][value][3] , 
        \inst[pe_instruction][value][2] , \inst[pe_instruction][value][1] , 
        \inst[pe_instruction][value][0] , \inst[count][15] , \inst[count][14] , 
        \inst[count][13] , \inst[count][12] , \inst[count][11] , 
        \inst[count][10] , \inst[count][9] , \inst[count][8] , 
        \inst[count][7] , \inst[count][6] , \inst[count][5] , \inst[count][4] , 
        \inst[count][3] , \inst[count][2] , \inst[count][1] , \inst[count][0] , 
        \inst[mema_inc][0] , \inst[memb_inc][0] }), .inst_valid(inst_valid), 
        .inst_exec_begins(inst_exec_begins), .pe_inst({\pe_inst[opcode][1] , 
        \pe_inst[opcode][0] , \pe_inst[mode][1] , \pe_inst[mode][0] , 
        \pe_inst[value][4] , \pe_inst[value][3] , \pe_inst[value][2] , 
        \pe_inst[value][1] , \pe_inst[value][0] }), .pe_inst_valid(
        pe_inst_valid), .buf_inst({\buf_inst[opcode][1] , 
        \buf_inst[opcode][0] , \buf_inst[mode][1] , \buf_inst[mode][0] , 
        \buf_inst[mema_offset][15] , \buf_inst[mema_offset][14] , 
        \buf_inst[mema_offset][13] , \buf_inst[mema_offset][12] , 
        \buf_inst[mema_offset][11] , \buf_inst[mema_offset][10] , 
        \buf_inst[mema_offset][9] , \buf_inst[mema_offset][8] , 
        \buf_inst[mema_offset][7] , \buf_inst[mema_offset][6] , 
        \buf_inst[mema_offset][5] , \buf_inst[mema_offset][4] , 
        \buf_inst[mema_offset][3] , \buf_inst[mema_offset][2] , 
        \buf_inst[mema_offset][1] , \buf_inst[mema_offset][0] , 
        \buf_inst[memb_offset][15] , \buf_inst[memb_offset][14] , 
        \buf_inst[memb_offset][13] , \buf_inst[memb_offset][12] , 
        \buf_inst[memb_offset][11] , \buf_inst[memb_offset][10] , 
        \buf_inst[memb_offset][9] , \buf_inst[memb_offset][8] , 
        \buf_inst[memb_offset][7] , \buf_inst[memb_offset][6] , 
        \buf_inst[memb_offset][5] , \buf_inst[memb_offset][4] , 
        \buf_inst[memb_offset][3] , \buf_inst[memb_offset][2] , 
        \buf_inst[memb_offset][1] , \buf_inst[memb_offset][0] }), 
        .buf_inst_valid(buf_inst_valid) );
  buffer u_buffer ( .clk(clk), .rst_n(rst_n), .buf_inst({\buf_inst[opcode][1] , 
        \buf_inst[opcode][0] , \buf_inst[mode][1] , \buf_inst[mode][0] , 
        \buf_inst[mema_offset][15] , \buf_inst[mema_offset][14] , 
        \buf_inst[mema_offset][13] , \buf_inst[mema_offset][12] , 
        \buf_inst[mema_offset][11] , \buf_inst[mema_offset][10] , 
        \buf_inst[mema_offset][9] , \buf_inst[mema_offset][8] , 
        \buf_inst[mema_offset][7] , \buf_inst[mema_offset][6] , 
        \buf_inst[mema_offset][5] , \buf_inst[mema_offset][4] , 
        \buf_inst[mema_offset][3] , \buf_inst[mema_offset][2] , 
        \buf_inst[mema_offset][1] , \buf_inst[mema_offset][0] , 
        \buf_inst[memb_offset][15] , \buf_inst[memb_offset][14] , 
        \buf_inst[memb_offset][13] , \buf_inst[memb_offset][12] , 
        \buf_inst[memb_offset][11] , \buf_inst[memb_offset][10] , 
        \buf_inst[memb_offset][9] , \buf_inst[memb_offset][8] , 
        \buf_inst[memb_offset][7] , \buf_inst[memb_offset][6] , 
        \buf_inst[memb_offset][5] , \buf_inst[memb_offset][4] , 
        \buf_inst[memb_offset][3] , \buf_inst[memb_offset][2] , 
        \buf_inst[memb_offset][1] , \buf_inst[memb_offset][0] }), 
        .buf_inst_valid(buf_inst_valid), .matrix_data(matrix_data), 
        .vector_data(vector_data), .output_data(output_data) );
  processing_element \g_pe[0].u_processing_element  ( .clk(clk), .rst_n(rst_n), 
        .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , 
        \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] , 
        \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] , 
        \pe_inst[value][0] }), .pe_inst_valid(pe_inst_valid), .vector_input(
        vector_data), .matrix_input(matrix_data[31:0]), .vector_output(
        output_data[31:0]) );
  processing_element \g_pe[1].u_processing_element  ( .clk(clk), .rst_n(rst_n), 
        .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , 
        \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] , 
        \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] , 
        \pe_inst[value][0] }), .pe_inst_valid(pe_inst_valid), .vector_input(
        vector_data), .matrix_input(matrix_data[63:32]), .vector_output(
        output_data[63:32]) );
  processing_element \g_pe[2].u_processing_element  ( .clk(clk), .rst_n(rst_n), 
        .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , 
        \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] , 
        \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] , 
        \pe_inst[value][0] }), .pe_inst_valid(pe_inst_valid), .vector_input(
        vector_data), .matrix_input(matrix_data[95:64]), .vector_output(
        output_data[95:64]) );
  processing_element \g_pe[3].u_processing_element  ( .clk(clk), .rst_n(rst_n), 
        .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , 
        \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] , 
        \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] , 
        \pe_inst[value][0] }), .pe_inst_valid(pe_inst_valid), .vector_input(
        vector_data), .matrix_input(matrix_data[127:96]), .vector_output(
        output_data[127:96]) );
  processing_element \g_pe[4].u_processing_element  ( .clk(clk), .rst_n(rst_n), 
        .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , 
        \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] , 
        \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] , 
        \pe_inst[value][0] }), .pe_inst_valid(pe_inst_valid), .vector_input(
        vector_data), .matrix_input(matrix_data[159:128]), .vector_output(
        output_data[159:128]) );
  processing_element \g_pe[5].u_processing_element  ( .clk(clk), .rst_n(rst_n), 
        .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , 
        \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] , 
        \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] , 
        \pe_inst[value][0] }), .pe_inst_valid(pe_inst_valid), .vector_input(
        vector_data), .matrix_input(matrix_data[191:160]), .vector_output(
        output_data[191:160]) );
  processing_element \g_pe[6].u_processing_element  ( .clk(clk), .rst_n(rst_n), 
        .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , 
        \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] , 
        \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] , 
        \pe_inst[value][0] }), .pe_inst_valid(pe_inst_valid), .vector_input(
        vector_data), .matrix_input(matrix_data[223:192]), .vector_output(
        output_data[223:192]) );
  processing_element \g_pe[7].u_processing_element  ( .clk(clk), .rst_n(rst_n), 
        .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , 
        \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] , 
        \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] , 
        \pe_inst[value][0] }), .pe_inst_valid(pe_inst_valid), .vector_input(
        vector_data), .matrix_input(matrix_data[255:224]), .vector_output(
        output_data[255:224]) );
  processing_element \g_pe[8].u_processing_element  ( .clk(clk), .rst_n(rst_n), 
        .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , 
        \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] , 
        \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] , 
        \pe_inst[value][0] }), .pe_inst_valid(pe_inst_valid), .vector_input(
        vector_data), .matrix_input(matrix_data[287:256]), .vector_output(
        output_data[287:256]) );
  processing_element \g_pe[9].u_processing_element  ( .clk(clk), .rst_n(rst_n), 
        .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , 
        \pe_inst[mode][1] , \pe_inst[mode][0] , \pe_inst[value][4] , 
        \pe_inst[value][3] , \pe_inst[value][2] , \pe_inst[value][1] , 
        \pe_inst[value][0] }), .pe_inst_valid(pe_inst_valid), .vector_input(
        vector_data), .matrix_input(matrix_data[319:288]), .vector_output(
        output_data[319:288]) );
  processing_element \g_pe[10].u_processing_element  ( .clk(clk), .rst_n(rst_n), .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , \pe_inst[mode][1] , 
        \pe_inst[mode][0] , \pe_inst[value][4] , \pe_inst[value][3] , 
        \pe_inst[value][2] , \pe_inst[value][1] , \pe_inst[value][0] }), 
        .pe_inst_valid(pe_inst_valid), .vector_input(vector_data), 
        .matrix_input(matrix_data[351:320]), .vector_output(
        output_data[351:320]) );
  processing_element \g_pe[11].u_processing_element  ( .clk(clk), .rst_n(rst_n), .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , \pe_inst[mode][1] , 
        \pe_inst[mode][0] , \pe_inst[value][4] , \pe_inst[value][3] , 
        \pe_inst[value][2] , \pe_inst[value][1] , \pe_inst[value][0] }), 
        .pe_inst_valid(pe_inst_valid), .vector_input(vector_data), 
        .matrix_input(matrix_data[383:352]), .vector_output(
        output_data[383:352]) );
  processing_element \g_pe[12].u_processing_element  ( .clk(clk), .rst_n(rst_n), .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , \pe_inst[mode][1] , 
        \pe_inst[mode][0] , \pe_inst[value][4] , \pe_inst[value][3] , 
        \pe_inst[value][2] , \pe_inst[value][1] , \pe_inst[value][0] }), 
        .pe_inst_valid(pe_inst_valid), .vector_input(vector_data), 
        .matrix_input(matrix_data[415:384]), .vector_output(
        output_data[415:384]) );
  processing_element \g_pe[13].u_processing_element  ( .clk(clk), .rst_n(rst_n), .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , \pe_inst[mode][1] , 
        \pe_inst[mode][0] , \pe_inst[value][4] , \pe_inst[value][3] , 
        \pe_inst[value][2] , \pe_inst[value][1] , \pe_inst[value][0] }), 
        .pe_inst_valid(pe_inst_valid), .vector_input(vector_data), 
        .matrix_input(matrix_data[447:416]), .vector_output(
        output_data[447:416]) );
  processing_element \g_pe[14].u_processing_element  ( .clk(clk), .rst_n(rst_n), .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , \pe_inst[mode][1] , 
        \pe_inst[mode][0] , \pe_inst[value][4] , \pe_inst[value][3] , 
        \pe_inst[value][2] , \pe_inst[value][1] , \pe_inst[value][0] }), 
        .pe_inst_valid(pe_inst_valid), .vector_input(vector_data), 
        .matrix_input(matrix_data[479:448]), .vector_output(
        output_data[479:448]) );
  processing_element \g_pe[15].u_processing_element  ( .clk(clk), .rst_n(rst_n), .pe_inst({\pe_inst[opcode][1] , \pe_inst[opcode][0] , \pe_inst[mode][1] , 
        \pe_inst[mode][0] , \pe_inst[value][4] , \pe_inst[value][3] , 
        \pe_inst[value][2] , \pe_inst[value][1] , \pe_inst[value][0] }), 
        .pe_inst_valid(pe_inst_valid), .vector_input(vector_data), 
        .matrix_input(matrix_data[511:480]), .vector_output(
        output_data[511:480]) );
endmodule

