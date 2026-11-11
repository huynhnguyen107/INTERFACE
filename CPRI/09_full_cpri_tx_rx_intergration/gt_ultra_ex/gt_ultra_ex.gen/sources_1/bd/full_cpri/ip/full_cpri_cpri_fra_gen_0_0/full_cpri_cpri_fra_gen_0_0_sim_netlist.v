// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Wed Nov 11 11:05:40 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {d:/FPGA/Vivaldo
//               Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_cpri_fra_gen_0_0/full_cpri_cpri_fra_gen_0_0_sim_netlist.v}
// Design      : full_cpri_cpri_fra_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "full_cpri_cpri_fra_gen_0_0,cpri_fra_gen,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "cpri_fra_gen,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module full_cpri_cpri_fra_gen_0_0
   (clk,
    rst_n,
    tx_ready,
    tx_valid,
    tx_word,
    tx_k_char,
    w_index,
    x_index,
    z_index,
    control_word);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 61440000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_cpri_clk_wiz_1_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  input tx_ready;
  output tx_valid;
  output [127:0]tx_word;
  output [15:0]tx_k_char;
  output [3:0]w_index;
  output [7:0]x_index;
  output [7:0]z_index;
  output control_word;

  wire \<const0> ;
  wire clk;
  wire control_word;
  wire rst_n;
  wire [15:15]\^tx_k_char ;
  wire tx_ready;
  wire tx_valid;
  wire [127:50]\^tx_word ;
  wire [3:0]w_index;
  wire [7:0]x_index;
  wire [7:0]z_index;

  assign tx_k_char[15] = \^tx_k_char [15];
  assign tx_k_char[14] = \<const0> ;
  assign tx_k_char[13] = \<const0> ;
  assign tx_k_char[12] = \<const0> ;
  assign tx_k_char[11] = \<const0> ;
  assign tx_k_char[10] = \<const0> ;
  assign tx_k_char[9] = \<const0> ;
  assign tx_k_char[8] = \<const0> ;
  assign tx_k_char[7] = \<const0> ;
  assign tx_k_char[6] = \<const0> ;
  assign tx_k_char[5] = \<const0> ;
  assign tx_k_char[4] = \<const0> ;
  assign tx_k_char[3] = \<const0> ;
  assign tx_k_char[2] = \<const0> ;
  assign tx_k_char[1] = \<const0> ;
  assign tx_k_char[0] = \<const0> ;
  assign tx_word[127:97] = \^tx_word [127:97];
  assign tx_word[96] = \^tx_word [97];
  assign tx_word[95:90] = \^tx_word [95:90];
  assign tx_word[89:88] = \^tx_word [121:120];
  assign tx_word[87:82] = \^tx_word [55:50];
  assign tx_word[81] = \<const0> ;
  assign tx_word[80] = \^tx_word [97];
  assign tx_word[79:72] = \^tx_word [79:72];
  assign tx_word[71:65] = \^tx_word [103:97];
  assign tx_word[64] = \<const0> ;
  assign tx_word[63:58] = \^tx_word [95:90];
  assign tx_word[57:56] = \^tx_word [121:120];
  assign tx_word[55:50] = \^tx_word [55:50];
  assign tx_word[49] = \^tx_word [97];
  assign tx_word[48] = \<const0> ;
  assign tx_word[47:40] = \^tx_word [79:72];
  assign tx_word[39:34] = \^tx_word [103:98];
  assign tx_word[33] = \<const0> ;
  assign tx_word[32] = \^tx_word [97];
  assign tx_word[31:26] = \^tx_word [95:90];
  assign tx_word[25:24] = \^tx_word [121:120];
  assign tx_word[23:18] = \^tx_word [55:50];
  assign tx_word[17] = \^tx_word [97];
  assign tx_word[16] = \^tx_word [97];
  assign tx_word[15:8] = \^tx_word [79:72];
  assign tx_word[7:2] = \^tx_word [103:98];
  assign tx_word[1] = \<const0> ;
  assign tx_word[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  full_cpri_cpri_fra_gen_0_0_cpri_fra_gen inst
       (.Q(x_index),
        .clk(clk),
        .rst_n(rst_n),
        .tx_k_char(\^tx_k_char ),
        .tx_ready(tx_ready),
        .tx_valid(tx_valid),
        .tx_word({\^tx_word [127:97],\^tx_word [95:90],\^tx_word [55:50],\^tx_word [79:72]}),
        .\w_index_reg[1]_0 (control_word),
        .\w_index_reg[3]_0 (w_index),
        .\z_index_reg[7]_0 (z_index));
endmodule

(* ORIG_REF_NAME = "cpri_fra_gen" *) 
module full_cpri_cpri_fra_gen_0_0_cpri_fra_gen
   (Q,
    tx_word,
    \w_index_reg[3]_0 ,
    \z_index_reg[7]_0 ,
    tx_valid,
    \w_index_reg[1]_0 ,
    tx_k_char,
    clk,
    tx_ready,
    rst_n);
  output [7:0]Q;
  output [50:0]tx_word;
  output [3:0]\w_index_reg[3]_0 ;
  output [7:0]\z_index_reg[7]_0 ;
  output tx_valid;
  output \w_index_reg[1]_0 ;
  output [0:0]tx_k_char;
  input clk;
  input tx_ready;
  input rst_n;

  wire [7:0]Q;
  wire clk;
  wire [15:2]p_0_in;
  wire [114:114]p_0_out;
  wire rst_n;
  wire sample_counter;
  wire sample_counter0_carry__0_n_2;
  wire sample_counter0_carry__0_n_3;
  wire sample_counter0_carry__0_n_4;
  wire sample_counter0_carry__0_n_5;
  wire sample_counter0_carry__0_n_6;
  wire sample_counter0_carry__0_n_7;
  wire sample_counter0_carry_n_0;
  wire sample_counter0_carry_n_1;
  wire sample_counter0_carry_n_2;
  wire sample_counter0_carry_n_3;
  wire sample_counter0_carry_n_4;
  wire sample_counter0_carry_n_5;
  wire sample_counter0_carry_n_6;
  wire sample_counter0_carry_n_7;
  wire [15:2]sample_counter_reg;
  wire [0:0]tx_k_char;
  wire tx_ready;
  wire tx_valid;
  wire tx_valid_i_1_n_0;
  wire [50:0]tx_word;
  wire \tx_word[127]_INST_0_i_1_n_0 ;
  wire \w_index[0]_i_1_n_0 ;
  wire \w_index[1]_i_1_n_0 ;
  wire \w_index[2]_i_1_n_0 ;
  wire \w_index[3]_i_1_n_0 ;
  wire \w_index[3]_i_2_n_0 ;
  wire \w_index_reg[1]_0 ;
  wire [3:0]\w_index_reg[3]_0 ;
  wire [7:0]x_index;
  wire \x_index[6]_i_1_n_0 ;
  wire \x_index[7]_i_1_n_0 ;
  wire \x_index[7]_i_3_n_0 ;
  wire [7:0]z_index;
  wire \z_index[3]_i_1_n_0 ;
  wire \z_index[4]_i_2_n_0 ;
  wire \z_index[4]_i_3_n_0 ;
  wire \z_index[5]_i_1_n_0 ;
  wire \z_index[7]_i_1_n_0 ;
  wire \z_index[7]_i_3_n_0 ;
  wire \z_index[7]_i_4_n_0 ;
  wire [7:0]\z_index_reg[7]_0 ;
  wire [0:0]NLW_sample_counter0_carry_O_UNCONNECTED;
  wire [7:6]NLW_sample_counter0_carry__0_CO_UNCONNECTED;
  wire [7:7]NLW_sample_counter0_carry__0_O_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    control_word_INST_0
       (.I0(\w_index_reg[3]_0 [1]),
        .I1(\w_index_reg[3]_0 [0]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [3]),
        .O(\w_index_reg[1]_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 sample_counter0_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({sample_counter0_carry_n_0,sample_counter0_carry_n_1,sample_counter0_carry_n_2,sample_counter0_carry_n_3,sample_counter0_carry_n_4,sample_counter0_carry_n_5,sample_counter0_carry_n_6,sample_counter0_carry_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,sample_counter_reg[2],1'b0}),
        .O({p_0_in[8:2],NLW_sample_counter0_carry_O_UNCONNECTED[0]}),
        .S({sample_counter_reg[8:3],p_0_out,1'b0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 sample_counter0_carry__0
       (.CI(sample_counter0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_sample_counter0_carry__0_CO_UNCONNECTED[7:6],sample_counter0_carry__0_n_2,sample_counter0_carry__0_n_3,sample_counter0_carry__0_n_4,sample_counter0_carry__0_n_5,sample_counter0_carry__0_n_6,sample_counter0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_sample_counter0_carry__0_O_UNCONNECTED[7],p_0_in[15:9]}),
        .S({1'b0,sample_counter_reg[15:9]}));
  LUT1 #(
    .INIT(2'h1)) 
    sample_counter0_carry_i_1
       (.I0(sample_counter_reg[2]),
        .O(p_0_out));
  LUT6 #(
    .INIT(64'h8888888888888880)) 
    \sample_counter[15]_i_1 
       (.I0(tx_valid),
        .I1(tx_ready),
        .I2(\w_index_reg[3]_0 [3]),
        .I3(\w_index_reg[3]_0 [2]),
        .I4(\w_index_reg[3]_0 [0]),
        .I5(\w_index_reg[3]_0 [1]),
        .O(sample_counter));
  FDCE \sample_counter_reg[10] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[10]),
        .Q(sample_counter_reg[10]));
  FDCE \sample_counter_reg[11] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[11]),
        .Q(sample_counter_reg[11]));
  FDCE \sample_counter_reg[12] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[12]),
        .Q(sample_counter_reg[12]));
  FDCE \sample_counter_reg[13] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[13]),
        .Q(sample_counter_reg[13]));
  FDCE \sample_counter_reg[14] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[14]),
        .Q(sample_counter_reg[14]));
  FDCE \sample_counter_reg[15] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[15]),
        .Q(sample_counter_reg[15]));
  FDCE \sample_counter_reg[2] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[2]),
        .Q(sample_counter_reg[2]));
  FDCE \sample_counter_reg[3] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[3]),
        .Q(sample_counter_reg[3]));
  FDCE \sample_counter_reg[4] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[4]),
        .Q(sample_counter_reg[4]));
  FDCE \sample_counter_reg[5] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[5]),
        .Q(sample_counter_reg[5]));
  FDCE \sample_counter_reg[6] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[6]),
        .Q(sample_counter_reg[6]));
  FDCE \sample_counter_reg[7] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[7]),
        .Q(sample_counter_reg[7]));
  FDCE \sample_counter_reg[8] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[8]),
        .Q(sample_counter_reg[8]));
  FDCE \sample_counter_reg[9] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(tx_valid_i_1_n_0),
        .D(p_0_in[9]),
        .Q(sample_counter_reg[9]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \tx_k_char[15]_INST_0 
       (.I0(\tx_word[127]_INST_0_i_1_n_0 ),
        .I1(\w_index_reg[1]_0 ),
        .I2(Q[7]),
        .I3(Q[6]),
        .O(tx_k_char));
  LUT1 #(
    .INIT(2'h1)) 
    tx_valid_i_1
       (.I0(rst_n),
        .O(tx_valid_i_1_n_0));
  FDCE tx_valid_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(tx_valid_i_1_n_0),
        .D(1'b1),
        .Q(tx_valid));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \tx_word[104]_INST_0 
       (.I0(\z_index_reg[7]_0 [0]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(\w_index_reg[1]_0 ),
        .I3(sample_counter_reg[8]),
        .O(tx_word[27]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \tx_word[105]_INST_0 
       (.I0(\z_index_reg[7]_0 [1]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(\w_index_reg[1]_0 ),
        .I3(sample_counter_reg[9]),
        .O(tx_word[28]));
  LUT4 #(
    .INIT(16'h8F80)) 
    \tx_word[106]_INST_0 
       (.I0(\z_index_reg[7]_0 [2]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(\w_index_reg[1]_0 ),
        .I3(sample_counter_reg[10]),
        .O(tx_word[29]));
  LUT4 #(
    .INIT(16'h8F80)) 
    \tx_word[107]_INST_0 
       (.I0(\z_index_reg[7]_0 [3]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(\w_index_reg[1]_0 ),
        .I3(sample_counter_reg[11]),
        .O(tx_word[30]));
  LUT4 #(
    .INIT(16'h8F80)) 
    \tx_word[108]_INST_0 
       (.I0(\z_index_reg[7]_0 [4]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(\w_index_reg[1]_0 ),
        .I3(sample_counter_reg[12]),
        .O(tx_word[31]));
  LUT4 #(
    .INIT(16'h8F80)) 
    \tx_word[109]_INST_0 
       (.I0(\z_index_reg[7]_0 [5]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(\w_index_reg[1]_0 ),
        .I3(sample_counter_reg[13]),
        .O(tx_word[32]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[10]_INST_0 
       (.I0(sample_counter_reg[10]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[2]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h8F80)) 
    \tx_word[110]_INST_0 
       (.I0(\z_index_reg[7]_0 [6]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(\w_index_reg[1]_0 ),
        .I3(sample_counter_reg[14]),
        .O(tx_word[33]));
  LUT4 #(
    .INIT(16'h8F80)) 
    \tx_word[111]_INST_0 
       (.I0(\z_index_reg[7]_0 [7]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(\w_index_reg[1]_0 ),
        .I3(sample_counter_reg[15]),
        .O(tx_word[34]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'hA0E0)) 
    \tx_word[112]_INST_0 
       (.I0(Q[0]),
        .I1(\z_index_reg[7]_0 [0]),
        .I2(\w_index_reg[1]_0 ),
        .I3(\tx_word[127]_INST_0_i_1_n_0 ),
        .O(tx_word[35]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'hA0E0)) 
    \tx_word[113]_INST_0 
       (.I0(Q[1]),
        .I1(\z_index_reg[7]_0 [1]),
        .I2(\w_index_reg[1]_0 ),
        .I3(\tx_word[127]_INST_0_i_1_n_0 ),
        .O(tx_word[36]));
  LUT5 #(
    .INIT(32'hFF0F220F)) 
    \tx_word[114]_INST_0 
       (.I0(\z_index_reg[7]_0 [2]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(sample_counter_reg[2]),
        .I3(\w_index_reg[1]_0 ),
        .I4(Q[2]),
        .O(tx_word[37]));
  LUT5 #(
    .INIT(32'hFF0F220F)) 
    \tx_word[115]_INST_0 
       (.I0(\z_index_reg[7]_0 [3]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(sample_counter_reg[3]),
        .I3(\w_index_reg[1]_0 ),
        .I4(Q[3]),
        .O(tx_word[38]));
  LUT5 #(
    .INIT(32'hFF0F220F)) 
    \tx_word[116]_INST_0 
       (.I0(\z_index_reg[7]_0 [4]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(sample_counter_reg[4]),
        .I3(\w_index_reg[1]_0 ),
        .I4(Q[4]),
        .O(tx_word[39]));
  LUT5 #(
    .INIT(32'hFF0F220F)) 
    \tx_word[117]_INST_0 
       (.I0(\z_index_reg[7]_0 [5]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(sample_counter_reg[5]),
        .I3(\w_index_reg[1]_0 ),
        .I4(Q[5]),
        .O(tx_word[40]));
  LUT5 #(
    .INIT(32'hB800B8FF)) 
    \tx_word[118]_INST_0 
       (.I0(Q[6]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(\z_index_reg[7]_0 [6]),
        .I3(\w_index_reg[1]_0 ),
        .I4(sample_counter_reg[6]),
        .O(tx_word[41]));
  LUT5 #(
    .INIT(32'hB800B8FF)) 
    \tx_word[119]_INST_0 
       (.I0(Q[7]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(\z_index_reg[7]_0 [7]),
        .I3(\w_index_reg[1]_0 ),
        .I4(sample_counter_reg[7]),
        .O(tx_word[42]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[11]_INST_0 
       (.I0(sample_counter_reg[11]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[3]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h101F)) 
    \tx_word[122]_INST_0 
       (.I0(\tx_word[127]_INST_0_i_1_n_0 ),
        .I1(Q[7]),
        .I2(\w_index_reg[1]_0 ),
        .I3(sample_counter_reg[10]),
        .O(tx_word[45]));
  LUT5 #(
    .INIT(32'h010001FF)) 
    \tx_word[123]_INST_0 
       (.I0(Q[6]),
        .I1(Q[7]),
        .I2(\tx_word[127]_INST_0_i_1_n_0 ),
        .I3(\w_index_reg[1]_0 ),
        .I4(sample_counter_reg[11]),
        .O(tx_word[46]));
  LUT5 #(
    .INIT(32'h00550355)) 
    \tx_word[124]_INST_0 
       (.I0(sample_counter_reg[12]),
        .I1(Q[6]),
        .I2(Q[7]),
        .I3(\w_index_reg[1]_0 ),
        .I4(\tx_word[127]_INST_0_i_1_n_0 ),
        .O(tx_word[47]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h101F)) 
    \tx_word[125]_INST_0 
       (.I0(\tx_word[127]_INST_0_i_1_n_0 ),
        .I1(Q[7]),
        .I2(\w_index_reg[1]_0 ),
        .I3(sample_counter_reg[13]),
        .O(tx_word[48]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h3505)) 
    \tx_word[126]_INST_0 
       (.I0(sample_counter_reg[14]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(\w_index_reg[1]_0 ),
        .I3(Q[6]),
        .O(tx_word[49]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h35350535)) 
    \tx_word[127]_INST_0 
       (.I0(sample_counter_reg[15]),
        .I1(\tx_word[127]_INST_0_i_1_n_0 ),
        .I2(\w_index_reg[1]_0 ),
        .I3(Q[6]),
        .I4(Q[7]),
        .O(tx_word[50]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \tx_word[127]_INST_0_i_1 
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[5]),
        .I5(Q[4]),
        .O(\tx_word[127]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[12]_INST_0 
       (.I0(sample_counter_reg[12]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[4]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[13]_INST_0 
       (.I0(sample_counter_reg[13]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[5]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[14]_INST_0 
       (.I0(sample_counter_reg[14]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[6]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[15]_INST_0 
       (.I0(sample_counter_reg[15]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[7]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \tx_word[16]_INST_0 
       (.I0(\w_index_reg[3]_0 [3]),
        .I1(\w_index_reg[3]_0 [2]),
        .I2(\w_index_reg[3]_0 [0]),
        .I3(\w_index_reg[3]_0 [1]),
        .O(tx_word[20]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[18]_INST_0 
       (.I0(sample_counter_reg[2]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[8]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[19]_INST_0 
       (.I0(sample_counter_reg[3]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[9]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[20]_INST_0 
       (.I0(sample_counter_reg[4]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[10]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[21]_INST_0 
       (.I0(sample_counter_reg[5]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[11]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[22]_INST_0 
       (.I0(sample_counter_reg[6]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[12]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[23]_INST_0 
       (.I0(sample_counter_reg[7]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[13]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[24]_INST_0 
       (.I0(sample_counter_reg[8]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[43]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[25]_INST_0 
       (.I0(sample_counter_reg[9]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[44]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[26]_INST_0 
       (.I0(sample_counter_reg[10]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[14]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[27]_INST_0 
       (.I0(sample_counter_reg[11]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[15]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[28]_INST_0 
       (.I0(sample_counter_reg[12]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[16]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[29]_INST_0 
       (.I0(sample_counter_reg[13]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[17]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[2]_INST_0 
       (.I0(sample_counter_reg[2]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[21]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[30]_INST_0 
       (.I0(sample_counter_reg[14]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[18]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h55555554)) 
    \tx_word[31]_INST_0 
       (.I0(sample_counter_reg[15]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[19]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[3]_INST_0 
       (.I0(sample_counter_reg[3]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[22]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[4]_INST_0 
       (.I0(sample_counter_reg[4]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[23]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[5]_INST_0 
       (.I0(sample_counter_reg[5]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[24]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[6]_INST_0 
       (.I0(sample_counter_reg[6]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[25]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[7]_INST_0 
       (.I0(sample_counter_reg[7]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[26]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[8]_INST_0 
       (.I0(sample_counter_reg[8]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[0]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tx_word[9]_INST_0 
       (.I0(sample_counter_reg[9]),
        .I1(\w_index_reg[3]_0 [3]),
        .I2(\w_index_reg[3]_0 [2]),
        .I3(\w_index_reg[3]_0 [0]),
        .I4(\w_index_reg[3]_0 [1]),
        .O(tx_word[1]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \w_index[0]_i_1 
       (.I0(\w_index_reg[3]_0 [0]),
        .O(\w_index[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \w_index[1]_i_1 
       (.I0(\w_index_reg[3]_0 [0]),
        .I1(\w_index_reg[3]_0 [1]),
        .O(\w_index[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \w_index[2]_i_1 
       (.I0(\w_index_reg[3]_0 [2]),
        .I1(\w_index_reg[3]_0 [0]),
        .I2(\w_index_reg[3]_0 [1]),
        .O(\w_index[2]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \w_index[3]_i_1 
       (.I0(tx_ready),
        .I1(tx_valid),
        .O(\w_index[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \w_index[3]_i_2 
       (.I0(\w_index_reg[3]_0 [3]),
        .I1(\w_index_reg[3]_0 [1]),
        .I2(\w_index_reg[3]_0 [0]),
        .I3(\w_index_reg[3]_0 [2]),
        .O(\w_index[3]_i_2_n_0 ));
  FDCE \w_index_reg[0] 
       (.C(clk),
        .CE(\w_index[3]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(\w_index[0]_i_1_n_0 ),
        .Q(\w_index_reg[3]_0 [0]));
  FDCE \w_index_reg[1] 
       (.C(clk),
        .CE(\w_index[3]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(\w_index[1]_i_1_n_0 ),
        .Q(\w_index_reg[3]_0 [1]));
  FDCE \w_index_reg[2] 
       (.C(clk),
        .CE(\w_index[3]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(\w_index[2]_i_1_n_0 ),
        .Q(\w_index_reg[3]_0 [2]));
  FDCE \w_index_reg[3] 
       (.C(clk),
        .CE(\w_index[3]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(\w_index[3]_i_2_n_0 ),
        .Q(\w_index_reg[3]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \x_index[0]_i_1 
       (.I0(Q[0]),
        .O(x_index[0]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \x_index[1]_i_1 
       (.I0(Q[0]),
        .I1(Q[1]),
        .O(x_index[1]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \x_index[2]_i_1 
       (.I0(Q[2]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(x_index[2]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \x_index[3]_i_1 
       (.I0(Q[3]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(Q[2]),
        .O(x_index[3]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \x_index[4]_i_1 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[3]),
        .O(x_index[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \x_index[5]_i_1 
       (.I0(Q[5]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[3]),
        .I5(Q[4]),
        .O(x_index[5]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \x_index[6]_i_1 
       (.I0(Q[6]),
        .I1(\x_index[7]_i_3_n_0 ),
        .I2(Q[5]),
        .O(\x_index[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \x_index[7]_i_1 
       (.I0(tx_valid),
        .I1(tx_ready),
        .I2(\w_index_reg[3]_0 [3]),
        .I3(\w_index_reg[3]_0 [1]),
        .I4(\w_index_reg[3]_0 [0]),
        .I5(\w_index_reg[3]_0 [2]),
        .O(\x_index[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \x_index[7]_i_2 
       (.I0(Q[7]),
        .I1(Q[5]),
        .I2(\x_index[7]_i_3_n_0 ),
        .I3(Q[6]),
        .O(x_index[7]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \x_index[7]_i_3 
       (.I0(Q[4]),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(Q[2]),
        .O(\x_index[7]_i_3_n_0 ));
  FDCE \x_index_reg[0] 
       (.C(clk),
        .CE(\x_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(x_index[0]),
        .Q(Q[0]));
  FDCE \x_index_reg[1] 
       (.C(clk),
        .CE(\x_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(x_index[1]),
        .Q(Q[1]));
  FDCE \x_index_reg[2] 
       (.C(clk),
        .CE(\x_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(x_index[2]),
        .Q(Q[2]));
  FDCE \x_index_reg[3] 
       (.C(clk),
        .CE(\x_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(x_index[3]),
        .Q(Q[3]));
  FDCE \x_index_reg[4] 
       (.C(clk),
        .CE(\x_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(x_index[4]),
        .Q(Q[4]));
  FDCE \x_index_reg[5] 
       (.C(clk),
        .CE(\x_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(x_index[5]),
        .Q(Q[5]));
  FDCE \x_index_reg[6] 
       (.C(clk),
        .CE(\x_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(\x_index[6]_i_1_n_0 ),
        .Q(Q[6]));
  FDCE \x_index_reg[7] 
       (.C(clk),
        .CE(\x_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(x_index[7]),
        .Q(Q[7]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \z_index[0]_i_1 
       (.I0(\z_index_reg[7]_0 [0]),
        .O(z_index[0]));
  LUT6 #(
    .INIT(64'h0000FFFFFFEF0000)) 
    \z_index[1]_i_1 
       (.I0(\z_index[4]_i_2_n_0 ),
        .I1(\z_index_reg[7]_0 [3]),
        .I2(\z_index_reg[7]_0 [4]),
        .I3(\z_index_reg[7]_0 [5]),
        .I4(\z_index_reg[7]_0 [0]),
        .I5(\z_index_reg[7]_0 [1]),
        .O(z_index[1]));
  LUT6 #(
    .INIT(64'h00FDFFFFFF000000)) 
    \z_index[2]_i_1 
       (.I0(\z_index_reg[7]_0 [7]),
        .I1(\z_index_reg[7]_0 [6]),
        .I2(\z_index[7]_i_3_n_0 ),
        .I3(\z_index_reg[7]_0 [1]),
        .I4(\z_index_reg[7]_0 [0]),
        .I5(\z_index_reg[7]_0 [2]),
        .O(z_index[2]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \z_index[3]_i_1 
       (.I0(\z_index_reg[7]_0 [3]),
        .I1(\z_index_reg[7]_0 [2]),
        .I2(\z_index_reg[7]_0 [1]),
        .I3(\z_index_reg[7]_0 [0]),
        .O(\z_index[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFE00000000FFFF)) 
    \z_index[4]_i_1 
       (.I0(\z_index[4]_i_2_n_0 ),
        .I1(\z_index_reg[7]_0 [3]),
        .I2(\z_index_reg[7]_0 [1]),
        .I3(\z_index_reg[7]_0 [5]),
        .I4(\z_index[4]_i_3_n_0 ),
        .I5(\z_index_reg[7]_0 [4]),
        .O(z_index[4]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'hFF7F)) 
    \z_index[4]_i_2 
       (.I0(\z_index_reg[7]_0 [7]),
        .I1(\z_index_reg[7]_0 [0]),
        .I2(\z_index_reg[7]_0 [2]),
        .I3(\z_index_reg[7]_0 [6]),
        .O(\z_index[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \z_index[4]_i_3 
       (.I0(\z_index_reg[7]_0 [2]),
        .I1(\z_index_reg[7]_0 [1]),
        .I2(\z_index_reg[7]_0 [0]),
        .I3(\z_index_reg[7]_0 [3]),
        .O(\z_index[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \z_index[5]_i_1 
       (.I0(\z_index_reg[7]_0 [5]),
        .I1(\z_index_reg[7]_0 [4]),
        .I2(\z_index_reg[7]_0 [2]),
        .I3(\z_index_reg[7]_0 [1]),
        .I4(\z_index_reg[7]_0 [0]),
        .I5(\z_index_reg[7]_0 [3]),
        .O(\z_index[5]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \z_index[6]_i_1 
       (.I0(\z_index_reg[7]_0 [6]),
        .I1(\z_index[7]_i_4_n_0 ),
        .O(z_index[6]));
  LUT5 #(
    .INIT(32'h80000000)) 
    \z_index[7]_i_1 
       (.I0(\x_index[7]_i_1_n_0 ),
        .I1(Q[6]),
        .I2(\x_index[7]_i_3_n_0 ),
        .I3(Q[5]),
        .I4(Q[7]),
        .O(\z_index[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F7FFF7FF000000)) 
    \z_index[7]_i_2 
       (.I0(\z_index_reg[7]_0 [0]),
        .I1(\z_index_reg[7]_0 [2]),
        .I2(\z_index[7]_i_3_n_0 ),
        .I3(\z_index_reg[7]_0 [6]),
        .I4(\z_index[7]_i_4_n_0 ),
        .I5(\z_index_reg[7]_0 [7]),
        .O(z_index[7]));
  LUT4 #(
    .INIT(16'hFFEF)) 
    \z_index[7]_i_3 
       (.I0(\z_index_reg[7]_0 [3]),
        .I1(\z_index_reg[7]_0 [1]),
        .I2(\z_index_reg[7]_0 [4]),
        .I3(\z_index_reg[7]_0 [5]),
        .O(\z_index[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \z_index[7]_i_4 
       (.I0(\z_index_reg[7]_0 [5]),
        .I1(\z_index_reg[7]_0 [4]),
        .I2(\z_index_reg[7]_0 [2]),
        .I3(\z_index_reg[7]_0 [1]),
        .I4(\z_index_reg[7]_0 [0]),
        .I5(\z_index_reg[7]_0 [3]),
        .O(\z_index[7]_i_4_n_0 ));
  FDCE \z_index_reg[0] 
       (.C(clk),
        .CE(\z_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(z_index[0]),
        .Q(\z_index_reg[7]_0 [0]));
  FDCE \z_index_reg[1] 
       (.C(clk),
        .CE(\z_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(z_index[1]),
        .Q(\z_index_reg[7]_0 [1]));
  FDCE \z_index_reg[2] 
       (.C(clk),
        .CE(\z_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(z_index[2]),
        .Q(\z_index_reg[7]_0 [2]));
  FDCE \z_index_reg[3] 
       (.C(clk),
        .CE(\z_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(\z_index[3]_i_1_n_0 ),
        .Q(\z_index_reg[7]_0 [3]));
  FDCE \z_index_reg[4] 
       (.C(clk),
        .CE(\z_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(z_index[4]),
        .Q(\z_index_reg[7]_0 [4]));
  FDCE \z_index_reg[5] 
       (.C(clk),
        .CE(\z_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(\z_index[5]_i_1_n_0 ),
        .Q(\z_index_reg[7]_0 [5]));
  FDCE \z_index_reg[6] 
       (.C(clk),
        .CE(\z_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(z_index[6]),
        .Q(\z_index_reg[7]_0 [6]));
  FDCE \z_index_reg[7] 
       (.C(clk),
        .CE(\z_index[7]_i_1_n_0 ),
        .CLR(tx_valid_i_1_n_0),
        .D(z_index[7]),
        .Q(\z_index_reg[7]_0 [7]));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
