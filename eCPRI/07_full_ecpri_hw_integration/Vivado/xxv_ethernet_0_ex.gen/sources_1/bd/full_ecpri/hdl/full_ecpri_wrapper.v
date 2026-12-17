//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Thu Dec 17 09:31:19 2026
//Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
//Command     : generate_target full_ecpri_wrapper.bd
//Design      : full_ecpri_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module full_ecpri_wrapper
   (busy_tx,
    clk_rx,
    clk_tx,
    error_count,
    m_tdata_tx,
    m_tkeep_tx,
    m_tlast_tx,
    m_tready_tx,
    m_tvalid_tx,
    packet_count,
    packet_done,
    packet_error_count,
    rst_n_rx,
    rst_n_tx,
    s_tdata_rx,
    s_tkeep_rx,
    s_tlast_rx,
    s_tready_rx,
    s_tvalid_rx,
    sample_count,
    start);
  output busy_tx;
  input clk_rx;
  input clk_tx;
  output [31:0]error_count;
  output [63:0]m_tdata_tx;
  output [7:0]m_tkeep_tx;
  output m_tlast_tx;
  input m_tready_tx;
  output m_tvalid_tx;
  output [31:0]packet_count;
  output packet_done;
  output [31:0]packet_error_count;
  input rst_n_rx;
  input rst_n_tx;
  input [63:0]s_tdata_rx;
  input [7:0]s_tkeep_rx;
  input s_tlast_rx;
  output s_tready_rx;
  input s_tvalid_rx;
  output [31:0]sample_count;
  input start;

  wire busy_tx;
  wire clk_rx;
  wire clk_tx;
  wire [31:0]error_count;
  wire [63:0]m_tdata_tx;
  wire [7:0]m_tkeep_tx;
  wire m_tlast_tx;
  wire m_tready_tx;
  wire m_tvalid_tx;
  wire [31:0]packet_count;
  wire packet_done;
  wire [31:0]packet_error_count;
  wire rst_n_rx;
  wire rst_n_tx;
  wire [63:0]s_tdata_rx;
  wire [7:0]s_tkeep_rx;
  wire s_tlast_rx;
  wire s_tready_rx;
  wire s_tvalid_rx;
  wire [31:0]sample_count;
  wire start;

  full_ecpri full_ecpri_i
       (.busy_tx(busy_tx),
        .clk_rx(clk_rx),
        .clk_tx(clk_tx),
        .error_count(error_count),
        .m_tdata_tx(m_tdata_tx),
        .m_tkeep_tx(m_tkeep_tx),
        .m_tlast_tx(m_tlast_tx),
        .m_tready_tx(m_tready_tx),
        .m_tvalid_tx(m_tvalid_tx),
        .packet_count(packet_count),
        .packet_done(packet_done),
        .packet_error_count(packet_error_count),
        .rst_n_rx(rst_n_rx),
        .rst_n_tx(rst_n_tx),
        .s_tdata_rx(s_tdata_rx),
        .s_tkeep_rx(s_tkeep_rx),
        .s_tlast_rx(s_tlast_rx),
        .s_tready_rx(s_tready_rx),
        .s_tvalid_rx(s_tvalid_rx),
        .sample_count(sample_count),
        .start(start));
endmodule
