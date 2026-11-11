// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Wed Nov 11 11:07:15 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ full_cpri_cpri_rx_80to160_0_0_stub.v
// Design      : full_cpri_cpri_rx_80to160_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "cpri_rx_80to160,Vivado 2022.2" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(clk_80, clk_160, rst_n, data_in, data_valid_in, 
  data_out, data_valid)
/* synthesis syn_black_box black_box_pad_pin="clk_80,clk_160,rst_n,data_in[79:0],data_valid_in,data_out[159:0],data_valid" */;
  input clk_80;
  input clk_160;
  input rst_n;
  input [79:0]data_in;
  input data_valid_in;
  output [159:0]data_out;
  output data_valid;
endmodule
