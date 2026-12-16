//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Wed Dec 16 11:41:47 2026
//Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
//Command     : generate_target full_ecpri.bd
//Design      : full_ecpri
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "full_ecpri,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=full_ecpri,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=5,numReposBlks=5,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=5,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "full_ecpri.hwdef" *) 
module full_ecpri
   (clk,
    error_count,
    rst_n,
    sample_count,
    start);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK, CLK_DOMAIN full_ecpri_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk;
  output [31:0]error_count;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST_N RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST_N, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input rst_n;
  output [31:0]sample_count;
  input start;

  wire clk_1;
  wire [63:0]ecpri_packet_generat_0_interface_axis_TDATA;
  wire [7:0]ecpri_packet_generat_0_interface_axis_TKEEP;
  wire ecpri_packet_generat_0_interface_axis_TLAST;
  wire ecpri_packet_generat_0_interface_axis_TREADY;
  wire ecpri_packet_generat_0_interface_axis_TVALID;
  wire [15:0]ecpri_packet_parser_0_i0;
  wire [15:0]ecpri_packet_parser_0_i1;
  wire ecpri_packet_parser_0_iq_valid;
  wire [15:0]ecpri_packet_parser_0_q0;
  wire [15:0]ecpri_packet_parser_0_q1;
  wire [63:0]ethernet_decapsulati_0_m_TDATA;
  wire [7:0]ethernet_decapsulati_0_m_TKEEP;
  wire ethernet_decapsulati_0_m_TLAST;
  wire ethernet_decapsulati_0_m_TREADY;
  wire ethernet_decapsulati_0_m_TVALID;
  wire [63:0]ethernet_encapsulati_0_m_TDATA;
  wire [7:0]ethernet_encapsulati_0_m_TKEEP;
  wire ethernet_encapsulati_0_m_TLAST;
  wire ethernet_encapsulati_0_m_TREADY;
  wire ethernet_encapsulati_0_m_TVALID;
  wire [31:0]iq_data_checker_0_error_count;
  wire iq_data_checker_0_iq_ready;
  wire [31:0]iq_data_checker_0_sample_count;
  wire rst_n_1;
  wire start_1;

  assign clk_1 = clk;
  assign error_count[31:0] = iq_data_checker_0_error_count;
  assign rst_n_1 = rst_n;
  assign sample_count[31:0] = iq_data_checker_0_sample_count;
  assign start_1 = start;
  full_ecpri_ecpri_packet_generat_0_0 ecpri_packet_generat_0
       (.clk(clk_1),
        .rst_n(rst_n_1),
        .start(start_1),
        .tdata(ecpri_packet_generat_0_interface_axis_TDATA),
        .tkeep(ecpri_packet_generat_0_interface_axis_TKEEP),
        .tlast(ecpri_packet_generat_0_interface_axis_TLAST),
        .tready(ecpri_packet_generat_0_interface_axis_TREADY),
        .tvalid(ecpri_packet_generat_0_interface_axis_TVALID));
  full_ecpri_ecpri_packet_parser_0_0 ecpri_packet_parser_0
       (.clk(clk_1),
        .i0(ecpri_packet_parser_0_i0),
        .i1(ecpri_packet_parser_0_i1),
        .iq_ready(iq_data_checker_0_iq_ready),
        .iq_valid(ecpri_packet_parser_0_iq_valid),
        .q0(ecpri_packet_parser_0_q0),
        .q1(ecpri_packet_parser_0_q1),
        .rst_n(rst_n_1),
        .tdata(ethernet_decapsulati_0_m_TDATA),
        .tkeep(ethernet_decapsulati_0_m_TKEEP),
        .tlast(ethernet_decapsulati_0_m_TLAST),
        .tready(ethernet_decapsulati_0_m_TREADY),
        .tvalid(ethernet_decapsulati_0_m_TVALID));
  full_ecpri_ethernet_decapsulati_0_0 ethernet_decapsulati_0
       (.clk(clk_1),
        .m_tdata(ethernet_decapsulati_0_m_TDATA),
        .m_tkeep(ethernet_decapsulati_0_m_TKEEP),
        .m_tlast(ethernet_decapsulati_0_m_TLAST),
        .m_tready(ethernet_decapsulati_0_m_TREADY),
        .m_tvalid(ethernet_decapsulati_0_m_TVALID),
        .rst_n(rst_n_1),
        .s_tdata(ethernet_encapsulati_0_m_TDATA),
        .s_tkeep(ethernet_encapsulati_0_m_TKEEP),
        .s_tlast(ethernet_encapsulati_0_m_TLAST),
        .s_tready(ethernet_encapsulati_0_m_TREADY),
        .s_tvalid(ethernet_encapsulati_0_m_TVALID));
  full_ecpri_ethernet_encapsulati_0_0 ethernet_encapsulati_0
       (.clk(clk_1),
        .m_tdata(ethernet_encapsulati_0_m_TDATA),
        .m_tkeep(ethernet_encapsulati_0_m_TKEEP),
        .m_tlast(ethernet_encapsulati_0_m_TLAST),
        .m_tready(ethernet_encapsulati_0_m_TREADY),
        .m_tvalid(ethernet_encapsulati_0_m_TVALID),
        .rst_n(rst_n_1),
        .s_tdata(ecpri_packet_generat_0_interface_axis_TDATA),
        .s_tkeep(ecpri_packet_generat_0_interface_axis_TKEEP),
        .s_tlast(ecpri_packet_generat_0_interface_axis_TLAST),
        .s_tready(ecpri_packet_generat_0_interface_axis_TREADY),
        .s_tvalid(ecpri_packet_generat_0_interface_axis_TVALID));
  full_ecpri_iq_data_checker_0_0 iq_data_checker_0
       (.clk(clk_1),
        .error_count(iq_data_checker_0_error_count),
        .i0(ecpri_packet_parser_0_i0),
        .i1(ecpri_packet_parser_0_i1),
        .iq_ready(iq_data_checker_0_iq_ready),
        .iq_valid(ecpri_packet_parser_0_iq_valid),
        .q0(ecpri_packet_parser_0_q0),
        .q1(ecpri_packet_parser_0_q1),
        .rst_n(rst_n_1),
        .sample_count(iq_data_checker_0_sample_count));
endmodule
