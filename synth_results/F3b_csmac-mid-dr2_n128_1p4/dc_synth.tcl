# Simple synthesis script to use FreePDK/45nm libraries
file mkdir reports
file mkdir netlist
remove_design -all
define_design_lib FreePDK_45nm -path "FreePDK_45nm"
set_host_options -max_cores 16

#####################
# Config Variables
#####################

#####################
# Path Variables
#####################
set SYN  /cad/synopsys/syn/M-2016.12-SP2/libraries/syn/
set OPENCELL_45 ./lib/

#####################
# Set Design Library
#####################
set link_library [list NangateOpenCellLibrary.db dw_foundation.sldb]
set target_library [list NangateOpenCellLibrary.db]
set synthetic_library [list  dw_foundation.sldb]
set dw_lib     $SYN
set sym_lib    $OPENCELL_45
set target_lib $OPENCELL_45
set search_path [list ./ ../rtl/  $dw_lib $target_lib $sym_lib ../params/ ]

###################
# Read Design
###################
set file_list [list \
    ./defines.sv \
    ../logical/buffer.sv \
    ../logical/controller.sv \
    ../logical/instruction_memory.sv \
    ../logical/processing_element.sv \
    ../logical/top.sv \
    ./macros/array.sv \
]
analyze -library FreePDK_45nm -format sverilog $file_list
elaborate ${DESIGN_TARGET} -architecture verilog -library FreePDK_45nm
link


##################################
# Constraints File
##################################
set CLK  "clk"
set RST  "rst_n"
create_clock $CLK -period $CLK_PERIOD
set_wire_load_model -name 1K_hvratio_1_4
set_wire_load_mode top
set_max_fanout 4.0 [get_ports "*" -filter {@port_direction != out} ]
set all_inputs_wo_rst_clk [remove_from_collection [remove_from_collection [all_inputs] [get_port $CLK]] [get_port $RST]]
set_input_delay -clock $CLK [ expr $CLK_PERIOD*3/4 ] $all_inputs_wo_rst_clk
set_driving_cell -lib_cell "INV_X1" -pin "ZN" [ get_ports "*" -filter {@port_direction == in} ]
set_input_delay -clock $CLK 0 instruction_count
set_max_area $TARGET_AREA
remove_driving_cell $RST
set_drive 0 $RST
set_dont_touch_network $RST


##########################################
# Synthesize Design (Optimize for Timing)
##########################################
set_optimize_registers true -design ${DESIGN_TARGET}
# Keep the PE input register AND the mid register exactly where the RTL puts them
set pe_in_regs [get_cells -hierarchical -filter "full_name =~ *u_processing_element/a_m_reg* || full_name =~ *u_processing_element/b_m_reg* || full_name =~ *u_processing_element/inst_m_reg* || full_name =~ *u_processing_element/valid_m_reg*"]
set pe_mid_regs [get_cells -hierarchical -filter "full_name =~ *u_processing_element/*q0_reg* || full_name =~ *u_processing_element/*q1_reg* || full_name =~ *u_processing_element/*q2_reg* || full_name =~ *u_processing_element/*q3_reg* || full_name =~ *u_processing_element/*q4_reg* || full_name =~ *u_processing_element/*q5_reg* || full_name =~ *u_processing_element/*q6_reg* || full_name =~ *u_processing_element/*q7_reg* || full_name =~ *u_processing_element/*use_s1_b_reg* || full_name =~ *u_processing_element/*inst_b_reg* || full_name =~ *u_processing_element/*a_b_reg* || full_name =~ *u_processing_element/*valid_b_reg*"]
echo "DONT_RETIME_IN: [sizeof_collection $pe_in_regs] cells"
echo "DONT_RETIME_MID: [sizeof_collection $pe_mid_regs] cells"
set_dont_retime $pe_in_regs true
set_dont_retime $pe_mid_regs true
set_clock_gating_style -sequential_cell latch -positive_edge_logic integrated -minimum_bitwidth 4
compile_ultra -retime -gate_clock -timing_high_effort_script


##########################
# Generate Reports 
##########################
redirect "reports/design_report" { report_design }
check_design
redirect "reports/design_check" {check_design }
report_area 
redirect "reports/area_report" { report_area }
report_area -hierarchy
redirect "reports/area_report_hier" { report_area -hierarchy }
report_power
redirect "reports/power_report" { report_power -analysis_effort hi }
report_timing
redirect "reports/timing_report_maxsm" { report_timing -significant_digits 4 }
report_qor
redirect "reports/qor_report" { report_qor }
redirect "reports/clock_gating_report" { report_clock_gating }
check_error
redirect "reports/error_checking_report" { check_error }

###################################
# Save the Design DataBase
###################################
write -format verilog -hierarchy -output "netlist/top.mapped.v"

#Concise Results in a singular file
echo $CLK_PERIOD >> results.txt
sh cat reports/error_checking_report >> results.txt
sh grep -i slack reports/timing_report_maxsm >> results.txt
sh cat reports/power_report | grep Total >> results.txt
sh cat reports/power_report | grep Cell | grep Leakage >> results.txt
sh cat reports/area_report | grep Total | grep cell >> results.txt

exit 





