// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Thu Dec 17 09:33:32 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {d:/FPGA/Vivaldo
//               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_ethernet_decapsulati_0_0/full_ecpri_ethernet_decapsulati_0_0_stub.v}
// Design      : full_ecpri_ethernet_decapsulati_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "ethernet_decapsulation,Vivado 2022.2" *)
module full_ecpri_ethernet_decapsulati_0_0(clk, rst_n, s_tdata, s_tkeep, s_tvalid, s_tlast, 
  s_tready, m_tdata, m_tkeep, m_tvalid, m_tlast, m_tready, packet_count, error_count)
/* synthesis syn_black_box black_box_pad_pin="clk,rst_n,s_tdata[63:0],s_tkeep[7:0],s_tvalid,s_tlast,s_tready,m_tdata[63:0],m_tkeep[7:0],m_tvalid,m_tlast,m_tready,packet_count[31:0],error_count[31:0]" */;
  input clk;
  input rst_n;
  input [63:0]s_tdata;
  input [7:0]s_tkeep;
  input s_tvalid;
  input s_tlast;
  output s_tready;
  output [63:0]m_tdata;
  output [7:0]m_tkeep;
  output m_tvalid;
  output m_tlast;
  input m_tready;
  output [31:0]packet_count;
  output [31:0]error_count;
endmodule
