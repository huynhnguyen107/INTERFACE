//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Thu Dec 17 09:31:18 2026
//Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
//Command     : generate_target full_ecpri.bd
//Design      : full_ecpri
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "full_ecpri,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=full_ecpri,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=7,numReposBlks=7,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=5,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "full_ecpri.hwdef" *) 
module full_ecpri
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_RX CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_RX, CLK_DOMAIN full_ecpri_clk_rx, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_rx;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_TX CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_TX, CLK_DOMAIN full_ecpri_clk, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_tx;
  output [31:0]error_count;
  output [63:0]m_tdata_tx;
  output [7:0]m_tkeep_tx;
  output m_tlast_tx;
  input m_tready_tx;
  output m_tvalid_tx;
  output [31:0]packet_count;
  output packet_done;
  output [31:0]packet_error_count;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST_N_RX RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST_N_RX, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input rst_n_rx;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST_N_TX RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST_N_TX, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input rst_n_tx;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.S_TDATA_RX DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.S_TDATA_RX, LAYERED_METADATA undef" *) input [63:0]s_tdata_rx;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.S_TKEEP_RX DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.S_TKEEP_RX, LAYERED_METADATA undef" *) input [7:0]s_tkeep_rx;
  input s_tlast_rx;
  output s_tready_rx;
  input s_tvalid_rx;
  output [31:0]sample_count;
  input start;

  wire clk_rx_1;
  wire clk_tx_1;
  wire ecpri_packet_generat_0_busy;
  wire [63:0]ecpri_packet_generat_0_interface_axis_TDATA;
  wire [7:0]ecpri_packet_generat_0_interface_axis_TKEEP;
  wire ecpri_packet_generat_0_interface_axis_TLAST;
  wire ecpri_packet_generat_0_interface_axis_TREADY;
  wire ecpri_packet_generat_0_interface_axis_TVALID;
  wire [15:0]ecpri_packet_parser_0_i0;
  wire [15:0]ecpri_packet_parser_0_i1;
  wire ecpri_packet_parser_0_iq_valid;
  wire [31:0]ecpri_packet_parser_0_packet_count;
  wire ecpri_packet_parser_0_packet_done;
  wire [31:0]ecpri_packet_parser_0_packet_error_count;
  wire [15:0]ecpri_packet_parser_0_q0;
  wire [15:0]ecpri_packet_parser_0_q1;
  wire [63:0]ethernet_decapsulati_0_m_TDATA;
  wire [7:0]ethernet_decapsulati_0_m_TKEEP;
  wire ethernet_decapsulati_0_m_TLAST;
  wire ethernet_decapsulati_0_m_TREADY;
  wire ethernet_decapsulati_0_m_TVALID;
  wire ethernet_decapsulati_0_s_tready;
  wire [63:0]ethernet_encapsulati_0_m_tdata;
  wire [7:0]ethernet_encapsulati_0_m_tkeep;
  wire ethernet_encapsulati_0_m_tlast;
  wire ethernet_encapsulati_0_m_tvalid;
  wire [31:0]iq_data_checker_0_error_count;
  wire iq_data_checker_0_iq_ready;
  wire [31:0]iq_data_checker_0_sample_count;
  wire m_tready_tx_1;
  wire rst_n_rx_1;
  wire rst_n_tx_1;
  wire [63:0]s_tdata_rx_1;
  wire [7:0]s_tkeep_rx_1;
  wire s_tlast_rx_1;
  wire s_tvalid_1;
  wire start_1;

  assign busy_tx = ecpri_packet_generat_0_busy;
  assign clk_rx_1 = clk_rx;
  assign clk_tx_1 = clk_tx;
  assign error_count[31:0] = iq_data_checker_0_error_count;
  assign m_tdata_tx[63:0] = ethernet_encapsulati_0_m_tdata;
  assign m_tkeep_tx[7:0] = ethernet_encapsulati_0_m_tkeep;
  assign m_tlast_tx = ethernet_encapsulati_0_m_tlast;
  assign m_tready_tx_1 = m_tready_tx;
  assign m_tvalid_tx = ethernet_encapsulati_0_m_tvalid;
  assign packet_count[31:0] = ecpri_packet_parser_0_packet_count;
  assign packet_done = ecpri_packet_parser_0_packet_done;
  assign packet_error_count[31:0] = ecpri_packet_parser_0_packet_error_count;
  assign rst_n_rx_1 = rst_n_rx;
  assign rst_n_tx_1 = rst_n_tx;
  assign s_tdata_rx_1 = s_tdata_rx[63:0];
  assign s_tkeep_rx_1 = s_tkeep_rx[7:0];
  assign s_tlast_rx_1 = s_tlast_rx;
  assign s_tready_rx = ethernet_decapsulati_0_s_tready;
  assign s_tvalid_1 = s_tvalid_rx;
  assign sample_count[31:0] = iq_data_checker_0_sample_count;
  assign start_1 = start;
  full_ecpri_ecpri_packet_generat_0_0 ecpri_packet_generat_0
       (.busy(ecpri_packet_generat_0_busy),
        .clk(clk_tx_1),
        .rst_n(rst_n_tx_1),
        .start(start_1),
        .tdata(ecpri_packet_generat_0_interface_axis_TDATA),
        .tkeep(ecpri_packet_generat_0_interface_axis_TKEEP),
        .tlast(ecpri_packet_generat_0_interface_axis_TLAST),
        .tready(ecpri_packet_generat_0_interface_axis_TREADY),
        .tvalid(ecpri_packet_generat_0_interface_axis_TVALID));
  full_ecpri_ecpri_packet_parser_0_0 ecpri_packet_parser_0
       (.clk(clk_rx_1),
        .i0(ecpri_packet_parser_0_i0),
        .i1(ecpri_packet_parser_0_i1),
        .iq_ready(iq_data_checker_0_iq_ready),
        .iq_valid(ecpri_packet_parser_0_iq_valid),
        .packet_count(ecpri_packet_parser_0_packet_count),
        .packet_done(ecpri_packet_parser_0_packet_done),
        .packet_error_count(ecpri_packet_parser_0_packet_error_count),
        .q0(ecpri_packet_parser_0_q0),
        .q1(ecpri_packet_parser_0_q1),
        .rst_n(rst_n_rx_1),
        .tdata(ethernet_decapsulati_0_m_TDATA),
        .tkeep(ethernet_decapsulati_0_m_TKEEP),
        .tlast(ethernet_decapsulati_0_m_TLAST),
        .tready(ethernet_decapsulati_0_m_TREADY),
        .tvalid(ethernet_decapsulati_0_m_TVALID));
  full_ecpri_ethernet_decapsulati_0_0 ethernet_decapsulati_0
       (.clk(clk_rx_1),
        .m_tdata(ethernet_decapsulati_0_m_TDATA),
        .m_tkeep(ethernet_decapsulati_0_m_TKEEP),
        .m_tlast(ethernet_decapsulati_0_m_TLAST),
        .m_tready(ethernet_decapsulati_0_m_TREADY),
        .m_tvalid(ethernet_decapsulati_0_m_TVALID),
        .rst_n(rst_n_rx_1),
        .s_tdata(s_tdata_rx_1),
        .s_tkeep(s_tkeep_rx_1),
        .s_tlast(s_tlast_rx_1),
        .s_tready(ethernet_decapsulati_0_s_tready),
        .s_tvalid(s_tvalid_1));
  full_ecpri_ethernet_encapsulati_0_0 ethernet_encapsulati_0
       (.clk(clk_tx_1),
        .m_tdata(ethernet_encapsulati_0_m_tdata),
        .m_tkeep(ethernet_encapsulati_0_m_tkeep),
        .m_tlast(ethernet_encapsulati_0_m_tlast),
        .m_tready(m_tready_tx_1),
        .m_tvalid(ethernet_encapsulati_0_m_tvalid),
        .rst_n(rst_n_tx_1),
        .s_tdata(ecpri_packet_generat_0_interface_axis_TDATA),
        .s_tkeep(ecpri_packet_generat_0_interface_axis_TKEEP),
        .s_tlast(ecpri_packet_generat_0_interface_axis_TLAST),
        .s_tready(ecpri_packet_generat_0_interface_axis_TREADY),
        .s_tvalid(ecpri_packet_generat_0_interface_axis_TVALID));
  full_ecpri_iq_data_checker_0_0 iq_data_checker_0
       (.clk(clk_rx_1),
        .error_count(iq_data_checker_0_error_count),
        .i0(ecpri_packet_parser_0_i0),
        .i1(ecpri_packet_parser_0_i1),
        .iq_ready(iq_data_checker_0_iq_ready),
        .iq_valid(ecpri_packet_parser_0_iq_valid),
        .q0(ecpri_packet_parser_0_q0),
        .q1(ecpri_packet_parser_0_q1),
        .rst_n(rst_n_rx_1),
        .sample_count(iq_data_checker_0_sample_count));
  full_ecpri_system_ila_0_0 system_ila_0
       (.clk(clk_tx_1),
        .probe0(ethernet_encapsulati_0_m_tdata),
        .probe1(ethernet_encapsulati_0_m_tkeep),
        .probe2(ethernet_encapsulati_0_m_tlast),
        .probe3(ethernet_encapsulati_0_m_tvalid),
        .probe4(m_tready_tx_1),
        .probe5(rst_n_tx_1),
        .probe6(ecpri_packet_generat_0_busy),
        .probe7(start_1));
  full_ecpri_system_ila_0_1 system_ila_1
       (.clk(clk_rx_1),
        .probe0(iq_data_checker_0_iq_ready),
        .probe1(iq_data_checker_0_sample_count),
        .probe10(ethernet_decapsulati_0_s_tready),
        .probe2(iq_data_checker_0_error_count),
        .probe3(ecpri_packet_parser_0_packet_done),
        .probe4(ecpri_packet_parser_0_packet_count),
        .probe5(ecpri_packet_parser_0_packet_error_count),
        .probe6(s_tdata_rx_1),
        .probe7(s_tkeep_rx_1),
        .probe8(s_tlast_rx_1),
        .probe9(s_tvalid_1));
endmodule
