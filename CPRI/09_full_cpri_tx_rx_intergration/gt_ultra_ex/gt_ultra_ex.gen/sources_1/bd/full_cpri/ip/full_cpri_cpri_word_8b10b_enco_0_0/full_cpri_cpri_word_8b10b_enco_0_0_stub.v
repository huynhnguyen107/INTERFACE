// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Wed Nov 11 11:05:49 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {d:/FPGA/Vivaldo
//               Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_cpri_word_8b10b_enco_0_0/full_cpri_cpri_word_8b10b_enco_0_0_stub.v}
// Design      : full_cpri_cpri_word_8b10b_enco_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "cpri_word_8b10b_encoder,Vivado 2022.2" *)
module full_cpri_cpri_word_8b10b_enco_0_0(data_in, k_char, rd_in, code_out, rd_out, k_error, 
  any_k_error)
/* synthesis syn_black_box black_box_pad_pin="data_in[127:0],k_char[15:0],rd_in,code_out[159:0],rd_out,k_error[15:0],any_k_error" */;
  input [127:0]data_in;
  input [15:0]k_char;
  input rd_in;
  output [159:0]code_out;
  output rd_out;
  output [15:0]k_error;
  output any_k_error;
endmodule
