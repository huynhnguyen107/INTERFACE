// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Wed Nov 11 11:05:40 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {d:/FPGA/Vivaldo
//               Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_cpri_tx_160to80_0_0/full_cpri_cpri_tx_160to80_0_0_sim_netlist.v}
// Design      : full_cpri_cpri_tx_160to80_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "full_cpri_cpri_tx_160to80_0_0,cpri_tx_160to80,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "cpri_tx_160to80,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module full_cpri_cpri_tx_160to80_0_0
   (clk_160,
    clk_80,
    rst_n,
    data_in,
    data_valid,
    data_out,
    data_valid_out);
  input clk_160;
  input clk_80;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  input [159:0]data_in;
  input data_valid;
  output [79:0]data_out;
  output data_valid_out;

  wire clk_160;
  wire clk_80;
  wire [159:0]data_in;
  wire [79:0]data_out;
  wire data_valid;
  wire data_valid_out;
  wire rst_n;

  full_cpri_cpri_tx_160to80_0_0_cpri_tx_160to80 inst
       (.clk_160(clk_160),
        .clk_80(clk_80),
        .data_in(data_in),
        .data_out(data_out),
        .data_valid(data_valid),
        .data_valid_out(data_valid_out),
        .rst_n(rst_n));
endmodule

(* ORIG_REF_NAME = "cpri_tx_160to80" *) 
module full_cpri_cpri_tx_160to80_0_0_cpri_tx_160to80
   (data_out,
    data_valid_out,
    data_valid,
    clk_160,
    data_in,
    clk_80,
    rst_n);
  output [79:0]data_out;
  output data_valid_out;
  input data_valid;
  input clk_160;
  input [159:0]data_in;
  input clk_80;
  input rst_n;

  wire clk_160;
  wire clk_80;
  wire [159:0]data_in;
  wire [79:0]data_out;
  wire \data_out[79]_i_1_n_0 ;
  wire \data_out[79]_i_3_n_0 ;
  wire [159:0]data_reg;
  wire data_valid;
  wire data_valid_out;
  wire p_0_in;
  wire [79:0]p_1_in;
  wire req_seen;
  wire req_seen_0;
  wire req_seen_i_1_n_0;
  wire req_toggle;
  wire rst_n;
  wire send_second_reg_n_0;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[0]_i_1 
       (.I0(data_reg[0]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[80]),
        .O(p_1_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[10]_i_1 
       (.I0(data_reg[10]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[90]),
        .O(p_1_in[10]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[11]_i_1 
       (.I0(data_reg[11]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[91]),
        .O(p_1_in[11]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[12]_i_1 
       (.I0(data_reg[12]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[92]),
        .O(p_1_in[12]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[13]_i_1 
       (.I0(data_reg[13]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[93]),
        .O(p_1_in[13]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[14]_i_1 
       (.I0(data_reg[14]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[94]),
        .O(p_1_in[14]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[15]_i_1 
       (.I0(data_reg[15]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[95]),
        .O(p_1_in[15]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[16]_i_1 
       (.I0(data_reg[16]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[96]),
        .O(p_1_in[16]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[17]_i_1 
       (.I0(data_reg[17]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[97]),
        .O(p_1_in[17]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[18]_i_1 
       (.I0(data_reg[18]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[98]),
        .O(p_1_in[18]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[19]_i_1 
       (.I0(data_reg[19]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[99]),
        .O(p_1_in[19]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[1]_i_1 
       (.I0(data_reg[1]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[81]),
        .O(p_1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[20]_i_1 
       (.I0(data_reg[20]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[100]),
        .O(p_1_in[20]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[21]_i_1 
       (.I0(data_reg[21]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[101]),
        .O(p_1_in[21]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[22]_i_1 
       (.I0(data_reg[22]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[102]),
        .O(p_1_in[22]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[23]_i_1 
       (.I0(data_reg[23]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[103]),
        .O(p_1_in[23]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[24]_i_1 
       (.I0(data_reg[24]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[104]),
        .O(p_1_in[24]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[25]_i_1 
       (.I0(data_reg[25]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[105]),
        .O(p_1_in[25]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[26]_i_1 
       (.I0(data_reg[26]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[106]),
        .O(p_1_in[26]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[27]_i_1 
       (.I0(data_reg[27]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[107]),
        .O(p_1_in[27]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[28]_i_1 
       (.I0(data_reg[28]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[108]),
        .O(p_1_in[28]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[29]_i_1 
       (.I0(data_reg[29]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[109]),
        .O(p_1_in[29]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[2]_i_1 
       (.I0(data_reg[2]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[82]),
        .O(p_1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[30]_i_1 
       (.I0(data_reg[30]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[110]),
        .O(p_1_in[30]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[31]_i_1 
       (.I0(data_reg[31]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[111]),
        .O(p_1_in[31]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[32]_i_1 
       (.I0(data_reg[32]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[112]),
        .O(p_1_in[32]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[33]_i_1 
       (.I0(data_reg[33]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[113]),
        .O(p_1_in[33]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[34]_i_1 
       (.I0(data_reg[34]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[114]),
        .O(p_1_in[34]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[35]_i_1 
       (.I0(data_reg[35]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[115]),
        .O(p_1_in[35]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[36]_i_1 
       (.I0(data_reg[36]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[116]),
        .O(p_1_in[36]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[37]_i_1 
       (.I0(data_reg[37]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[117]),
        .O(p_1_in[37]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[38]_i_1 
       (.I0(data_reg[38]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[118]),
        .O(p_1_in[38]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[39]_i_1 
       (.I0(data_reg[39]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[119]),
        .O(p_1_in[39]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[3]_i_1 
       (.I0(data_reg[3]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[83]),
        .O(p_1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[40]_i_1 
       (.I0(data_reg[40]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[120]),
        .O(p_1_in[40]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[41]_i_1 
       (.I0(data_reg[41]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[121]),
        .O(p_1_in[41]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[42]_i_1 
       (.I0(data_reg[42]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[122]),
        .O(p_1_in[42]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[43]_i_1 
       (.I0(data_reg[43]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[123]),
        .O(p_1_in[43]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[44]_i_1 
       (.I0(data_reg[44]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[124]),
        .O(p_1_in[44]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[45]_i_1 
       (.I0(data_reg[45]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[125]),
        .O(p_1_in[45]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[46]_i_1 
       (.I0(data_reg[46]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[126]),
        .O(p_1_in[46]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[47]_i_1 
       (.I0(data_reg[47]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[127]),
        .O(p_1_in[47]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[48]_i_1 
       (.I0(data_reg[48]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[128]),
        .O(p_1_in[48]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[49]_i_1 
       (.I0(data_reg[49]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[129]),
        .O(p_1_in[49]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[4]_i_1 
       (.I0(data_reg[4]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[84]),
        .O(p_1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[50]_i_1 
       (.I0(data_reg[50]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[130]),
        .O(p_1_in[50]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[51]_i_1 
       (.I0(data_reg[51]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[131]),
        .O(p_1_in[51]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[52]_i_1 
       (.I0(data_reg[52]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[132]),
        .O(p_1_in[52]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[53]_i_1 
       (.I0(data_reg[53]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[133]),
        .O(p_1_in[53]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[54]_i_1 
       (.I0(data_reg[54]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[134]),
        .O(p_1_in[54]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[55]_i_1 
       (.I0(data_reg[55]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[135]),
        .O(p_1_in[55]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[56]_i_1 
       (.I0(data_reg[56]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[136]),
        .O(p_1_in[56]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[57]_i_1 
       (.I0(data_reg[57]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[137]),
        .O(p_1_in[57]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[58]_i_1 
       (.I0(data_reg[58]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[138]),
        .O(p_1_in[58]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[59]_i_1 
       (.I0(data_reg[59]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[139]),
        .O(p_1_in[59]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[5]_i_1 
       (.I0(data_reg[5]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[85]),
        .O(p_1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[60]_i_1 
       (.I0(data_reg[60]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[140]),
        .O(p_1_in[60]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[61]_i_1 
       (.I0(data_reg[61]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[141]),
        .O(p_1_in[61]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[62]_i_1 
       (.I0(data_reg[62]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[142]),
        .O(p_1_in[62]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[63]_i_1 
       (.I0(data_reg[63]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[143]),
        .O(p_1_in[63]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[64]_i_1 
       (.I0(data_reg[64]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[144]),
        .O(p_1_in[64]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[65]_i_1 
       (.I0(data_reg[65]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[145]),
        .O(p_1_in[65]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[66]_i_1 
       (.I0(data_reg[66]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[146]),
        .O(p_1_in[66]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[67]_i_1 
       (.I0(data_reg[67]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[147]),
        .O(p_1_in[67]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[68]_i_1 
       (.I0(data_reg[68]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[148]),
        .O(p_1_in[68]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[69]_i_1 
       (.I0(data_reg[69]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[149]),
        .O(p_1_in[69]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[6]_i_1 
       (.I0(data_reg[6]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[86]),
        .O(p_1_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[70]_i_1 
       (.I0(data_reg[70]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[150]),
        .O(p_1_in[70]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[71]_i_1 
       (.I0(data_reg[71]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[151]),
        .O(p_1_in[71]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[72]_i_1 
       (.I0(data_reg[72]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[152]),
        .O(p_1_in[72]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[73]_i_1 
       (.I0(data_reg[73]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[153]),
        .O(p_1_in[73]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[74]_i_1 
       (.I0(data_reg[74]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[154]),
        .O(p_1_in[74]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[75]_i_1 
       (.I0(data_reg[75]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[155]),
        .O(p_1_in[75]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[76]_i_1 
       (.I0(data_reg[76]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[156]),
        .O(p_1_in[76]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[77]_i_1 
       (.I0(data_reg[77]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[157]),
        .O(p_1_in[77]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[78]_i_1 
       (.I0(data_reg[78]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[158]),
        .O(p_1_in[78]));
  LUT3 #(
    .INIT(8'hBE)) 
    \data_out[79]_i_1 
       (.I0(send_second_reg_n_0),
        .I1(req_toggle),
        .I2(req_seen),
        .O(\data_out[79]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[79]_i_2 
       (.I0(data_reg[79]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[159]),
        .O(p_1_in[79]));
  LUT1 #(
    .INIT(2'h1)) 
    \data_out[79]_i_3 
       (.I0(rst_n),
        .O(\data_out[79]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[7]_i_1 
       (.I0(data_reg[7]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[87]),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[8]_i_1 
       (.I0(data_reg[8]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[88]),
        .O(p_1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[9]_i_1 
       (.I0(data_reg[9]),
        .I1(send_second_reg_n_0),
        .I2(data_reg[89]),
        .O(p_1_in[9]));
  FDCE \data_out_reg[0] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[0]),
        .Q(data_out[0]));
  FDCE \data_out_reg[10] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[10]),
        .Q(data_out[10]));
  FDCE \data_out_reg[11] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[11]),
        .Q(data_out[11]));
  FDCE \data_out_reg[12] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[12]),
        .Q(data_out[12]));
  FDCE \data_out_reg[13] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[13]),
        .Q(data_out[13]));
  FDCE \data_out_reg[14] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[14]),
        .Q(data_out[14]));
  FDCE \data_out_reg[15] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[15]),
        .Q(data_out[15]));
  FDCE \data_out_reg[16] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[16]),
        .Q(data_out[16]));
  FDCE \data_out_reg[17] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[17]),
        .Q(data_out[17]));
  FDCE \data_out_reg[18] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[18]),
        .Q(data_out[18]));
  FDCE \data_out_reg[19] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[19]),
        .Q(data_out[19]));
  FDCE \data_out_reg[1] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[1]),
        .Q(data_out[1]));
  FDCE \data_out_reg[20] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[20]),
        .Q(data_out[20]));
  FDCE \data_out_reg[21] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[21]),
        .Q(data_out[21]));
  FDCE \data_out_reg[22] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[22]),
        .Q(data_out[22]));
  FDCE \data_out_reg[23] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[23]),
        .Q(data_out[23]));
  FDCE \data_out_reg[24] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[24]),
        .Q(data_out[24]));
  FDCE \data_out_reg[25] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[25]),
        .Q(data_out[25]));
  FDCE \data_out_reg[26] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[26]),
        .Q(data_out[26]));
  FDCE \data_out_reg[27] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[27]),
        .Q(data_out[27]));
  FDCE \data_out_reg[28] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[28]),
        .Q(data_out[28]));
  FDCE \data_out_reg[29] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[29]),
        .Q(data_out[29]));
  FDCE \data_out_reg[2] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[2]),
        .Q(data_out[2]));
  FDCE \data_out_reg[30] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[30]),
        .Q(data_out[30]));
  FDCE \data_out_reg[31] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[31]),
        .Q(data_out[31]));
  FDCE \data_out_reg[32] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[32]),
        .Q(data_out[32]));
  FDCE \data_out_reg[33] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[33]),
        .Q(data_out[33]));
  FDCE \data_out_reg[34] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[34]),
        .Q(data_out[34]));
  FDCE \data_out_reg[35] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[35]),
        .Q(data_out[35]));
  FDCE \data_out_reg[36] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[36]),
        .Q(data_out[36]));
  FDCE \data_out_reg[37] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[37]),
        .Q(data_out[37]));
  FDCE \data_out_reg[38] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[38]),
        .Q(data_out[38]));
  FDCE \data_out_reg[39] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[39]),
        .Q(data_out[39]));
  FDCE \data_out_reg[3] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[3]),
        .Q(data_out[3]));
  FDCE \data_out_reg[40] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[40]),
        .Q(data_out[40]));
  FDCE \data_out_reg[41] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[41]),
        .Q(data_out[41]));
  FDCE \data_out_reg[42] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[42]),
        .Q(data_out[42]));
  FDCE \data_out_reg[43] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[43]),
        .Q(data_out[43]));
  FDCE \data_out_reg[44] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[44]),
        .Q(data_out[44]));
  FDCE \data_out_reg[45] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[45]),
        .Q(data_out[45]));
  FDCE \data_out_reg[46] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[46]),
        .Q(data_out[46]));
  FDCE \data_out_reg[47] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[47]),
        .Q(data_out[47]));
  FDCE \data_out_reg[48] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[48]),
        .Q(data_out[48]));
  FDCE \data_out_reg[49] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[49]),
        .Q(data_out[49]));
  FDCE \data_out_reg[4] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[4]),
        .Q(data_out[4]));
  FDCE \data_out_reg[50] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[50]),
        .Q(data_out[50]));
  FDCE \data_out_reg[51] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[51]),
        .Q(data_out[51]));
  FDCE \data_out_reg[52] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[52]),
        .Q(data_out[52]));
  FDCE \data_out_reg[53] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[53]),
        .Q(data_out[53]));
  FDCE \data_out_reg[54] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[54]),
        .Q(data_out[54]));
  FDCE \data_out_reg[55] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[55]),
        .Q(data_out[55]));
  FDCE \data_out_reg[56] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[56]),
        .Q(data_out[56]));
  FDCE \data_out_reg[57] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[57]),
        .Q(data_out[57]));
  FDCE \data_out_reg[58] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[58]),
        .Q(data_out[58]));
  FDCE \data_out_reg[59] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[59]),
        .Q(data_out[59]));
  FDCE \data_out_reg[5] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[5]),
        .Q(data_out[5]));
  FDCE \data_out_reg[60] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[60]),
        .Q(data_out[60]));
  FDCE \data_out_reg[61] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[61]),
        .Q(data_out[61]));
  FDCE \data_out_reg[62] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[62]),
        .Q(data_out[62]));
  FDCE \data_out_reg[63] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[63]),
        .Q(data_out[63]));
  FDCE \data_out_reg[64] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[64]),
        .Q(data_out[64]));
  FDCE \data_out_reg[65] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[65]),
        .Q(data_out[65]));
  FDCE \data_out_reg[66] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[66]),
        .Q(data_out[66]));
  FDCE \data_out_reg[67] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[67]),
        .Q(data_out[67]));
  FDCE \data_out_reg[68] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[68]),
        .Q(data_out[68]));
  FDCE \data_out_reg[69] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[69]),
        .Q(data_out[69]));
  FDCE \data_out_reg[6] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[6]),
        .Q(data_out[6]));
  FDCE \data_out_reg[70] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[70]),
        .Q(data_out[70]));
  FDCE \data_out_reg[71] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[71]),
        .Q(data_out[71]));
  FDCE \data_out_reg[72] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[72]),
        .Q(data_out[72]));
  FDCE \data_out_reg[73] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[73]),
        .Q(data_out[73]));
  FDCE \data_out_reg[74] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[74]),
        .Q(data_out[74]));
  FDCE \data_out_reg[75] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[75]),
        .Q(data_out[75]));
  FDCE \data_out_reg[76] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[76]),
        .Q(data_out[76]));
  FDCE \data_out_reg[77] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[77]),
        .Q(data_out[77]));
  FDCE \data_out_reg[78] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[78]),
        .Q(data_out[78]));
  FDCE \data_out_reg[79] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[79]),
        .Q(data_out[79]));
  FDCE \data_out_reg[7] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[7]),
        .Q(data_out[7]));
  FDCE \data_out_reg[8] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[8]),
        .Q(data_out[8]));
  FDCE \data_out_reg[9] 
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_1_in[9]),
        .Q(data_out[9]));
  FDCE \data_reg_reg[0] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[0]),
        .Q(data_reg[0]));
  FDCE \data_reg_reg[100] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[100]),
        .Q(data_reg[100]));
  FDCE \data_reg_reg[101] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[101]),
        .Q(data_reg[101]));
  FDCE \data_reg_reg[102] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[102]),
        .Q(data_reg[102]));
  FDCE \data_reg_reg[103] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[103]),
        .Q(data_reg[103]));
  FDCE \data_reg_reg[104] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[104]),
        .Q(data_reg[104]));
  FDCE \data_reg_reg[105] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[105]),
        .Q(data_reg[105]));
  FDCE \data_reg_reg[106] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[106]),
        .Q(data_reg[106]));
  FDCE \data_reg_reg[107] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[107]),
        .Q(data_reg[107]));
  FDCE \data_reg_reg[108] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[108]),
        .Q(data_reg[108]));
  FDCE \data_reg_reg[109] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[109]),
        .Q(data_reg[109]));
  FDCE \data_reg_reg[10] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[10]),
        .Q(data_reg[10]));
  FDCE \data_reg_reg[110] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[110]),
        .Q(data_reg[110]));
  FDCE \data_reg_reg[111] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[111]),
        .Q(data_reg[111]));
  FDCE \data_reg_reg[112] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[112]),
        .Q(data_reg[112]));
  FDCE \data_reg_reg[113] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[113]),
        .Q(data_reg[113]));
  FDCE \data_reg_reg[114] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[114]),
        .Q(data_reg[114]));
  FDCE \data_reg_reg[115] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[115]),
        .Q(data_reg[115]));
  FDCE \data_reg_reg[116] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[116]),
        .Q(data_reg[116]));
  FDCE \data_reg_reg[117] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[117]),
        .Q(data_reg[117]));
  FDCE \data_reg_reg[118] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[118]),
        .Q(data_reg[118]));
  FDCE \data_reg_reg[119] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[119]),
        .Q(data_reg[119]));
  FDCE \data_reg_reg[11] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[11]),
        .Q(data_reg[11]));
  FDCE \data_reg_reg[120] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[120]),
        .Q(data_reg[120]));
  FDCE \data_reg_reg[121] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[121]),
        .Q(data_reg[121]));
  FDCE \data_reg_reg[122] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[122]),
        .Q(data_reg[122]));
  FDCE \data_reg_reg[123] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[123]),
        .Q(data_reg[123]));
  FDCE \data_reg_reg[124] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[124]),
        .Q(data_reg[124]));
  FDCE \data_reg_reg[125] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[125]),
        .Q(data_reg[125]));
  FDCE \data_reg_reg[126] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[126]),
        .Q(data_reg[126]));
  FDCE \data_reg_reg[127] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[127]),
        .Q(data_reg[127]));
  FDCE \data_reg_reg[128] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[128]),
        .Q(data_reg[128]));
  FDCE \data_reg_reg[129] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[129]),
        .Q(data_reg[129]));
  FDCE \data_reg_reg[12] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[12]),
        .Q(data_reg[12]));
  FDCE \data_reg_reg[130] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[130]),
        .Q(data_reg[130]));
  FDCE \data_reg_reg[131] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[131]),
        .Q(data_reg[131]));
  FDCE \data_reg_reg[132] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[132]),
        .Q(data_reg[132]));
  FDCE \data_reg_reg[133] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[133]),
        .Q(data_reg[133]));
  FDCE \data_reg_reg[134] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[134]),
        .Q(data_reg[134]));
  FDCE \data_reg_reg[135] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[135]),
        .Q(data_reg[135]));
  FDCE \data_reg_reg[136] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[136]),
        .Q(data_reg[136]));
  FDCE \data_reg_reg[137] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[137]),
        .Q(data_reg[137]));
  FDCE \data_reg_reg[138] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[138]),
        .Q(data_reg[138]));
  FDCE \data_reg_reg[139] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[139]),
        .Q(data_reg[139]));
  FDCE \data_reg_reg[13] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[13]),
        .Q(data_reg[13]));
  FDCE \data_reg_reg[140] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[140]),
        .Q(data_reg[140]));
  FDCE \data_reg_reg[141] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[141]),
        .Q(data_reg[141]));
  FDCE \data_reg_reg[142] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[142]),
        .Q(data_reg[142]));
  FDCE \data_reg_reg[143] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[143]),
        .Q(data_reg[143]));
  FDCE \data_reg_reg[144] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[144]),
        .Q(data_reg[144]));
  FDCE \data_reg_reg[145] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[145]),
        .Q(data_reg[145]));
  FDCE \data_reg_reg[146] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[146]),
        .Q(data_reg[146]));
  FDCE \data_reg_reg[147] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[147]),
        .Q(data_reg[147]));
  FDCE \data_reg_reg[148] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[148]),
        .Q(data_reg[148]));
  FDCE \data_reg_reg[149] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[149]),
        .Q(data_reg[149]));
  FDCE \data_reg_reg[14] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[14]),
        .Q(data_reg[14]));
  FDCE \data_reg_reg[150] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[150]),
        .Q(data_reg[150]));
  FDCE \data_reg_reg[151] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[151]),
        .Q(data_reg[151]));
  FDCE \data_reg_reg[152] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[152]),
        .Q(data_reg[152]));
  FDCE \data_reg_reg[153] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[153]),
        .Q(data_reg[153]));
  FDCE \data_reg_reg[154] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[154]),
        .Q(data_reg[154]));
  FDCE \data_reg_reg[155] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[155]),
        .Q(data_reg[155]));
  FDCE \data_reg_reg[156] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[156]),
        .Q(data_reg[156]));
  FDCE \data_reg_reg[157] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[157]),
        .Q(data_reg[157]));
  FDCE \data_reg_reg[158] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[158]),
        .Q(data_reg[158]));
  FDCE \data_reg_reg[159] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[159]),
        .Q(data_reg[159]));
  FDCE \data_reg_reg[15] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[15]),
        .Q(data_reg[15]));
  FDCE \data_reg_reg[16] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[16]),
        .Q(data_reg[16]));
  FDCE \data_reg_reg[17] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[17]),
        .Q(data_reg[17]));
  FDCE \data_reg_reg[18] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[18]),
        .Q(data_reg[18]));
  FDCE \data_reg_reg[19] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[19]),
        .Q(data_reg[19]));
  FDCE \data_reg_reg[1] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[1]),
        .Q(data_reg[1]));
  FDCE \data_reg_reg[20] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[20]),
        .Q(data_reg[20]));
  FDCE \data_reg_reg[21] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[21]),
        .Q(data_reg[21]));
  FDCE \data_reg_reg[22] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[22]),
        .Q(data_reg[22]));
  FDCE \data_reg_reg[23] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[23]),
        .Q(data_reg[23]));
  FDCE \data_reg_reg[24] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[24]),
        .Q(data_reg[24]));
  FDCE \data_reg_reg[25] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[25]),
        .Q(data_reg[25]));
  FDCE \data_reg_reg[26] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[26]),
        .Q(data_reg[26]));
  FDCE \data_reg_reg[27] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[27]),
        .Q(data_reg[27]));
  FDCE \data_reg_reg[28] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[28]),
        .Q(data_reg[28]));
  FDCE \data_reg_reg[29] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[29]),
        .Q(data_reg[29]));
  FDCE \data_reg_reg[2] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[2]),
        .Q(data_reg[2]));
  FDCE \data_reg_reg[30] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[30]),
        .Q(data_reg[30]));
  FDCE \data_reg_reg[31] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[31]),
        .Q(data_reg[31]));
  FDCE \data_reg_reg[32] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[32]),
        .Q(data_reg[32]));
  FDCE \data_reg_reg[33] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[33]),
        .Q(data_reg[33]));
  FDCE \data_reg_reg[34] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[34]),
        .Q(data_reg[34]));
  FDCE \data_reg_reg[35] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[35]),
        .Q(data_reg[35]));
  FDCE \data_reg_reg[36] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[36]),
        .Q(data_reg[36]));
  FDCE \data_reg_reg[37] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[37]),
        .Q(data_reg[37]));
  FDCE \data_reg_reg[38] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[38]),
        .Q(data_reg[38]));
  FDCE \data_reg_reg[39] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[39]),
        .Q(data_reg[39]));
  FDCE \data_reg_reg[3] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[3]),
        .Q(data_reg[3]));
  FDCE \data_reg_reg[40] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[40]),
        .Q(data_reg[40]));
  FDCE \data_reg_reg[41] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[41]),
        .Q(data_reg[41]));
  FDCE \data_reg_reg[42] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[42]),
        .Q(data_reg[42]));
  FDCE \data_reg_reg[43] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[43]),
        .Q(data_reg[43]));
  FDCE \data_reg_reg[44] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[44]),
        .Q(data_reg[44]));
  FDCE \data_reg_reg[45] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[45]),
        .Q(data_reg[45]));
  FDCE \data_reg_reg[46] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[46]),
        .Q(data_reg[46]));
  FDCE \data_reg_reg[47] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[47]),
        .Q(data_reg[47]));
  FDCE \data_reg_reg[48] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[48]),
        .Q(data_reg[48]));
  FDCE \data_reg_reg[49] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[49]),
        .Q(data_reg[49]));
  FDCE \data_reg_reg[4] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[4]),
        .Q(data_reg[4]));
  FDCE \data_reg_reg[50] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[50]),
        .Q(data_reg[50]));
  FDCE \data_reg_reg[51] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[51]),
        .Q(data_reg[51]));
  FDCE \data_reg_reg[52] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[52]),
        .Q(data_reg[52]));
  FDCE \data_reg_reg[53] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[53]),
        .Q(data_reg[53]));
  FDCE \data_reg_reg[54] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[54]),
        .Q(data_reg[54]));
  FDCE \data_reg_reg[55] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[55]),
        .Q(data_reg[55]));
  FDCE \data_reg_reg[56] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[56]),
        .Q(data_reg[56]));
  FDCE \data_reg_reg[57] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[57]),
        .Q(data_reg[57]));
  FDCE \data_reg_reg[58] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[58]),
        .Q(data_reg[58]));
  FDCE \data_reg_reg[59] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[59]),
        .Q(data_reg[59]));
  FDCE \data_reg_reg[5] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[5]),
        .Q(data_reg[5]));
  FDCE \data_reg_reg[60] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[60]),
        .Q(data_reg[60]));
  FDCE \data_reg_reg[61] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[61]),
        .Q(data_reg[61]));
  FDCE \data_reg_reg[62] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[62]),
        .Q(data_reg[62]));
  FDCE \data_reg_reg[63] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[63]),
        .Q(data_reg[63]));
  FDCE \data_reg_reg[64] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[64]),
        .Q(data_reg[64]));
  FDCE \data_reg_reg[65] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[65]),
        .Q(data_reg[65]));
  FDCE \data_reg_reg[66] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[66]),
        .Q(data_reg[66]));
  FDCE \data_reg_reg[67] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[67]),
        .Q(data_reg[67]));
  FDCE \data_reg_reg[68] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[68]),
        .Q(data_reg[68]));
  FDCE \data_reg_reg[69] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[69]),
        .Q(data_reg[69]));
  FDCE \data_reg_reg[6] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[6]),
        .Q(data_reg[6]));
  FDCE \data_reg_reg[70] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[70]),
        .Q(data_reg[70]));
  FDCE \data_reg_reg[71] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[71]),
        .Q(data_reg[71]));
  FDCE \data_reg_reg[72] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[72]),
        .Q(data_reg[72]));
  FDCE \data_reg_reg[73] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[73]),
        .Q(data_reg[73]));
  FDCE \data_reg_reg[74] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[74]),
        .Q(data_reg[74]));
  FDCE \data_reg_reg[75] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[75]),
        .Q(data_reg[75]));
  FDCE \data_reg_reg[76] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[76]),
        .Q(data_reg[76]));
  FDCE \data_reg_reg[77] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[77]),
        .Q(data_reg[77]));
  FDCE \data_reg_reg[78] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[78]),
        .Q(data_reg[78]));
  FDCE \data_reg_reg[79] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[79]),
        .Q(data_reg[79]));
  FDCE \data_reg_reg[7] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[7]),
        .Q(data_reg[7]));
  FDCE \data_reg_reg[80] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[80]),
        .Q(data_reg[80]));
  FDCE \data_reg_reg[81] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[81]),
        .Q(data_reg[81]));
  FDCE \data_reg_reg[82] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[82]),
        .Q(data_reg[82]));
  FDCE \data_reg_reg[83] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[83]),
        .Q(data_reg[83]));
  FDCE \data_reg_reg[84] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[84]),
        .Q(data_reg[84]));
  FDCE \data_reg_reg[85] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[85]),
        .Q(data_reg[85]));
  FDCE \data_reg_reg[86] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[86]),
        .Q(data_reg[86]));
  FDCE \data_reg_reg[87] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[87]),
        .Q(data_reg[87]));
  FDCE \data_reg_reg[88] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[88]),
        .Q(data_reg[88]));
  FDCE \data_reg_reg[89] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[89]),
        .Q(data_reg[89]));
  FDCE \data_reg_reg[8] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[8]),
        .Q(data_reg[8]));
  FDCE \data_reg_reg[90] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[90]),
        .Q(data_reg[90]));
  FDCE \data_reg_reg[91] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[91]),
        .Q(data_reg[91]));
  FDCE \data_reg_reg[92] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[92]),
        .Q(data_reg[92]));
  FDCE \data_reg_reg[93] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[93]),
        .Q(data_reg[93]));
  FDCE \data_reg_reg[94] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[94]),
        .Q(data_reg[94]));
  FDCE \data_reg_reg[95] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[95]),
        .Q(data_reg[95]));
  FDCE \data_reg_reg[96] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[96]),
        .Q(data_reg[96]));
  FDCE \data_reg_reg[97] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[97]),
        .Q(data_reg[97]));
  FDCE \data_reg_reg[98] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[98]),
        .Q(data_reg[98]));
  FDCE \data_reg_reg[99] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[99]),
        .Q(data_reg[99]));
  FDCE \data_reg_reg[9] 
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(data_in[9]),
        .Q(data_reg[9]));
  FDCE data_valid_out_reg
       (.C(clk_80),
        .CE(1'b1),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(\data_out[79]_i_1_n_0 ),
        .Q(data_valid_out));
  LUT3 #(
    .INIT(8'hCA)) 
    req_seen_i_1
       (.I0(req_toggle),
        .I1(req_seen),
        .I2(send_second_reg_n_0),
        .O(req_seen_i_1_n_0));
  FDCE req_seen_reg
       (.C(clk_80),
        .CE(1'b1),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(req_seen_i_1_n_0),
        .Q(req_seen));
  LUT1 #(
    .INIT(2'h1)) 
    req_toggle_i_1
       (.I0(req_toggle),
        .O(p_0_in));
  FDCE req_toggle_reg
       (.C(clk_160),
        .CE(data_valid),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(p_0_in),
        .Q(req_toggle));
  LUT3 #(
    .INIT(8'h06)) 
    send_second_i_1
       (.I0(req_toggle),
        .I1(req_seen),
        .I2(send_second_reg_n_0),
        .O(req_seen_0));
  FDCE send_second_reg
       (.C(clk_80),
        .CE(\data_out[79]_i_1_n_0 ),
        .CLR(\data_out[79]_i_3_n_0 ),
        .D(req_seen_0),
        .Q(send_second_reg_n_0));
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
