//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Wed Nov 11 10:24:59 2026
//Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
//Command     : generate_target full_cpri.bd
//Design      : full_cpri
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "full_cpri,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=full_cpri,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=12,numReposBlks=12,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=8,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "full_cpri.hwdef" *) 
module full_cpri
   (clk_12288_rx,
    clk_12288_tx,
    data_in,
    data_out,
    data_valid_in,
    data_valid_out,
    gtx_rx_ready,
    rst_n);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_12288_RX CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_12288_RX, CLK_DOMAIN full_cpri_clk_12288_rx, FREQ_HZ 122880000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_12288_rx;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_12288_TX CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_12288_TX, CLK_DOMAIN full_cpri_clk_12288_tx, FREQ_HZ 122880000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_12288_tx;
  input [79:0]data_in;
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.DATA_OUT DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.DATA_OUT, LAYERED_METADATA undef" *) output [79:0]data_out;
  input data_valid_in;
  output data_valid_out;
  input gtx_rx_ready;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST_N RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST_N, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input rst_n;

  wire Net;
  wire clk_12288_1;
  wire clk_12288_rx_1;
  wire clk_wiz_0_clk_out1;
  wire clk_wiz_1_clk_out1;
  wire [15:0]cpri_fra_gen_0_tx_k_char;
  wire cpri_fra_gen_0_tx_valid;
  wire [127:0]cpri_fra_gen_0_tx_word;
  wire [31:0]cpri_fra_re_0_frame_error_count;
  wire [15:0]cpri_fra_re_0_i0;
  wire [15:0]cpri_fra_re_0_i1;
  wire [15:0]cpri_fra_re_0_i2;
  wire [15:0]cpri_fra_re_0_i3;
  wire cpri_fra_re_0_iq_valid;
  wire [15:0]cpri_fra_re_0_q0;
  wire [15:0]cpri_fra_re_0_q1;
  wire [15:0]cpri_fra_re_0_q2;
  wire [15:0]cpri_fra_re_0_q3;
  wire [3:0]cpri_fra_re_0_rx_w_index;
  wire [7:0]cpri_fra_re_0_rx_x_index;
  wire [7:0]cpri_fra_re_0_rx_z_index;
  wire cpri_fra_re_0_sync_locked;
  wire cpri_rd_state_0_rd_state;
  wire cpri_rd_state_1_rd_state;
  wire [159:0]cpri_rx_80to160_0_data_out;
  wire cpri_rx_80to160_0_data_valid;
  wire [79:0]cpri_tx_160to80_0_data_out;
  wire cpri_tx_160to80_0_data_valid_out;
  wire [127:0]cpri_word_8b10b_deco_0_data_out;
  wire cpri_word_8b10b_deco_0_rd_out;
  wire [159:0]cpri_word_8b10b_enco_0_code_out;
  wire cpri_word_8b10b_enco_0_rd_out;
  wire [79:0]data_in_1;
  wire data_valid_in_1;
  wire rst_n_1;
  wire [0:0]util_vector_logic_0_Res;

  assign Net = gtx_rx_ready;
  assign clk_12288_1 = clk_12288_rx;
  assign clk_12288_rx_1 = clk_12288_tx;
  assign data_in_1 = data_in[79:0];
  assign data_out[79:0] = cpri_tx_160to80_0_data_out;
  assign data_valid_in_1 = data_valid_in;
  assign data_valid_out = cpri_tx_160to80_0_data_valid_out;
  assign rst_n_1 = rst_n;
  full_cpri_clk_wiz_0_0 clk_wiz_0
       (.clk_in1(clk_12288_1),
        .clk_out1(clk_wiz_0_clk_out1));
  full_cpri_clk_wiz_1_0 clk_wiz_1
       (.clk_in1(clk_12288_rx_1),
        .clk_out1(clk_wiz_1_clk_out1));
  full_cpri_cpri_fra_gen_0_0 cpri_fra_gen_0
       (.clk(clk_wiz_1_clk_out1),
        .rst_n(rst_n_1),
        .tx_k_char(cpri_fra_gen_0_tx_k_char),
        .tx_ready(Net),
        .tx_valid(cpri_fra_gen_0_tx_valid),
        .tx_word(cpri_fra_gen_0_tx_word));
  full_cpri_cpri_fra_re_0_0 cpri_fra_re_0
       (.clk(clk_wiz_0_clk_out1),
        .frame_error_count(cpri_fra_re_0_frame_error_count),
        .i0(cpri_fra_re_0_i0),
        .i1(cpri_fra_re_0_i1),
        .i2(cpri_fra_re_0_i2),
        .i3(cpri_fra_re_0_i3),
        .iq_valid(cpri_fra_re_0_iq_valid),
        .q0(cpri_fra_re_0_q0),
        .q1(cpri_fra_re_0_q1),
        .q2(cpri_fra_re_0_q2),
        .q3(cpri_fra_re_0_q3),
        .rst_n(rst_n_1),
        .rx_valid(cpri_rx_80to160_0_data_valid),
        .rx_w_index(cpri_fra_re_0_rx_w_index),
        .rx_word(cpri_word_8b10b_deco_0_data_out),
        .rx_x_index(cpri_fra_re_0_rx_x_index),
        .rx_z_index(cpri_fra_re_0_rx_z_index),
        .sync_locked(cpri_fra_re_0_sync_locked));
  full_cpri_cpri_rd_state_0_0 cpri_rd_state_0
       (.advance(util_vector_logic_0_Res),
        .clk(clk_wiz_0_clk_out1),
        .rd_next(cpri_word_8b10b_enco_0_rd_out),
        .rd_state(cpri_rd_state_0_rd_state),
        .rst_n(rst_n_1));
  full_cpri_cpri_rd_state_1_0 cpri_rd_state_1
       (.advance(cpri_rx_80to160_0_data_valid),
        .clk(clk_wiz_0_clk_out1),
        .rd_next(cpri_word_8b10b_deco_0_rd_out),
        .rd_state(cpri_rd_state_1_rd_state),
        .rst_n(rst_n_1));
  full_cpri_cpri_rx_80to160_0_0 cpri_rx_80to160_0
       (.clk_160(clk_wiz_0_clk_out1),
        .clk_80(clk_12288_1),
        .data_in(data_in_1),
        .data_out(cpri_rx_80to160_0_data_out),
        .data_valid(cpri_rx_80to160_0_data_valid),
        .data_valid_in(data_valid_in_1),
        .rst_n(rst_n_1));
  full_cpri_cpri_tx_160to80_0_0 cpri_tx_160to80_0
       (.clk_160(clk_wiz_1_clk_out1),
        .clk_80(clk_12288_rx_1),
        .data_in(cpri_word_8b10b_enco_0_code_out),
        .data_out(cpri_tx_160to80_0_data_out),
        .data_valid(cpri_fra_gen_0_tx_valid),
        .data_valid_out(cpri_tx_160to80_0_data_valid_out),
        .rst_n(rst_n_1));
  full_cpri_cpri_word_8b10b_deco_0_0 cpri_word_8b10b_deco_0
       (.code_in(cpri_rx_80to160_0_data_out),
        .data_out(cpri_word_8b10b_deco_0_data_out),
        .rd_in(cpri_rd_state_1_rd_state),
        .rd_out(cpri_word_8b10b_deco_0_rd_out));
  full_cpri_cpri_word_8b10b_enco_0_0 cpri_word_8b10b_enco_0
       (.code_out(cpri_word_8b10b_enco_0_code_out),
        .data_in(cpri_fra_gen_0_tx_word),
        .k_char(cpri_fra_gen_0_tx_k_char),
        .rd_in(cpri_rd_state_0_rd_state),
        .rd_out(cpri_word_8b10b_enco_0_rd_out));
  full_cpri_system_ila_0_0 system_ila_0
       (.clk(clk_wiz_0_clk_out1),
        .probe0(cpri_fra_re_0_sync_locked),
        .probe1(cpri_fra_re_0_rx_w_index),
        .probe10(cpri_fra_re_0_q2),
        .probe11(cpri_fra_re_0_i3),
        .probe12(cpri_fra_re_0_q3),
        .probe13(cpri_fra_re_0_frame_error_count),
        .probe2(cpri_fra_re_0_rx_x_index),
        .probe3(cpri_fra_re_0_rx_z_index),
        .probe4(cpri_fra_re_0_iq_valid),
        .probe5(cpri_fra_re_0_i0),
        .probe6(cpri_fra_re_0_q0),
        .probe7(cpri_fra_re_0_i1),
        .probe8(cpri_fra_re_0_q1),
        .probe9(cpri_fra_re_0_i2));
  full_cpri_util_vector_logic_0_0 util_vector_logic_0
       (.Op1(cpri_fra_gen_0_tx_valid),
        .Op2(Net),
        .Res(util_vector_logic_0_Res));
endmodule
