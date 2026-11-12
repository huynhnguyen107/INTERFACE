//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Thu Nov 12 12:59:08 2026
//Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
//Command     : generate_target full_cpri_sim.bd
//Design      : full_cpri_sim
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "full_cpri_sim,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=full_cpri_sim,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=18,numReposBlks=18,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=9,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "full_cpri_sim.hwdef" *) 
module full_cpri_sim
   (clk_12288_rx,
    clk_12288_tx,
    rst_n);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_12288_RX CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_12288_RX, CLK_DOMAIN full_cpri_sim_clk_12288_rx, FREQ_HZ 122880000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_12288_rx;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_12288_TX CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_12288_TX, CLK_DOMAIN full_cpri_sim_clk_12288_tx, FREQ_HZ 122880000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_12288_tx;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST_N RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST_N, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input rst_n;

  wire clk_12288_rx_1;
  wire clk_12288_tx_1;
  wire clk_wiz_0_clk_out1;
  wire clk_wiz_1_clk_out1;
  wire [15:0]cpri_fra_gen_0_tx_k_char;
  wire cpri_fra_gen_0_tx_valid;
  wire [127:0]cpri_fra_gen_0_tx_word;
  wire cpri_rd_state_0_rd_state;
  wire cpri_rd_state_1_rd_state;
  wire [159:0]cpri_rx_80to160_0_data_out;
  wire cpri_rx_80to160_0_data_valid;
  wire [79:0]cpri_tx_160to80_0_data_out;
  wire cpri_tx_160to80_0_data_valid_out;
  wire cpri_tx_160to80_0_fifo_rd_en;
  wire [127:0]cpri_word_8b10b_deco_0_data_out;
  wire cpri_word_8b10b_deco_0_rd_out;
  wire [159:0]cpri_word_8b10b_enco_0_code_out;
  wire cpri_word_8b10b_enco_0_rd_out;
  wire [159:0]fifo_generator_0_dout;
  wire fifo_generator_0_empty;
  wire fifo_generator_0_full;
  wire fifo_generator_0_wr_rst_busy;
  wire [159:0]fifo_generator_1_dout;
  wire fifo_generator_1_empty;
  wire fifo_generator_1_prog_empty;
  wire fifo_read_ctrl_0_rd_en;
  wire rst_n_1;
  wire [0:0]util_vector_logic_0_Res;
  wire [0:0]util_vector_logic_1_Res;
  wire [0:0]util_vector_logic_3_Res;
  wire [0:0]util_vector_logic_4_Res;
  wire [0:0]util_vector_logic_5_Res;

  assign clk_12288_rx_1 = clk_12288_rx;
  assign clk_12288_tx_1 = clk_12288_tx;
  assign rst_n_1 = rst_n;
  full_cpri_sim_clk_wiz_0_0 clk_wiz_0
       (.clk_in1(clk_12288_rx_1),
        .clk_out1(clk_wiz_0_clk_out1),
        .reset(1'b0));
  full_cpri_sim_clk_wiz_1_0 clk_wiz_1
       (.clk_in1(clk_12288_tx_1),
        .clk_out1(clk_wiz_1_clk_out1),
        .reset(1'b0));
  full_cpri_sim_cpri_fra_gen_0_0 cpri_fra_gen_0
       (.clk(clk_wiz_1_clk_out1),
        .rst_n(rst_n_1),
        .tx_k_char(cpri_fra_gen_0_tx_k_char),
        .tx_ready(util_vector_logic_3_Res),
        .tx_valid(cpri_fra_gen_0_tx_valid),
        .tx_word(cpri_fra_gen_0_tx_word));
  full_cpri_sim_cpri_fra_re_0_0 cpri_fra_re_0
       (.clk(clk_wiz_0_clk_out1),
        .rst_n(rst_n_1),
        .rx_valid(fifo_read_ctrl_0_rd_en),
        .rx_word(cpri_word_8b10b_deco_0_data_out));
  full_cpri_sim_cpri_rd_state_0_0 cpri_rd_state_0
       (.advance(util_vector_logic_0_Res),
        .clk(clk_wiz_1_clk_out1),
        .rd_next(cpri_word_8b10b_enco_0_rd_out),
        .rd_state(cpri_rd_state_0_rd_state),
        .rst_n(rst_n_1));
  full_cpri_sim_cpri_rd_state_1_0 cpri_rd_state_1
       (.advance(fifo_read_ctrl_0_rd_en),
        .clk(clk_wiz_0_clk_out1),
        .rd_next(cpri_word_8b10b_deco_0_rd_out),
        .rd_state(cpri_rd_state_1_rd_state),
        .rst_n(rst_n_1));
  full_cpri_sim_cpri_rx_80to160_0_0 cpri_rx_80to160_0
       (.clk(clk_12288_rx_1),
        .data_in(cpri_tx_160to80_0_data_out),
        .data_out(cpri_rx_80to160_0_data_out),
        .data_valid(cpri_rx_80to160_0_data_valid),
        .data_valid_in(cpri_tx_160to80_0_data_valid_out),
        .rst_n(rst_n_1));
  full_cpri_sim_cpri_tx_160to80_0_0 cpri_tx_160to80_0
       (.clk(clk_12288_tx_1),
        .data_out(cpri_tx_160to80_0_data_out),
        .data_valid_out(cpri_tx_160to80_0_data_valid_out),
        .fifo_dout(fifo_generator_0_dout),
        .fifo_empty(fifo_generator_0_empty),
        .fifo_rd_en(cpri_tx_160to80_0_fifo_rd_en),
        .rst_n(rst_n_1));
  full_cpri_sim_cpri_word_8b10b_deco_0_0 cpri_word_8b10b_deco_0
       (.code_in(fifo_generator_1_dout),
        .data_out(cpri_word_8b10b_deco_0_data_out),
        .rd_in(cpri_rd_state_1_rd_state),
        .rd_out(cpri_word_8b10b_deco_0_rd_out));
  full_cpri_sim_cpri_word_8b10b_enco_0_0 cpri_word_8b10b_enco_0
       (.code_out(cpri_word_8b10b_enco_0_code_out),
        .data_in(cpri_fra_gen_0_tx_word),
        .k_char(cpri_fra_gen_0_tx_k_char),
        .rd_in(cpri_rd_state_0_rd_state),
        .rd_out(cpri_word_8b10b_enco_0_rd_out));
  full_cpri_sim_fifo_generator_0_0 fifo_generator_0
       (.din(cpri_word_8b10b_enco_0_code_out),
        .dout(fifo_generator_0_dout),
        .empty(fifo_generator_0_empty),
        .full(fifo_generator_0_full),
        .rd_clk(clk_12288_tx_1),
        .rd_en(cpri_tx_160to80_0_fifo_rd_en),
        .srst(util_vector_logic_1_Res),
        .wr_clk(clk_wiz_1_clk_out1),
        .wr_en(util_vector_logic_0_Res),
        .wr_rst_busy(fifo_generator_0_wr_rst_busy));
  full_cpri_sim_fifo_generator_1_0 fifo_generator_1
       (.din(cpri_rx_80to160_0_data_out),
        .dout(fifo_generator_1_dout),
        .empty(fifo_generator_1_empty),
        .prog_empty(fifo_generator_1_prog_empty),
        .rd_clk(clk_wiz_0_clk_out1),
        .rd_en(fifo_read_ctrl_0_rd_en),
        .srst(util_vector_logic_1_Res),
        .wr_clk(clk_12288_rx_1),
        .wr_en(cpri_rx_80to160_0_data_valid));
  full_cpri_sim_fifo_read_ctrl_0_0 fifo_read_ctrl_0
       (.clk(clk_wiz_0_clk_out1),
        .empty(fifo_generator_1_empty),
        .prog_empty(fifo_generator_1_prog_empty),
        .rd_en(fifo_read_ctrl_0_rd_en),
        .rst_n(rst_n_1));
  full_cpri_sim_util_vector_logic_0_0 util_vector_logic_0
       (.Op1(cpri_fra_gen_0_tx_valid),
        .Op2(util_vector_logic_3_Res),
        .Res(util_vector_logic_0_Res));
  full_cpri_sim_util_vector_logic_1_0 util_vector_logic_1
       (.Op1(rst_n_1),
        .Res(util_vector_logic_1_Res));
  full_cpri_sim_util_vector_logic_3_0 util_vector_logic_3
       (.Op1(util_vector_logic_4_Res),
        .Op2(util_vector_logic_5_Res),
        .Res(util_vector_logic_3_Res));
  full_cpri_sim_util_vector_logic_4_0 util_vector_logic_4
       (.Op1(fifo_generator_0_wr_rst_busy),
        .Res(util_vector_logic_4_Res));
  full_cpri_sim_util_vector_logic_5_0 util_vector_logic_5
       (.Op1(fifo_generator_0_full),
        .Res(util_vector_logic_5_Res));
endmodule
