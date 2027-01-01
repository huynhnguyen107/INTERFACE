// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Fri Jan  1 14:20:17 2027
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub {d:/FPGA/Vivaldo
//               Project/INTERFACE/PCIe_XDMA/06_PCIe_XDMA_MSI_User_Interrupt/Vivado/06_xdma_irq.gen/sources_1/bd/xdma_interrupt/ip/xdma_interrupt_irq_timer_0_0/xdma_interrupt_irq_timer_0_0_stub.v}
// Design      : xdma_interrupt_irq_timer_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xcku5p-ffvb676-2-i
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "irq_timer,Vivado 2022.2" *)
module xdma_interrupt_irq_timer_0_0(clk, resetn, control, status, usr_irq_ack, 
  usr_irq_req)
/* synthesis syn_black_box black_box_pad_pin="clk,resetn,control[31:0],status[31:0],usr_irq_ack[0:0],usr_irq_req[0:0]" */;
  input clk;
  input resetn;
  input [31:0]control;
  output [31:0]status;
  input [0:0]usr_irq_ack;
  output [0:0]usr_irq_req;
endmodule
