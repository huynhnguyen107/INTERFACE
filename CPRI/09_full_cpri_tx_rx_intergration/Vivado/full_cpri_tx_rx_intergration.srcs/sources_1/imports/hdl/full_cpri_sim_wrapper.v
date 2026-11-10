//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Tue Nov 10 09:23:43 2026
//Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
//Command     : generate_target full_cpri_sim_wrapper.bd
//Design      : full_cpri_sim_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module full_cpri_sim_wrapper
   (clk_12288_rx,
    clk_12288_tx,
    rst_n);
  input clk_12288_rx;
  input clk_12288_tx;
  input rst_n;

  wire clk_12288_rx;
  wire clk_12288_tx;
  wire rst_n;

  full_cpri_sim full_cpri_sim_i
       (.clk_12288_rx(clk_12288_rx),
        .clk_12288_tx(clk_12288_tx),
        .rst_n(rst_n));
endmodule
