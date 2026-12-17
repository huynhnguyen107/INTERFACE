// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Thu Dec 17 09:33:32 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {d:/FPGA/Vivaldo
//               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_ecpri_packet_parser_0_0/full_ecpri_ecpri_packet_parser_0_0_stub.v}
// Design      : full_ecpri_ecpri_packet_parser_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "ecpri_packet_parser,Vivado 2022.2" *)
module full_ecpri_ecpri_packet_parser_0_0(clk, rst_n, tdata, tkeep, tvalid, tlast, tready, 
  iq_ready, iq_valid, pc_id, seq_id, i0, q0, i1, q1, packet_done, packet_count, packet_error_count)
/* synthesis syn_black_box black_box_pad_pin="clk,rst_n,tdata[63:0],tkeep[7:0],tvalid,tlast,tready,iq_ready,iq_valid,pc_id[15:0],seq_id[15:0],i0[15:0],q0[15:0],i1[15:0],q1[15:0],packet_done,packet_count[31:0],packet_error_count[31:0]" */;
  input clk;
  input rst_n;
  input [63:0]tdata;
  input [7:0]tkeep;
  input tvalid;
  input tlast;
  output tready;
  input iq_ready;
  output iq_valid;
  output [15:0]pc_id;
  output [15:0]seq_id;
  output [15:0]i0;
  output [15:0]q0;
  output [15:0]i1;
  output [15:0]q1;
  output packet_done;
  output [31:0]packet_count;
  output [31:0]packet_error_count;
endmodule
