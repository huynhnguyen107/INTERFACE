//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Wed Dec 16 11:41:47 2026
//Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
//Command     : generate_target full_ecpri_wrapper.bd
//Design      : full_ecpri_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module full_ecpri_wrapper
   (clk,
    error_count,
    rst_n,
    sample_count,
    start);
  input clk;
  output [31:0]error_count;
  input rst_n;
  output [31:0]sample_count;
  input start;

  wire clk;
  wire [31:0]error_count;
  wire rst_n;
  wire [31:0]sample_count;
  wire start;

  full_ecpri full_ecpri_i
       (.clk(clk),
        .error_count(error_count),
        .rst_n(rst_n),
        .sample_count(sample_count),
        .start(start));
endmodule
