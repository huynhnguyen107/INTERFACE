//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Command: generate_target bd_8e95_wrapper.bd
//Design : bd_8e95_wrapper
//Purpose: IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module bd_8e95_wrapper
   (clk,
    probe0,
    probe1,
    probe2,
    probe3);
  input clk;
  input [79:0]probe0;
  input [0:0]probe1;
  input [159:0]probe2;
  input [0:0]probe3;

  wire clk;
  wire [79:0]probe0;
  wire [0:0]probe1;
  wire [159:0]probe2;
  wire [0:0]probe3;

  bd_8e95 bd_8e95_i
       (.clk(clk),
        .probe0(probe0),
        .probe1(probe1),
        .probe2(probe2),
        .probe3(probe3));
endmodule
