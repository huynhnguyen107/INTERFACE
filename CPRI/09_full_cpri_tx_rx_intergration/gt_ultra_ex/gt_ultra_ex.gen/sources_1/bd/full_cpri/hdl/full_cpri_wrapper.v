//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Thu Nov 26 12:07:55 2026
//Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
//Command     : generate_target full_cpri_wrapper.bd
//Design      : full_cpri_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module full_cpri_wrapper
   (clk_12288_rx,
    clk_12288_tx,
    data_in,
    data_out,
    data_valid_in,
    data_valid_out,
    gtx_rx_ready,
    rst_n);
  input clk_12288_rx;
  input clk_12288_tx;
  input [79:0]data_in;
  output [79:0]data_out;
  input data_valid_in;
  output data_valid_out;
  input gtx_rx_ready;
  input rst_n;

  wire clk_12288_rx;
  wire clk_12288_tx;
  wire [79:0]data_in;
  wire [79:0]data_out;
  wire data_valid_in;
  wire data_valid_out;
  wire gtx_rx_ready;
  wire rst_n;

  full_cpri full_cpri_i
       (.clk_12288_rx(clk_12288_rx),
        .clk_12288_tx(clk_12288_tx),
        .data_in(data_in),
        .data_out(data_out),
        .data_valid_in(data_valid_in),
        .data_valid_out(data_valid_out),
        .gtx_rx_ready(gtx_rx_ready),
        .rst_n(rst_n));
endmodule
