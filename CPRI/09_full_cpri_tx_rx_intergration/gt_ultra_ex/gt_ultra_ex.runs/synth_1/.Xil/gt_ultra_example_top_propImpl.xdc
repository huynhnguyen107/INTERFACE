set_property SRC_FILE_INFO {cfile:{d:/FPGA/Vivaldo Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/ip/gt_ultra/synth/gt_ultra.xdc} rfile:../../../gt_ultra_ex.gen/sources_1/ip/gt_ultra/synth/gt_ultra.xdc id:1 order:EARLY scoped_inst:example_wrapper_inst/gt_ultra_inst/inst} [current_design]
set_property SRC_FILE_INFO {cfile:{d:/FPGA/Vivaldo Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_clk_wiz_0_0/full_cpri_clk_wiz_0_0.xdc} rfile:../../../gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_clk_wiz_0_0/full_cpri_clk_wiz_0_0.xdc id:2 order:EARLY scoped_inst:dut_full_cpri/clk_wiz_0/inst} [current_design]
set_property SRC_FILE_INFO {cfile:{d:/FPGA/Vivaldo Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_clk_wiz_1_0/full_cpri_clk_wiz_1_0.xdc} rfile:../../../gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_clk_wiz_1_0/full_cpri_clk_wiz_1_0.xdc id:3 order:EARLY scoped_inst:dut_full_cpri/clk_wiz_1/inst} [current_design]
set_property SRC_FILE_INFO {cfile:{d:/FPGA/Vivaldo Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/ip/clk_wiz_100mhz/clk_wiz_100mhz.xdc} rfile:../../../gt_ultra_ex.gen/sources_1/ip/clk_wiz_100mhz/clk_wiz_100mhz.xdc id:4 order:EARLY scoped_inst:clk_wiz_100mhz/inst} [current_design]
set_property SRC_FILE_INFO {cfile:{D:/FPGA/Vivaldo Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/imports/gt_ultra_example_top.xdc} rfile:../../../imports/gt_ultra_example_top.xdc id:5} [current_design]
current_instance example_wrapper_inst/gt_ultra_inst/inst
set_property src_info {type:SCOPED_XDC file:1 line:57 export:INPUT save:INPUT read:READ} [current_design]
set_property LOC GTHE4_CHANNEL_X0Y6 [get_cells -hierarchical -filter {NAME =~ *gen_channel_container[1].*gen_gthe4_channel_inst[0].GTHE4_CHANNEL_PRIM_INST}]
current_instance
set_property src_info {type:SCOPED_XDC file:1 line:66 export:INPUT save:INPUT read:READ} [current_design]
set_case_analysis 1 [get_pins {example_wrapper_inst/gt_ultra_inst/inst/gen_gtwizard_gthe4_top.gt_ultra_gtwizard_gthe4_inst/gen_gtwizard_gthe4.gen_pwrgood_delay_inst[0].delay_powergood_inst/gen_powergood_delay.pwr_on_fsm_reg/Q}]
current_instance dut_full_cpri/clk_wiz_0/inst
set_property src_info {type:SCOPED_XDC file:2 line:57 export:INPUT save:INPUT read:READ} [current_design]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.081
current_instance
current_instance dut_full_cpri/clk_wiz_1/inst
set_property src_info {type:SCOPED_XDC file:3 line:57 export:INPUT save:INPUT read:READ} [current_design]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.081
current_instance
current_instance clk_wiz_100mhz/inst
set_property src_info {type:SCOPED_XDC file:4 line:57 export:INPUT save:INPUT read:READ} [current_design]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.400
current_instance
set_property src_info {type:XDC file:5 line:56 export:INPUT save:INPUT read:READ} [current_design]
set_property package_pin Y5 [get_ports mgtrefclk0_x0y1_n]
set_property src_info {type:XDC file:5 line:57 export:INPUT save:INPUT read:READ} [current_design]
set_property package_pin Y6 [get_ports mgtrefclk0_x0y1_p]
set_property src_info {type:XDC file:5 line:65 export:INPUT save:INPUT read:READ} [current_design]
set_property PACKAGE_PIN C3 [get_ports clock_25mhz]
set_property src_info {type:XDC file:5 line:69 export:INPUT save:INPUT read:READ} [current_design]
set_property PACKAGE_PIN Y10 [get_ports sfp_tx_disable_o]
