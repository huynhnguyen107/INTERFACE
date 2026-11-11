// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Wed Nov 11 11:07:16 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {d:/FPGA/Vivaldo
//               Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_cpri_rx_80to160_0_0/full_cpri_cpri_rx_80to160_0_0_sim_netlist.v}
// Design      : full_cpri_cpri_rx_80to160_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "full_cpri_cpri_rx_80to160_0_0,cpri_rx_80to160,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "cpri_rx_80to160,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module full_cpri_cpri_rx_80to160_0_0
   (clk_80,
    clk_160,
    rst_n,
    data_in,
    data_valid_in,
    data_out,
    data_valid);
  input clk_80;
  input clk_160;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  input [79:0]data_in;
  input data_valid_in;
  output [159:0]data_out;
  output data_valid;

  wire clk_160;
  wire clk_80;
  wire [79:0]data_in;
  wire [159:0]data_out;
  wire data_valid;
  wire data_valid_in;
  wire rst_n;

  full_cpri_cpri_rx_80to160_0_0_cpri_rx_80to160 inst
       (.clk_160(clk_160),
        .clk_80(clk_80),
        .data_in(data_in),
        .data_out(data_out),
        .data_valid(data_valid),
        .data_valid_in(data_valid_in),
        .rst_n(rst_n));
endmodule

(* ORIG_REF_NAME = "cpri_rx_80to160" *) 
module full_cpri_cpri_rx_80to160_0_0_cpri_rx_80to160
   (data_out,
    data_valid,
    data_valid_in,
    clk_160,
    data_in,
    clk_80,
    rst_n);
  output [159:0]data_out;
  output data_valid;
  input data_valid_in;
  input clk_160;
  input [79:0]data_in;
  input clk_80;
  input rst_n;

  wire clk_160;
  wire clk_80;
  wire [79:0]data_in;
  wire [159:0]data_out;
  wire \data_out[159]_i_1_n_0 ;
  wire \data_out[159]_i_2_n_0 ;
  wire [159:0]data_reg;
  wire data_valid;
  wire data_valid_in;
  wire [79:0]first_half;
  wire \first_half[79]_i_1_n_0 ;
  wire phase;
  wire phase_i_1_n_0;
  wire rst_n;
  wire word_seen;
  wire word_toggle;
  wire word_toggle_0;
  wire word_toggle_i_1_n_0;

  LUT2 #(
    .INIT(4'h6)) 
    \data_out[159]_i_1 
       (.I0(word_seen),
        .I1(word_toggle),
        .O(\data_out[159]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \data_out[159]_i_2 
       (.I0(rst_n),
        .O(\data_out[159]_i_2_n_0 ));
  FDCE \data_out_reg[0] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[0]),
        .Q(data_out[0]));
  FDCE \data_out_reg[100] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[100]),
        .Q(data_out[100]));
  FDCE \data_out_reg[101] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[101]),
        .Q(data_out[101]));
  FDCE \data_out_reg[102] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[102]),
        .Q(data_out[102]));
  FDCE \data_out_reg[103] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[103]),
        .Q(data_out[103]));
  FDCE \data_out_reg[104] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[104]),
        .Q(data_out[104]));
  FDCE \data_out_reg[105] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[105]),
        .Q(data_out[105]));
  FDCE \data_out_reg[106] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[106]),
        .Q(data_out[106]));
  FDCE \data_out_reg[107] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[107]),
        .Q(data_out[107]));
  FDCE \data_out_reg[108] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[108]),
        .Q(data_out[108]));
  FDCE \data_out_reg[109] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[109]),
        .Q(data_out[109]));
  FDCE \data_out_reg[10] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[10]),
        .Q(data_out[10]));
  FDCE \data_out_reg[110] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[110]),
        .Q(data_out[110]));
  FDCE \data_out_reg[111] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[111]),
        .Q(data_out[111]));
  FDCE \data_out_reg[112] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[112]),
        .Q(data_out[112]));
  FDCE \data_out_reg[113] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[113]),
        .Q(data_out[113]));
  FDCE \data_out_reg[114] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[114]),
        .Q(data_out[114]));
  FDCE \data_out_reg[115] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[115]),
        .Q(data_out[115]));
  FDCE \data_out_reg[116] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[116]),
        .Q(data_out[116]));
  FDCE \data_out_reg[117] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[117]),
        .Q(data_out[117]));
  FDCE \data_out_reg[118] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[118]),
        .Q(data_out[118]));
  FDCE \data_out_reg[119] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[119]),
        .Q(data_out[119]));
  FDCE \data_out_reg[11] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[11]),
        .Q(data_out[11]));
  FDCE \data_out_reg[120] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[120]),
        .Q(data_out[120]));
  FDCE \data_out_reg[121] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[121]),
        .Q(data_out[121]));
  FDCE \data_out_reg[122] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[122]),
        .Q(data_out[122]));
  FDCE \data_out_reg[123] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[123]),
        .Q(data_out[123]));
  FDCE \data_out_reg[124] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[124]),
        .Q(data_out[124]));
  FDCE \data_out_reg[125] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[125]),
        .Q(data_out[125]));
  FDCE \data_out_reg[126] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[126]),
        .Q(data_out[126]));
  FDCE \data_out_reg[127] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[127]),
        .Q(data_out[127]));
  FDCE \data_out_reg[128] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[128]),
        .Q(data_out[128]));
  FDCE \data_out_reg[129] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[129]),
        .Q(data_out[129]));
  FDCE \data_out_reg[12] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[12]),
        .Q(data_out[12]));
  FDCE \data_out_reg[130] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[130]),
        .Q(data_out[130]));
  FDCE \data_out_reg[131] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[131]),
        .Q(data_out[131]));
  FDCE \data_out_reg[132] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[132]),
        .Q(data_out[132]));
  FDCE \data_out_reg[133] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[133]),
        .Q(data_out[133]));
  FDCE \data_out_reg[134] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[134]),
        .Q(data_out[134]));
  FDCE \data_out_reg[135] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[135]),
        .Q(data_out[135]));
  FDCE \data_out_reg[136] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[136]),
        .Q(data_out[136]));
  FDCE \data_out_reg[137] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[137]),
        .Q(data_out[137]));
  FDCE \data_out_reg[138] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[138]),
        .Q(data_out[138]));
  FDCE \data_out_reg[139] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[139]),
        .Q(data_out[139]));
  FDCE \data_out_reg[13] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[13]),
        .Q(data_out[13]));
  FDCE \data_out_reg[140] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[140]),
        .Q(data_out[140]));
  FDCE \data_out_reg[141] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[141]),
        .Q(data_out[141]));
  FDCE \data_out_reg[142] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[142]),
        .Q(data_out[142]));
  FDCE \data_out_reg[143] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[143]),
        .Q(data_out[143]));
  FDCE \data_out_reg[144] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[144]),
        .Q(data_out[144]));
  FDCE \data_out_reg[145] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[145]),
        .Q(data_out[145]));
  FDCE \data_out_reg[146] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[146]),
        .Q(data_out[146]));
  FDCE \data_out_reg[147] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[147]),
        .Q(data_out[147]));
  FDCE \data_out_reg[148] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[148]),
        .Q(data_out[148]));
  FDCE \data_out_reg[149] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[149]),
        .Q(data_out[149]));
  FDCE \data_out_reg[14] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[14]),
        .Q(data_out[14]));
  FDCE \data_out_reg[150] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[150]),
        .Q(data_out[150]));
  FDCE \data_out_reg[151] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[151]),
        .Q(data_out[151]));
  FDCE \data_out_reg[152] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[152]),
        .Q(data_out[152]));
  FDCE \data_out_reg[153] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[153]),
        .Q(data_out[153]));
  FDCE \data_out_reg[154] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[154]),
        .Q(data_out[154]));
  FDCE \data_out_reg[155] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[155]),
        .Q(data_out[155]));
  FDCE \data_out_reg[156] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[156]),
        .Q(data_out[156]));
  FDCE \data_out_reg[157] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[157]),
        .Q(data_out[157]));
  FDCE \data_out_reg[158] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[158]),
        .Q(data_out[158]));
  FDCE \data_out_reg[159] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[159]),
        .Q(data_out[159]));
  FDCE \data_out_reg[15] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[15]),
        .Q(data_out[15]));
  FDCE \data_out_reg[16] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[16]),
        .Q(data_out[16]));
  FDCE \data_out_reg[17] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[17]),
        .Q(data_out[17]));
  FDCE \data_out_reg[18] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[18]),
        .Q(data_out[18]));
  FDCE \data_out_reg[19] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[19]),
        .Q(data_out[19]));
  FDCE \data_out_reg[1] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[1]),
        .Q(data_out[1]));
  FDCE \data_out_reg[20] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[20]),
        .Q(data_out[20]));
  FDCE \data_out_reg[21] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[21]),
        .Q(data_out[21]));
  FDCE \data_out_reg[22] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[22]),
        .Q(data_out[22]));
  FDCE \data_out_reg[23] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[23]),
        .Q(data_out[23]));
  FDCE \data_out_reg[24] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[24]),
        .Q(data_out[24]));
  FDCE \data_out_reg[25] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[25]),
        .Q(data_out[25]));
  FDCE \data_out_reg[26] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[26]),
        .Q(data_out[26]));
  FDCE \data_out_reg[27] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[27]),
        .Q(data_out[27]));
  FDCE \data_out_reg[28] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[28]),
        .Q(data_out[28]));
  FDCE \data_out_reg[29] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[29]),
        .Q(data_out[29]));
  FDCE \data_out_reg[2] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[2]),
        .Q(data_out[2]));
  FDCE \data_out_reg[30] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[30]),
        .Q(data_out[30]));
  FDCE \data_out_reg[31] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[31]),
        .Q(data_out[31]));
  FDCE \data_out_reg[32] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[32]),
        .Q(data_out[32]));
  FDCE \data_out_reg[33] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[33]),
        .Q(data_out[33]));
  FDCE \data_out_reg[34] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[34]),
        .Q(data_out[34]));
  FDCE \data_out_reg[35] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[35]),
        .Q(data_out[35]));
  FDCE \data_out_reg[36] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[36]),
        .Q(data_out[36]));
  FDCE \data_out_reg[37] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[37]),
        .Q(data_out[37]));
  FDCE \data_out_reg[38] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[38]),
        .Q(data_out[38]));
  FDCE \data_out_reg[39] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[39]),
        .Q(data_out[39]));
  FDCE \data_out_reg[3] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[3]),
        .Q(data_out[3]));
  FDCE \data_out_reg[40] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[40]),
        .Q(data_out[40]));
  FDCE \data_out_reg[41] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[41]),
        .Q(data_out[41]));
  FDCE \data_out_reg[42] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[42]),
        .Q(data_out[42]));
  FDCE \data_out_reg[43] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[43]),
        .Q(data_out[43]));
  FDCE \data_out_reg[44] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[44]),
        .Q(data_out[44]));
  FDCE \data_out_reg[45] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[45]),
        .Q(data_out[45]));
  FDCE \data_out_reg[46] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[46]),
        .Q(data_out[46]));
  FDCE \data_out_reg[47] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[47]),
        .Q(data_out[47]));
  FDCE \data_out_reg[48] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[48]),
        .Q(data_out[48]));
  FDCE \data_out_reg[49] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[49]),
        .Q(data_out[49]));
  FDCE \data_out_reg[4] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[4]),
        .Q(data_out[4]));
  FDCE \data_out_reg[50] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[50]),
        .Q(data_out[50]));
  FDCE \data_out_reg[51] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[51]),
        .Q(data_out[51]));
  FDCE \data_out_reg[52] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[52]),
        .Q(data_out[52]));
  FDCE \data_out_reg[53] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[53]),
        .Q(data_out[53]));
  FDCE \data_out_reg[54] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[54]),
        .Q(data_out[54]));
  FDCE \data_out_reg[55] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[55]),
        .Q(data_out[55]));
  FDCE \data_out_reg[56] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[56]),
        .Q(data_out[56]));
  FDCE \data_out_reg[57] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[57]),
        .Q(data_out[57]));
  FDCE \data_out_reg[58] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[58]),
        .Q(data_out[58]));
  FDCE \data_out_reg[59] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[59]),
        .Q(data_out[59]));
  FDCE \data_out_reg[5] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[5]),
        .Q(data_out[5]));
  FDCE \data_out_reg[60] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[60]),
        .Q(data_out[60]));
  FDCE \data_out_reg[61] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[61]),
        .Q(data_out[61]));
  FDCE \data_out_reg[62] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[62]),
        .Q(data_out[62]));
  FDCE \data_out_reg[63] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[63]),
        .Q(data_out[63]));
  FDCE \data_out_reg[64] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[64]),
        .Q(data_out[64]));
  FDCE \data_out_reg[65] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[65]),
        .Q(data_out[65]));
  FDCE \data_out_reg[66] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[66]),
        .Q(data_out[66]));
  FDCE \data_out_reg[67] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[67]),
        .Q(data_out[67]));
  FDCE \data_out_reg[68] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[68]),
        .Q(data_out[68]));
  FDCE \data_out_reg[69] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[69]),
        .Q(data_out[69]));
  FDCE \data_out_reg[6] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[6]),
        .Q(data_out[6]));
  FDCE \data_out_reg[70] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[70]),
        .Q(data_out[70]));
  FDCE \data_out_reg[71] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[71]),
        .Q(data_out[71]));
  FDCE \data_out_reg[72] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[72]),
        .Q(data_out[72]));
  FDCE \data_out_reg[73] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[73]),
        .Q(data_out[73]));
  FDCE \data_out_reg[74] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[74]),
        .Q(data_out[74]));
  FDCE \data_out_reg[75] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[75]),
        .Q(data_out[75]));
  FDCE \data_out_reg[76] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[76]),
        .Q(data_out[76]));
  FDCE \data_out_reg[77] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[77]),
        .Q(data_out[77]));
  FDCE \data_out_reg[78] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[78]),
        .Q(data_out[78]));
  FDCE \data_out_reg[79] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[79]),
        .Q(data_out[79]));
  FDCE \data_out_reg[7] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[7]),
        .Q(data_out[7]));
  FDCE \data_out_reg[80] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[80]),
        .Q(data_out[80]));
  FDCE \data_out_reg[81] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[81]),
        .Q(data_out[81]));
  FDCE \data_out_reg[82] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[82]),
        .Q(data_out[82]));
  FDCE \data_out_reg[83] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[83]),
        .Q(data_out[83]));
  FDCE \data_out_reg[84] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[84]),
        .Q(data_out[84]));
  FDCE \data_out_reg[85] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[85]),
        .Q(data_out[85]));
  FDCE \data_out_reg[86] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[86]),
        .Q(data_out[86]));
  FDCE \data_out_reg[87] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[87]),
        .Q(data_out[87]));
  FDCE \data_out_reg[88] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[88]),
        .Q(data_out[88]));
  FDCE \data_out_reg[89] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[89]),
        .Q(data_out[89]));
  FDCE \data_out_reg[8] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[8]),
        .Q(data_out[8]));
  FDCE \data_out_reg[90] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[90]),
        .Q(data_out[90]));
  FDCE \data_out_reg[91] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[91]),
        .Q(data_out[91]));
  FDCE \data_out_reg[92] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[92]),
        .Q(data_out[92]));
  FDCE \data_out_reg[93] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[93]),
        .Q(data_out[93]));
  FDCE \data_out_reg[94] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[94]),
        .Q(data_out[94]));
  FDCE \data_out_reg[95] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[95]),
        .Q(data_out[95]));
  FDCE \data_out_reg[96] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[96]),
        .Q(data_out[96]));
  FDCE \data_out_reg[97] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[97]),
        .Q(data_out[97]));
  FDCE \data_out_reg[98] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[98]),
        .Q(data_out[98]));
  FDCE \data_out_reg[99] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[99]),
        .Q(data_out[99]));
  FDCE \data_out_reg[9] 
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_reg[9]),
        .Q(data_out[9]));
  LUT2 #(
    .INIT(4'h8)) 
    \data_reg[159]_i_1 
       (.I0(data_valid_in),
        .I1(phase),
        .O(word_toggle_0));
  FDCE \data_reg_reg[0] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[0]),
        .Q(data_reg[0]));
  FDCE \data_reg_reg[100] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[20]),
        .Q(data_reg[100]));
  FDCE \data_reg_reg[101] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[21]),
        .Q(data_reg[101]));
  FDCE \data_reg_reg[102] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[22]),
        .Q(data_reg[102]));
  FDCE \data_reg_reg[103] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[23]),
        .Q(data_reg[103]));
  FDCE \data_reg_reg[104] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[24]),
        .Q(data_reg[104]));
  FDCE \data_reg_reg[105] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[25]),
        .Q(data_reg[105]));
  FDCE \data_reg_reg[106] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[26]),
        .Q(data_reg[106]));
  FDCE \data_reg_reg[107] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[27]),
        .Q(data_reg[107]));
  FDCE \data_reg_reg[108] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[28]),
        .Q(data_reg[108]));
  FDCE \data_reg_reg[109] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[29]),
        .Q(data_reg[109]));
  FDCE \data_reg_reg[10] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[10]),
        .Q(data_reg[10]));
  FDCE \data_reg_reg[110] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[30]),
        .Q(data_reg[110]));
  FDCE \data_reg_reg[111] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[31]),
        .Q(data_reg[111]));
  FDCE \data_reg_reg[112] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[32]),
        .Q(data_reg[112]));
  FDCE \data_reg_reg[113] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[33]),
        .Q(data_reg[113]));
  FDCE \data_reg_reg[114] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[34]),
        .Q(data_reg[114]));
  FDCE \data_reg_reg[115] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[35]),
        .Q(data_reg[115]));
  FDCE \data_reg_reg[116] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[36]),
        .Q(data_reg[116]));
  FDCE \data_reg_reg[117] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[37]),
        .Q(data_reg[117]));
  FDCE \data_reg_reg[118] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[38]),
        .Q(data_reg[118]));
  FDCE \data_reg_reg[119] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[39]),
        .Q(data_reg[119]));
  FDCE \data_reg_reg[11] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[11]),
        .Q(data_reg[11]));
  FDCE \data_reg_reg[120] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[40]),
        .Q(data_reg[120]));
  FDCE \data_reg_reg[121] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[41]),
        .Q(data_reg[121]));
  FDCE \data_reg_reg[122] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[42]),
        .Q(data_reg[122]));
  FDCE \data_reg_reg[123] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[43]),
        .Q(data_reg[123]));
  FDCE \data_reg_reg[124] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[44]),
        .Q(data_reg[124]));
  FDCE \data_reg_reg[125] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[45]),
        .Q(data_reg[125]));
  FDCE \data_reg_reg[126] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[46]),
        .Q(data_reg[126]));
  FDCE \data_reg_reg[127] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[47]),
        .Q(data_reg[127]));
  FDCE \data_reg_reg[128] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[48]),
        .Q(data_reg[128]));
  FDCE \data_reg_reg[129] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[49]),
        .Q(data_reg[129]));
  FDCE \data_reg_reg[12] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[12]),
        .Q(data_reg[12]));
  FDCE \data_reg_reg[130] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[50]),
        .Q(data_reg[130]));
  FDCE \data_reg_reg[131] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[51]),
        .Q(data_reg[131]));
  FDCE \data_reg_reg[132] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[52]),
        .Q(data_reg[132]));
  FDCE \data_reg_reg[133] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[53]),
        .Q(data_reg[133]));
  FDCE \data_reg_reg[134] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[54]),
        .Q(data_reg[134]));
  FDCE \data_reg_reg[135] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[55]),
        .Q(data_reg[135]));
  FDCE \data_reg_reg[136] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[56]),
        .Q(data_reg[136]));
  FDCE \data_reg_reg[137] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[57]),
        .Q(data_reg[137]));
  FDCE \data_reg_reg[138] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[58]),
        .Q(data_reg[138]));
  FDCE \data_reg_reg[139] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[59]),
        .Q(data_reg[139]));
  FDCE \data_reg_reg[13] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[13]),
        .Q(data_reg[13]));
  FDCE \data_reg_reg[140] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[60]),
        .Q(data_reg[140]));
  FDCE \data_reg_reg[141] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[61]),
        .Q(data_reg[141]));
  FDCE \data_reg_reg[142] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[62]),
        .Q(data_reg[142]));
  FDCE \data_reg_reg[143] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[63]),
        .Q(data_reg[143]));
  FDCE \data_reg_reg[144] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[64]),
        .Q(data_reg[144]));
  FDCE \data_reg_reg[145] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[65]),
        .Q(data_reg[145]));
  FDCE \data_reg_reg[146] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[66]),
        .Q(data_reg[146]));
  FDCE \data_reg_reg[147] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[67]),
        .Q(data_reg[147]));
  FDCE \data_reg_reg[148] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[68]),
        .Q(data_reg[148]));
  FDCE \data_reg_reg[149] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[69]),
        .Q(data_reg[149]));
  FDCE \data_reg_reg[14] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[14]),
        .Q(data_reg[14]));
  FDCE \data_reg_reg[150] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[70]),
        .Q(data_reg[150]));
  FDCE \data_reg_reg[151] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[71]),
        .Q(data_reg[151]));
  FDCE \data_reg_reg[152] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[72]),
        .Q(data_reg[152]));
  FDCE \data_reg_reg[153] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[73]),
        .Q(data_reg[153]));
  FDCE \data_reg_reg[154] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[74]),
        .Q(data_reg[154]));
  FDCE \data_reg_reg[155] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[75]),
        .Q(data_reg[155]));
  FDCE \data_reg_reg[156] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[76]),
        .Q(data_reg[156]));
  FDCE \data_reg_reg[157] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[77]),
        .Q(data_reg[157]));
  FDCE \data_reg_reg[158] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[78]),
        .Q(data_reg[158]));
  FDCE \data_reg_reg[159] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[79]),
        .Q(data_reg[159]));
  FDCE \data_reg_reg[15] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[15]),
        .Q(data_reg[15]));
  FDCE \data_reg_reg[16] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[16]),
        .Q(data_reg[16]));
  FDCE \data_reg_reg[17] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[17]),
        .Q(data_reg[17]));
  FDCE \data_reg_reg[18] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[18]),
        .Q(data_reg[18]));
  FDCE \data_reg_reg[19] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[19]),
        .Q(data_reg[19]));
  FDCE \data_reg_reg[1] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[1]),
        .Q(data_reg[1]));
  FDCE \data_reg_reg[20] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[20]),
        .Q(data_reg[20]));
  FDCE \data_reg_reg[21] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[21]),
        .Q(data_reg[21]));
  FDCE \data_reg_reg[22] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[22]),
        .Q(data_reg[22]));
  FDCE \data_reg_reg[23] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[23]),
        .Q(data_reg[23]));
  FDCE \data_reg_reg[24] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[24]),
        .Q(data_reg[24]));
  FDCE \data_reg_reg[25] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[25]),
        .Q(data_reg[25]));
  FDCE \data_reg_reg[26] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[26]),
        .Q(data_reg[26]));
  FDCE \data_reg_reg[27] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[27]),
        .Q(data_reg[27]));
  FDCE \data_reg_reg[28] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[28]),
        .Q(data_reg[28]));
  FDCE \data_reg_reg[29] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[29]),
        .Q(data_reg[29]));
  FDCE \data_reg_reg[2] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[2]),
        .Q(data_reg[2]));
  FDCE \data_reg_reg[30] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[30]),
        .Q(data_reg[30]));
  FDCE \data_reg_reg[31] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[31]),
        .Q(data_reg[31]));
  FDCE \data_reg_reg[32] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[32]),
        .Q(data_reg[32]));
  FDCE \data_reg_reg[33] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[33]),
        .Q(data_reg[33]));
  FDCE \data_reg_reg[34] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[34]),
        .Q(data_reg[34]));
  FDCE \data_reg_reg[35] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[35]),
        .Q(data_reg[35]));
  FDCE \data_reg_reg[36] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[36]),
        .Q(data_reg[36]));
  FDCE \data_reg_reg[37] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[37]),
        .Q(data_reg[37]));
  FDCE \data_reg_reg[38] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[38]),
        .Q(data_reg[38]));
  FDCE \data_reg_reg[39] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[39]),
        .Q(data_reg[39]));
  FDCE \data_reg_reg[3] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[3]),
        .Q(data_reg[3]));
  FDCE \data_reg_reg[40] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[40]),
        .Q(data_reg[40]));
  FDCE \data_reg_reg[41] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[41]),
        .Q(data_reg[41]));
  FDCE \data_reg_reg[42] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[42]),
        .Q(data_reg[42]));
  FDCE \data_reg_reg[43] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[43]),
        .Q(data_reg[43]));
  FDCE \data_reg_reg[44] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[44]),
        .Q(data_reg[44]));
  FDCE \data_reg_reg[45] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[45]),
        .Q(data_reg[45]));
  FDCE \data_reg_reg[46] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[46]),
        .Q(data_reg[46]));
  FDCE \data_reg_reg[47] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[47]),
        .Q(data_reg[47]));
  FDCE \data_reg_reg[48] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[48]),
        .Q(data_reg[48]));
  FDCE \data_reg_reg[49] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[49]),
        .Q(data_reg[49]));
  FDCE \data_reg_reg[4] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[4]),
        .Q(data_reg[4]));
  FDCE \data_reg_reg[50] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[50]),
        .Q(data_reg[50]));
  FDCE \data_reg_reg[51] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[51]),
        .Q(data_reg[51]));
  FDCE \data_reg_reg[52] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[52]),
        .Q(data_reg[52]));
  FDCE \data_reg_reg[53] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[53]),
        .Q(data_reg[53]));
  FDCE \data_reg_reg[54] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[54]),
        .Q(data_reg[54]));
  FDCE \data_reg_reg[55] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[55]),
        .Q(data_reg[55]));
  FDCE \data_reg_reg[56] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[56]),
        .Q(data_reg[56]));
  FDCE \data_reg_reg[57] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[57]),
        .Q(data_reg[57]));
  FDCE \data_reg_reg[58] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[58]),
        .Q(data_reg[58]));
  FDCE \data_reg_reg[59] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[59]),
        .Q(data_reg[59]));
  FDCE \data_reg_reg[5] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[5]),
        .Q(data_reg[5]));
  FDCE \data_reg_reg[60] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[60]),
        .Q(data_reg[60]));
  FDCE \data_reg_reg[61] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[61]),
        .Q(data_reg[61]));
  FDCE \data_reg_reg[62] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[62]),
        .Q(data_reg[62]));
  FDCE \data_reg_reg[63] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[63]),
        .Q(data_reg[63]));
  FDCE \data_reg_reg[64] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[64]),
        .Q(data_reg[64]));
  FDCE \data_reg_reg[65] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[65]),
        .Q(data_reg[65]));
  FDCE \data_reg_reg[66] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[66]),
        .Q(data_reg[66]));
  FDCE \data_reg_reg[67] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[67]),
        .Q(data_reg[67]));
  FDCE \data_reg_reg[68] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[68]),
        .Q(data_reg[68]));
  FDCE \data_reg_reg[69] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[69]),
        .Q(data_reg[69]));
  FDCE \data_reg_reg[6] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[6]),
        .Q(data_reg[6]));
  FDCE \data_reg_reg[70] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[70]),
        .Q(data_reg[70]));
  FDCE \data_reg_reg[71] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[71]),
        .Q(data_reg[71]));
  FDCE \data_reg_reg[72] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[72]),
        .Q(data_reg[72]));
  FDCE \data_reg_reg[73] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[73]),
        .Q(data_reg[73]));
  FDCE \data_reg_reg[74] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[74]),
        .Q(data_reg[74]));
  FDCE \data_reg_reg[75] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[75]),
        .Q(data_reg[75]));
  FDCE \data_reg_reg[76] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[76]),
        .Q(data_reg[76]));
  FDCE \data_reg_reg[77] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[77]),
        .Q(data_reg[77]));
  FDCE \data_reg_reg[78] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[78]),
        .Q(data_reg[78]));
  FDCE \data_reg_reg[79] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[79]),
        .Q(data_reg[79]));
  FDCE \data_reg_reg[7] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[7]),
        .Q(data_reg[7]));
  FDCE \data_reg_reg[80] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[0]),
        .Q(data_reg[80]));
  FDCE \data_reg_reg[81] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[1]),
        .Q(data_reg[81]));
  FDCE \data_reg_reg[82] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[2]),
        .Q(data_reg[82]));
  FDCE \data_reg_reg[83] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[3]),
        .Q(data_reg[83]));
  FDCE \data_reg_reg[84] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[4]),
        .Q(data_reg[84]));
  FDCE \data_reg_reg[85] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[5]),
        .Q(data_reg[85]));
  FDCE \data_reg_reg[86] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[6]),
        .Q(data_reg[86]));
  FDCE \data_reg_reg[87] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[7]),
        .Q(data_reg[87]));
  FDCE \data_reg_reg[88] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[8]),
        .Q(data_reg[88]));
  FDCE \data_reg_reg[89] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[9]),
        .Q(data_reg[89]));
  FDCE \data_reg_reg[8] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[8]),
        .Q(data_reg[8]));
  FDCE \data_reg_reg[90] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[10]),
        .Q(data_reg[90]));
  FDCE \data_reg_reg[91] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[11]),
        .Q(data_reg[91]));
  FDCE \data_reg_reg[92] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[12]),
        .Q(data_reg[92]));
  FDCE \data_reg_reg[93] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[13]),
        .Q(data_reg[93]));
  FDCE \data_reg_reg[94] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[14]),
        .Q(data_reg[94]));
  FDCE \data_reg_reg[95] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[15]),
        .Q(data_reg[95]));
  FDCE \data_reg_reg[96] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[16]),
        .Q(data_reg[96]));
  FDCE \data_reg_reg[97] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[17]),
        .Q(data_reg[97]));
  FDCE \data_reg_reg[98] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[18]),
        .Q(data_reg[98]));
  FDCE \data_reg_reg[99] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(first_half[19]),
        .Q(data_reg[99]));
  FDCE \data_reg_reg[9] 
       (.C(clk_80),
        .CE(word_toggle_0),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[9]),
        .Q(data_reg[9]));
  FDCE data_valid_reg
       (.C(clk_160),
        .CE(1'b1),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(\data_out[159]_i_1_n_0 ),
        .Q(data_valid));
  LUT2 #(
    .INIT(4'h2)) 
    \first_half[79]_i_1 
       (.I0(data_valid_in),
        .I1(phase),
        .O(\first_half[79]_i_1_n_0 ));
  FDCE \first_half_reg[0] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[0]),
        .Q(first_half[0]));
  FDCE \first_half_reg[10] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[10]),
        .Q(first_half[10]));
  FDCE \first_half_reg[11] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[11]),
        .Q(first_half[11]));
  FDCE \first_half_reg[12] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[12]),
        .Q(first_half[12]));
  FDCE \first_half_reg[13] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[13]),
        .Q(first_half[13]));
  FDCE \first_half_reg[14] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[14]),
        .Q(first_half[14]));
  FDCE \first_half_reg[15] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[15]),
        .Q(first_half[15]));
  FDCE \first_half_reg[16] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[16]),
        .Q(first_half[16]));
  FDCE \first_half_reg[17] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[17]),
        .Q(first_half[17]));
  FDCE \first_half_reg[18] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[18]),
        .Q(first_half[18]));
  FDCE \first_half_reg[19] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[19]),
        .Q(first_half[19]));
  FDCE \first_half_reg[1] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[1]),
        .Q(first_half[1]));
  FDCE \first_half_reg[20] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[20]),
        .Q(first_half[20]));
  FDCE \first_half_reg[21] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[21]),
        .Q(first_half[21]));
  FDCE \first_half_reg[22] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[22]),
        .Q(first_half[22]));
  FDCE \first_half_reg[23] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[23]),
        .Q(first_half[23]));
  FDCE \first_half_reg[24] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[24]),
        .Q(first_half[24]));
  FDCE \first_half_reg[25] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[25]),
        .Q(first_half[25]));
  FDCE \first_half_reg[26] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[26]),
        .Q(first_half[26]));
  FDCE \first_half_reg[27] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[27]),
        .Q(first_half[27]));
  FDCE \first_half_reg[28] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[28]),
        .Q(first_half[28]));
  FDCE \first_half_reg[29] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[29]),
        .Q(first_half[29]));
  FDCE \first_half_reg[2] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[2]),
        .Q(first_half[2]));
  FDCE \first_half_reg[30] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[30]),
        .Q(first_half[30]));
  FDCE \first_half_reg[31] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[31]),
        .Q(first_half[31]));
  FDCE \first_half_reg[32] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[32]),
        .Q(first_half[32]));
  FDCE \first_half_reg[33] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[33]),
        .Q(first_half[33]));
  FDCE \first_half_reg[34] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[34]),
        .Q(first_half[34]));
  FDCE \first_half_reg[35] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[35]),
        .Q(first_half[35]));
  FDCE \first_half_reg[36] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[36]),
        .Q(first_half[36]));
  FDCE \first_half_reg[37] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[37]),
        .Q(first_half[37]));
  FDCE \first_half_reg[38] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[38]),
        .Q(first_half[38]));
  FDCE \first_half_reg[39] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[39]),
        .Q(first_half[39]));
  FDCE \first_half_reg[3] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[3]),
        .Q(first_half[3]));
  FDCE \first_half_reg[40] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[40]),
        .Q(first_half[40]));
  FDCE \first_half_reg[41] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[41]),
        .Q(first_half[41]));
  FDCE \first_half_reg[42] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[42]),
        .Q(first_half[42]));
  FDCE \first_half_reg[43] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[43]),
        .Q(first_half[43]));
  FDCE \first_half_reg[44] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[44]),
        .Q(first_half[44]));
  FDCE \first_half_reg[45] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[45]),
        .Q(first_half[45]));
  FDCE \first_half_reg[46] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[46]),
        .Q(first_half[46]));
  FDCE \first_half_reg[47] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[47]),
        .Q(first_half[47]));
  FDCE \first_half_reg[48] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[48]),
        .Q(first_half[48]));
  FDCE \first_half_reg[49] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[49]),
        .Q(first_half[49]));
  FDCE \first_half_reg[4] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[4]),
        .Q(first_half[4]));
  FDCE \first_half_reg[50] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[50]),
        .Q(first_half[50]));
  FDCE \first_half_reg[51] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[51]),
        .Q(first_half[51]));
  FDCE \first_half_reg[52] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[52]),
        .Q(first_half[52]));
  FDCE \first_half_reg[53] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[53]),
        .Q(first_half[53]));
  FDCE \first_half_reg[54] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[54]),
        .Q(first_half[54]));
  FDCE \first_half_reg[55] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[55]),
        .Q(first_half[55]));
  FDCE \first_half_reg[56] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[56]),
        .Q(first_half[56]));
  FDCE \first_half_reg[57] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[57]),
        .Q(first_half[57]));
  FDCE \first_half_reg[58] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[58]),
        .Q(first_half[58]));
  FDCE \first_half_reg[59] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[59]),
        .Q(first_half[59]));
  FDCE \first_half_reg[5] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[5]),
        .Q(first_half[5]));
  FDCE \first_half_reg[60] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[60]),
        .Q(first_half[60]));
  FDCE \first_half_reg[61] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[61]),
        .Q(first_half[61]));
  FDCE \first_half_reg[62] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[62]),
        .Q(first_half[62]));
  FDCE \first_half_reg[63] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[63]),
        .Q(first_half[63]));
  FDCE \first_half_reg[64] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[64]),
        .Q(first_half[64]));
  FDCE \first_half_reg[65] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[65]),
        .Q(first_half[65]));
  FDCE \first_half_reg[66] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[66]),
        .Q(first_half[66]));
  FDCE \first_half_reg[67] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[67]),
        .Q(first_half[67]));
  FDCE \first_half_reg[68] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[68]),
        .Q(first_half[68]));
  FDCE \first_half_reg[69] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[69]),
        .Q(first_half[69]));
  FDCE \first_half_reg[6] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[6]),
        .Q(first_half[6]));
  FDCE \first_half_reg[70] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[70]),
        .Q(first_half[70]));
  FDCE \first_half_reg[71] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[71]),
        .Q(first_half[71]));
  FDCE \first_half_reg[72] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[72]),
        .Q(first_half[72]));
  FDCE \first_half_reg[73] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[73]),
        .Q(first_half[73]));
  FDCE \first_half_reg[74] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[74]),
        .Q(first_half[74]));
  FDCE \first_half_reg[75] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[75]),
        .Q(first_half[75]));
  FDCE \first_half_reg[76] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[76]),
        .Q(first_half[76]));
  FDCE \first_half_reg[77] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[77]),
        .Q(first_half[77]));
  FDCE \first_half_reg[78] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[78]),
        .Q(first_half[78]));
  FDCE \first_half_reg[79] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[79]),
        .Q(first_half[79]));
  FDCE \first_half_reg[7] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[7]),
        .Q(first_half[7]));
  FDCE \first_half_reg[8] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[8]),
        .Q(first_half[8]));
  FDCE \first_half_reg[9] 
       (.C(clk_80),
        .CE(\first_half[79]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(data_in[9]),
        .Q(first_half[9]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h6)) 
    phase_i_1
       (.I0(data_valid_in),
        .I1(phase),
        .O(phase_i_1_n_0));
  FDCE phase_reg
       (.C(clk_80),
        .CE(1'b1),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(phase_i_1_n_0),
        .Q(phase));
  FDCE word_seen_reg
       (.C(clk_160),
        .CE(\data_out[159]_i_1_n_0 ),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(word_toggle),
        .Q(word_seen));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h78)) 
    word_toggle_i_1
       (.I0(data_valid_in),
        .I1(phase),
        .I2(word_toggle),
        .O(word_toggle_i_1_n_0));
  FDCE word_toggle_reg
       (.C(clk_80),
        .CE(1'b1),
        .CLR(\data_out[159]_i_2_n_0 ),
        .D(word_toggle_i_1_n_0),
        .Q(word_toggle));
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
