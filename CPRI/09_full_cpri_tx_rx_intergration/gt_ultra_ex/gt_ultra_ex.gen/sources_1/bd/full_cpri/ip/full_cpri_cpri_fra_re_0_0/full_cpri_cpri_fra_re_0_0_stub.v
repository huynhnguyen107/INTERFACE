// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Wed Nov 11 11:07:19 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {d:/FPGA/Vivaldo
//               Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_cpri_fra_re_0_0/full_cpri_cpri_fra_re_0_0_stub.v}
// Design      : full_cpri_cpri_fra_re_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "cpri_fra_re,Vivado 2022.2" *)
module full_cpri_cpri_fra_re_0_0(clk, rst_n, rx_valid, rx_word, sync_locked, 
  rx_w_index, rx_x_index, rx_z_index, iq_valid, i0, q0, i1, q1, i2, q2, i3, q3, frame_error_count)
/* synthesis syn_black_box black_box_pad_pin="clk,rst_n,rx_valid,rx_word[127:0],sync_locked,rx_w_index[3:0],rx_x_index[7:0],rx_z_index[7:0],iq_valid,i0[15:0],q0[15:0],i1[15:0],q1[15:0],i2[15:0],q2[15:0],i3[15:0],q3[15:0],frame_error_count[31:0]" */;
  input clk;
  input rst_n;
  input rx_valid;
  input [127:0]rx_word;
  output sync_locked;
  output [3:0]rx_w_index;
  output [7:0]rx_x_index;
  output [7:0]rx_z_index;
  output iq_valid;
  output [15:0]i0;
  output [15:0]q0;
  output [15:0]i1;
  output [15:0]q1;
  output [15:0]i2;
  output [15:0]q2;
  output [15:0]i3;
  output [15:0]q3;
  output [31:0]frame_error_count;
endmodule
