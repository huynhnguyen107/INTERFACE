// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Wed Nov 11 11:07:19 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {d:/FPGA/Vivaldo
//               Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_cpri_fra_re_0_0/full_cpri_cpri_fra_re_0_0_sim_netlist.v}
// Design      : full_cpri_cpri_fra_re_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "full_cpri_cpri_fra_re_0_0,cpri_fra_re,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "cpri_fra_re,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module full_cpri_cpri_fra_re_0_0
   (clk,
    rst_n,
    rx_valid,
    rx_word,
    sync_locked,
    rx_w_index,
    rx_x_index,
    rx_z_index,
    iq_valid,
    i0,
    q0,
    i1,
    q1,
    i2,
    q2,
    i3,
    q3,
    frame_error_count);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 61440000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_cpri_clk_wiz_0_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  input rx_valid;
  input [127:0]rx_word;
  output sync_locked;
  output [3:0]rx_w_index;
  output [7:0]rx_x_index;
  output [7:0]rx_z_index;
  output iq_valid;
  output [15:0]i0;
  output [15:0]q0;
  output [15:0]i1;
  output [15:0]q1;
  output [15:0]i2;
  output [15:0]q2;
  output [15:0]i3;
  output [15:0]q3;
  output [31:0]frame_error_count;

  wire clk;
  wire [31:0]frame_error_count;
  wire [15:0]i0;
  wire [15:0]i1;
  wire [15:0]i2;
  wire [15:0]i3;
  wire iq_valid;
  wire [15:0]q0;
  wire [15:0]q1;
  wire [15:0]q2;
  wire [15:0]q3;
  wire rst_n;
  wire rx_valid;
  wire [3:0]rx_w_index;
  wire [127:0]rx_word;
  wire [7:0]rx_x_index;
  wire [7:0]rx_z_index;
  wire sync_locked;

  full_cpri_cpri_fra_re_0_0_cpri_fra_re inst
       (.clk(clk),
        .frame_error_count(frame_error_count),
        .i0(i0),
        .i1(i1),
        .i2(i2),
        .i3(i3),
        .iq_valid(iq_valid),
        .q0(q0),
        .q1(q1),
        .q2(q2),
        .q3(q3),
        .rst_n(rst_n),
        .rx_valid(rx_valid),
        .rx_w_index(rx_w_index),
        .rx_word(rx_word),
        .rx_x_index(rx_x_index),
        .rx_z_index(rx_z_index),
        .sync_locked_reg_0(sync_locked));
endmodule

(* ORIG_REF_NAME = "cpri_fra_re" *) 
module full_cpri_cpri_fra_re_0_0_cpri_fra_re
   (sync_locked_reg_0,
    rx_w_index,
    rx_x_index,
    rx_z_index,
    iq_valid,
    i0,
    q0,
    i1,
    q1,
    i2,
    q2,
    i3,
    q3,
    frame_error_count,
    clk,
    rx_word,
    rx_valid,
    rst_n);
  output sync_locked_reg_0;
  output [3:0]rx_w_index;
  output [7:0]rx_x_index;
  output [7:0]rx_z_index;
  output iq_valid;
  output [15:0]i0;
  output [15:0]q0;
  output [15:0]i1;
  output [15:0]q1;
  output [15:0]i2;
  output [15:0]q2;
  output [15:0]i3;
  output [15:0]q3;
  output [31:0]frame_error_count;
  input clk;
  input [127:0]rx_word;
  input rx_valid;
  input rst_n;

  wire clk;
  wire \expected_w[0]_i_1_n_0 ;
  wire \expected_w[1]_i_1_n_0 ;
  wire \expected_w[2]_i_1_n_0 ;
  wire \expected_w[3]_i_1_n_0 ;
  wire \expected_w_reg_n_0_[0] ;
  wire \expected_w_reg_n_0_[1] ;
  wire \expected_w_reg_n_0_[2] ;
  wire \expected_w_reg_n_0_[3] ;
  wire [7:0]expected_x;
  wire \expected_x[1]_i_1_n_0 ;
  wire \expected_x[5]_i_2_n_0 ;
  wire \expected_x[7]_i_3_n_0 ;
  wire \expected_x[7]_i_4_n_0 ;
  wire expected_x_0;
  wire [7:0]expected_z;
  wire \expected_z[0]_i_1_n_0 ;
  wire \expected_z[1]_i_1_n_0 ;
  wire \expected_z[2]_i_1_n_0 ;
  wire \expected_z[3]_i_1_n_0 ;
  wire \expected_z[4]_i_1_n_0 ;
  wire \expected_z[5]_i_1_n_0 ;
  wire \expected_z[6]_i_1_n_0 ;
  wire \expected_z[6]_i_2_n_0 ;
  wire \expected_z[7]_i_1_n_0 ;
  wire \expected_z[7]_i_2_n_0 ;
  wire \expected_z[7]_i_3_n_0 ;
  wire \expected_z[7]_i_4_n_0 ;
  wire \expected_z[7]_i_5_n_0 ;
  wire [31:0]frame_error_count;
  wire \frame_error_count[31]_i_1_n_0 ;
  wire \frame_error_count[31]_i_3_n_0 ;
  wire \frame_error_count[31]_i_4_n_0 ;
  wire \frame_error_count[7]_i_2_n_0 ;
  wire \frame_error_count_reg[15]_i_1_n_0 ;
  wire \frame_error_count_reg[15]_i_1_n_1 ;
  wire \frame_error_count_reg[15]_i_1_n_10 ;
  wire \frame_error_count_reg[15]_i_1_n_11 ;
  wire \frame_error_count_reg[15]_i_1_n_12 ;
  wire \frame_error_count_reg[15]_i_1_n_13 ;
  wire \frame_error_count_reg[15]_i_1_n_14 ;
  wire \frame_error_count_reg[15]_i_1_n_15 ;
  wire \frame_error_count_reg[15]_i_1_n_2 ;
  wire \frame_error_count_reg[15]_i_1_n_3 ;
  wire \frame_error_count_reg[15]_i_1_n_4 ;
  wire \frame_error_count_reg[15]_i_1_n_5 ;
  wire \frame_error_count_reg[15]_i_1_n_6 ;
  wire \frame_error_count_reg[15]_i_1_n_7 ;
  wire \frame_error_count_reg[15]_i_1_n_8 ;
  wire \frame_error_count_reg[15]_i_1_n_9 ;
  wire \frame_error_count_reg[23]_i_1_n_0 ;
  wire \frame_error_count_reg[23]_i_1_n_1 ;
  wire \frame_error_count_reg[23]_i_1_n_10 ;
  wire \frame_error_count_reg[23]_i_1_n_11 ;
  wire \frame_error_count_reg[23]_i_1_n_12 ;
  wire \frame_error_count_reg[23]_i_1_n_13 ;
  wire \frame_error_count_reg[23]_i_1_n_14 ;
  wire \frame_error_count_reg[23]_i_1_n_15 ;
  wire \frame_error_count_reg[23]_i_1_n_2 ;
  wire \frame_error_count_reg[23]_i_1_n_3 ;
  wire \frame_error_count_reg[23]_i_1_n_4 ;
  wire \frame_error_count_reg[23]_i_1_n_5 ;
  wire \frame_error_count_reg[23]_i_1_n_6 ;
  wire \frame_error_count_reg[23]_i_1_n_7 ;
  wire \frame_error_count_reg[23]_i_1_n_8 ;
  wire \frame_error_count_reg[23]_i_1_n_9 ;
  wire \frame_error_count_reg[31]_i_2_n_1 ;
  wire \frame_error_count_reg[31]_i_2_n_10 ;
  wire \frame_error_count_reg[31]_i_2_n_11 ;
  wire \frame_error_count_reg[31]_i_2_n_12 ;
  wire \frame_error_count_reg[31]_i_2_n_13 ;
  wire \frame_error_count_reg[31]_i_2_n_14 ;
  wire \frame_error_count_reg[31]_i_2_n_15 ;
  wire \frame_error_count_reg[31]_i_2_n_2 ;
  wire \frame_error_count_reg[31]_i_2_n_3 ;
  wire \frame_error_count_reg[31]_i_2_n_4 ;
  wire \frame_error_count_reg[31]_i_2_n_5 ;
  wire \frame_error_count_reg[31]_i_2_n_6 ;
  wire \frame_error_count_reg[31]_i_2_n_7 ;
  wire \frame_error_count_reg[31]_i_2_n_8 ;
  wire \frame_error_count_reg[31]_i_2_n_9 ;
  wire \frame_error_count_reg[7]_i_1_n_0 ;
  wire \frame_error_count_reg[7]_i_1_n_1 ;
  wire \frame_error_count_reg[7]_i_1_n_10 ;
  wire \frame_error_count_reg[7]_i_1_n_11 ;
  wire \frame_error_count_reg[7]_i_1_n_12 ;
  wire \frame_error_count_reg[7]_i_1_n_13 ;
  wire \frame_error_count_reg[7]_i_1_n_14 ;
  wire \frame_error_count_reg[7]_i_1_n_15 ;
  wire \frame_error_count_reg[7]_i_1_n_2 ;
  wire \frame_error_count_reg[7]_i_1_n_3 ;
  wire \frame_error_count_reg[7]_i_1_n_4 ;
  wire \frame_error_count_reg[7]_i_1_n_5 ;
  wire \frame_error_count_reg[7]_i_1_n_6 ;
  wire \frame_error_count_reg[7]_i_1_n_7 ;
  wire \frame_error_count_reg[7]_i_1_n_8 ;
  wire \frame_error_count_reg[7]_i_1_n_9 ;
  wire [15:0]i0;
  wire [15:0]i1;
  wire [15:0]i2;
  wire [15:0]i3;
  wire iq_valid;
  wire iq_valid_i_1_n_0;
  wire [7:0]p_0_in;
  wire [15:0]q0;
  wire [15:0]q1;
  wire [15:0]q2;
  wire [15:0]q3;
  wire rst_n;
  wire rx_valid;
  wire [3:0]rx_w_index;
  wire \rx_w_index[0]_i_1_n_0 ;
  wire \rx_w_index[1]_i_1_n_0 ;
  wire \rx_w_index[2]_i_1_n_0 ;
  wire \rx_w_index[3]_i_1_n_0 ;
  wire \rx_w_index[3]_i_2_n_0 ;
  wire \rx_w_index[3]_i_3_n_0 ;
  wire \rx_w_index[3]_i_4_n_0 ;
  wire [127:0]rx_word;
  wire [7:0]rx_x_index;
  wire \rx_x_index[0]_i_1_n_0 ;
  wire \rx_x_index[1]_i_1_n_0 ;
  wire \rx_x_index[2]_i_1_n_0 ;
  wire \rx_x_index[3]_i_1_n_0 ;
  wire \rx_x_index[4]_i_1_n_0 ;
  wire \rx_x_index[5]_i_1_n_0 ;
  wire \rx_x_index[6]_i_1_n_0 ;
  wire \rx_x_index[7]_i_1_n_0 ;
  wire [7:0]rx_z_index;
  wire \rx_z_index[0]_i_1_n_0 ;
  wire \rx_z_index[1]_i_1_n_0 ;
  wire \rx_z_index[2]_i_1_n_0 ;
  wire \rx_z_index[3]_i_1_n_0 ;
  wire \rx_z_index[4]_i_1_n_0 ;
  wire \rx_z_index[5]_i_1_n_0 ;
  wire \rx_z_index[6]_i_1_n_0 ;
  wire \rx_z_index[7]_i_1_n_0 ;
  wire sync_locked_i_1_n_0;
  wire sync_locked_i_2_n_0;
  wire sync_locked_i_3_n_0;
  wire sync_locked_i_4_n_0;
  wire sync_locked_i_5_n_0;
  wire sync_locked_i_6_n_0;
  wire sync_locked_i_7_n_0;
  wire sync_locked_i_8_n_0;
  wire sync_locked_i_9_n_0;
  wire sync_locked_reg_0;
  wire [7:7]\NLW_frame_error_count_reg[31]_i_2_CO_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \expected_w[0]_i_1 
       (.I0(\expected_w_reg_n_0_[0] ),
        .I1(sync_locked_reg_0),
        .O(\expected_w[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \expected_w[1]_i_1 
       (.I0(\expected_w_reg_n_0_[1] ),
        .I1(\expected_w_reg_n_0_[0] ),
        .I2(sync_locked_reg_0),
        .O(\expected_w[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \expected_w[2]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(\expected_w_reg_n_0_[0] ),
        .I2(\expected_w_reg_n_0_[1] ),
        .I3(\expected_w_reg_n_0_[2] ),
        .O(\expected_w[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \expected_w[3]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(\expected_w_reg_n_0_[1] ),
        .I2(\expected_w_reg_n_0_[0] ),
        .I3(\expected_w_reg_n_0_[2] ),
        .I4(\expected_w_reg_n_0_[3] ),
        .O(\expected_w[3]_i_1_n_0 ));
  FDCE \expected_w_reg[0] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\expected_w[0]_i_1_n_0 ),
        .Q(\expected_w_reg_n_0_[0] ));
  FDCE \expected_w_reg[1] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\expected_w[1]_i_1_n_0 ),
        .Q(\expected_w_reg_n_0_[1] ));
  FDCE \expected_w_reg[2] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\expected_w[2]_i_1_n_0 ),
        .Q(\expected_w_reg_n_0_[2] ));
  FDCE \expected_w_reg[3] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\expected_w[3]_i_1_n_0 ),
        .Q(\expected_w_reg_n_0_[3] ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \expected_x[0]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(expected_x[0]),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \expected_x[1]_i_1 
       (.I0(expected_x[1]),
        .I1(expected_x[0]),
        .I2(sync_locked_reg_0),
        .O(\expected_x[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \expected_x[2]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(expected_x[0]),
        .I2(expected_x[1]),
        .I3(expected_x[2]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \expected_x[3]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(expected_x[1]),
        .I2(expected_x[0]),
        .I3(expected_x[2]),
        .I4(expected_x[3]),
        .O(p_0_in[3]));
  LUT6 #(
    .INIT(64'h2AAAAAAA80000000)) 
    \expected_x[4]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(expected_x[2]),
        .I2(expected_x[0]),
        .I3(expected_x[1]),
        .I4(expected_x[3]),
        .I5(expected_x[4]),
        .O(p_0_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \expected_x[5]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(\expected_x[5]_i_2_n_0 ),
        .I2(expected_x[5]),
        .O(p_0_in[5]));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \expected_x[5]_i_2 
       (.I0(expected_x[3]),
        .I1(expected_x[1]),
        .I2(expected_x[0]),
        .I3(expected_x[2]),
        .I4(expected_x[4]),
        .O(\expected_x[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \expected_x[6]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(\expected_x[7]_i_4_n_0 ),
        .I2(expected_x[6]),
        .O(p_0_in[6]));
  LUT6 #(
    .INIT(64'h0010F01000100010)) 
    \expected_x[7]_i_1 
       (.I0(\rx_w_index[3]_i_4_n_0 ),
        .I1(\rx_w_index[3]_i_3_n_0 ),
        .I2(rx_valid),
        .I3(sync_locked_reg_0),
        .I4(\expected_x[7]_i_3_n_0 ),
        .I5(\expected_w_reg_n_0_[3] ),
        .O(expected_x_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hA208)) 
    \expected_x[7]_i_2 
       (.I0(sync_locked_reg_0),
        .I1(expected_x[6]),
        .I2(\expected_x[7]_i_4_n_0 ),
        .I3(expected_x[7]),
        .O(p_0_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \expected_x[7]_i_3 
       (.I0(\expected_w_reg_n_0_[1] ),
        .I1(\expected_w_reg_n_0_[0] ),
        .I2(\expected_w_reg_n_0_[2] ),
        .O(\expected_x[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \expected_x[7]_i_4 
       (.I0(expected_x[4]),
        .I1(expected_x[2]),
        .I2(expected_x[0]),
        .I3(expected_x[1]),
        .I4(expected_x[3]),
        .I5(expected_x[5]),
        .O(\expected_x[7]_i_4_n_0 ));
  FDCE \expected_x_reg[0] 
       (.C(clk),
        .CE(expected_x_0),
        .CLR(sync_locked_i_2_n_0),
        .D(p_0_in[0]),
        .Q(expected_x[0]));
  FDCE \expected_x_reg[1] 
       (.C(clk),
        .CE(expected_x_0),
        .CLR(sync_locked_i_2_n_0),
        .D(\expected_x[1]_i_1_n_0 ),
        .Q(expected_x[1]));
  FDCE \expected_x_reg[2] 
       (.C(clk),
        .CE(expected_x_0),
        .CLR(sync_locked_i_2_n_0),
        .D(p_0_in[2]),
        .Q(expected_x[2]));
  FDCE \expected_x_reg[3] 
       (.C(clk),
        .CE(expected_x_0),
        .CLR(sync_locked_i_2_n_0),
        .D(p_0_in[3]),
        .Q(expected_x[3]));
  FDCE \expected_x_reg[4] 
       (.C(clk),
        .CE(expected_x_0),
        .CLR(sync_locked_i_2_n_0),
        .D(p_0_in[4]),
        .Q(expected_x[4]));
  FDCE \expected_x_reg[5] 
       (.C(clk),
        .CE(expected_x_0),
        .CLR(sync_locked_i_2_n_0),
        .D(p_0_in[5]),
        .Q(expected_x[5]));
  FDCE \expected_x_reg[6] 
       (.C(clk),
        .CE(expected_x_0),
        .CLR(sync_locked_i_2_n_0),
        .D(p_0_in[6]),
        .Q(expected_x[6]));
  FDCE \expected_x_reg[7] 
       (.C(clk),
        .CE(expected_x_0),
        .CLR(sync_locked_i_2_n_0),
        .D(p_0_in[7]),
        .Q(expected_x[7]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h5C)) 
    \expected_z[0]_i_1 
       (.I0(expected_z[0]),
        .I1(rx_word[112]),
        .I2(sync_locked_reg_0),
        .O(\expected_z[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h28FF2800)) 
    \expected_z[1]_i_1 
       (.I0(\expected_z[7]_i_3_n_0 ),
        .I1(expected_z[0]),
        .I2(expected_z[1]),
        .I3(sync_locked_reg_0),
        .I4(rx_word[113]),
        .O(\expected_z[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2A80FFFF2A800000)) 
    \expected_z[2]_i_1 
       (.I0(\expected_z[7]_i_3_n_0 ),
        .I1(expected_z[1]),
        .I2(expected_z[0]),
        .I3(expected_z[2]),
        .I4(sync_locked_reg_0),
        .I5(rx_word[114]),
        .O(\expected_z[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAFFFF6AAA0000)) 
    \expected_z[3]_i_1 
       (.I0(expected_z[3]),
        .I1(expected_z[0]),
        .I2(expected_z[1]),
        .I3(expected_z[2]),
        .I4(sync_locked_reg_0),
        .I5(rx_word[115]),
        .O(\expected_z[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h82FF8200)) 
    \expected_z[4]_i_1 
       (.I0(\expected_z[7]_i_3_n_0 ),
        .I1(\expected_z[6]_i_2_n_0 ),
        .I2(expected_z[4]),
        .I3(sync_locked_reg_0),
        .I4(rx_word[116]),
        .O(\expected_z[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h9AFF9A00)) 
    \expected_z[5]_i_1 
       (.I0(expected_z[5]),
        .I1(\expected_z[6]_i_2_n_0 ),
        .I2(expected_z[4]),
        .I3(sync_locked_reg_0),
        .I4(rx_word[117]),
        .O(\expected_z[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hA6AAFFFFA6AA0000)) 
    \expected_z[6]_i_1 
       (.I0(expected_z[6]),
        .I1(expected_z[4]),
        .I2(\expected_z[6]_i_2_n_0 ),
        .I3(expected_z[5]),
        .I4(sync_locked_reg_0),
        .I5(rx_word[118]),
        .O(\expected_z[6]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \expected_z[6]_i_2 
       (.I0(expected_z[2]),
        .I1(expected_z[1]),
        .I2(expected_z[0]),
        .I3(expected_z[3]),
        .O(\expected_z[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h2000AAAA)) 
    \expected_z[7]_i_1 
       (.I0(expected_x_0),
        .I1(\expected_x[7]_i_4_n_0 ),
        .I2(expected_x[6]),
        .I3(expected_x[7]),
        .I4(sync_locked_reg_0),
        .O(\expected_z[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2A80FFFF2A800000)) 
    \expected_z[7]_i_2 
       (.I0(\expected_z[7]_i_3_n_0 ),
        .I1(expected_z[6]),
        .I2(\expected_z[7]_i_4_n_0 ),
        .I3(expected_z[7]),
        .I4(sync_locked_reg_0),
        .I5(rx_word[119]),
        .O(\expected_z[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBFFFFFFF)) 
    \expected_z[7]_i_3 
       (.I0(expected_z[6]),
        .I1(expected_z[2]),
        .I2(expected_z[0]),
        .I3(expected_z[7]),
        .I4(\expected_z[7]_i_5_n_0 ),
        .O(\expected_z[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \expected_z[7]_i_4 
       (.I0(expected_z[5]),
        .I1(expected_z[2]),
        .I2(expected_z[1]),
        .I3(expected_z[0]),
        .I4(expected_z[3]),
        .I5(expected_z[4]),
        .O(\expected_z[7]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0010)) 
    \expected_z[7]_i_5 
       (.I0(expected_z[3]),
        .I1(expected_z[1]),
        .I2(expected_z[4]),
        .I3(expected_z[5]),
        .O(\expected_z[7]_i_5_n_0 ));
  FDCE \expected_z_reg[0] 
       (.C(clk),
        .CE(\expected_z[7]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\expected_z[0]_i_1_n_0 ),
        .Q(expected_z[0]));
  FDCE \expected_z_reg[1] 
       (.C(clk),
        .CE(\expected_z[7]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\expected_z[1]_i_1_n_0 ),
        .Q(expected_z[1]));
  FDCE \expected_z_reg[2] 
       (.C(clk),
        .CE(\expected_z[7]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\expected_z[2]_i_1_n_0 ),
        .Q(expected_z[2]));
  FDCE \expected_z_reg[3] 
       (.C(clk),
        .CE(\expected_z[7]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\expected_z[3]_i_1_n_0 ),
        .Q(expected_z[3]));
  FDCE \expected_z_reg[4] 
       (.C(clk),
        .CE(\expected_z[7]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\expected_z[4]_i_1_n_0 ),
        .Q(expected_z[4]));
  FDCE \expected_z_reg[5] 
       (.C(clk),
        .CE(\expected_z[7]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\expected_z[5]_i_1_n_0 ),
        .Q(expected_z[5]));
  FDCE \expected_z_reg[6] 
       (.C(clk),
        .CE(\expected_z[7]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\expected_z[6]_i_1_n_0 ),
        .Q(expected_z[6]));
  FDCE \expected_z_reg[7] 
       (.C(clk),
        .CE(\expected_z[7]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\expected_z[7]_i_2_n_0 ),
        .Q(expected_z[7]));
  LUT5 #(
    .INIT(32'h0000FFFE)) 
    \frame_error_count[31]_i_1 
       (.I0(sync_locked_i_6_n_0),
        .I1(\frame_error_count[31]_i_3_n_0 ),
        .I2(\frame_error_count[31]_i_4_n_0 ),
        .I3(sync_locked_i_4_n_0),
        .I4(sync_locked_i_3_n_0),
        .O(\frame_error_count[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h66F666F6FFFF66F6)) 
    \frame_error_count[31]_i_3 
       (.I0(expected_z[6]),
        .I1(rx_word[118]),
        .I2(expected_z[0]),
        .I3(rx_word[112]),
        .I4(expected_z[2]),
        .I5(rx_word[114]),
        .O(\frame_error_count[31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h2FF22FF2FFFF2FF2)) 
    \frame_error_count[31]_i_4 
       (.I0(rx_word[112]),
        .I1(expected_z[0]),
        .I2(expected_z[4]),
        .I3(rx_word[116]),
        .I4(rx_word[114]),
        .I5(expected_z[2]),
        .O(\frame_error_count[31]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \frame_error_count[7]_i_2 
       (.I0(frame_error_count[0]),
        .O(\frame_error_count[7]_i_2_n_0 ));
  FDCE \frame_error_count_reg[0] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[7]_i_1_n_15 ),
        .Q(frame_error_count[0]));
  FDCE \frame_error_count_reg[10] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[15]_i_1_n_13 ),
        .Q(frame_error_count[10]));
  FDCE \frame_error_count_reg[11] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[15]_i_1_n_12 ),
        .Q(frame_error_count[11]));
  FDCE \frame_error_count_reg[12] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[15]_i_1_n_11 ),
        .Q(frame_error_count[12]));
  FDCE \frame_error_count_reg[13] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[15]_i_1_n_10 ),
        .Q(frame_error_count[13]));
  FDCE \frame_error_count_reg[14] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[15]_i_1_n_9 ),
        .Q(frame_error_count[14]));
  FDCE \frame_error_count_reg[15] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[15]_i_1_n_8 ),
        .Q(frame_error_count[15]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \frame_error_count_reg[15]_i_1 
       (.CI(\frame_error_count_reg[7]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\frame_error_count_reg[15]_i_1_n_0 ,\frame_error_count_reg[15]_i_1_n_1 ,\frame_error_count_reg[15]_i_1_n_2 ,\frame_error_count_reg[15]_i_1_n_3 ,\frame_error_count_reg[15]_i_1_n_4 ,\frame_error_count_reg[15]_i_1_n_5 ,\frame_error_count_reg[15]_i_1_n_6 ,\frame_error_count_reg[15]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\frame_error_count_reg[15]_i_1_n_8 ,\frame_error_count_reg[15]_i_1_n_9 ,\frame_error_count_reg[15]_i_1_n_10 ,\frame_error_count_reg[15]_i_1_n_11 ,\frame_error_count_reg[15]_i_1_n_12 ,\frame_error_count_reg[15]_i_1_n_13 ,\frame_error_count_reg[15]_i_1_n_14 ,\frame_error_count_reg[15]_i_1_n_15 }),
        .S(frame_error_count[15:8]));
  FDCE \frame_error_count_reg[16] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[23]_i_1_n_15 ),
        .Q(frame_error_count[16]));
  FDCE \frame_error_count_reg[17] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[23]_i_1_n_14 ),
        .Q(frame_error_count[17]));
  FDCE \frame_error_count_reg[18] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[23]_i_1_n_13 ),
        .Q(frame_error_count[18]));
  FDCE \frame_error_count_reg[19] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[23]_i_1_n_12 ),
        .Q(frame_error_count[19]));
  FDCE \frame_error_count_reg[1] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[7]_i_1_n_14 ),
        .Q(frame_error_count[1]));
  FDCE \frame_error_count_reg[20] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[23]_i_1_n_11 ),
        .Q(frame_error_count[20]));
  FDCE \frame_error_count_reg[21] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[23]_i_1_n_10 ),
        .Q(frame_error_count[21]));
  FDCE \frame_error_count_reg[22] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[23]_i_1_n_9 ),
        .Q(frame_error_count[22]));
  FDCE \frame_error_count_reg[23] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[23]_i_1_n_8 ),
        .Q(frame_error_count[23]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \frame_error_count_reg[23]_i_1 
       (.CI(\frame_error_count_reg[15]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\frame_error_count_reg[23]_i_1_n_0 ,\frame_error_count_reg[23]_i_1_n_1 ,\frame_error_count_reg[23]_i_1_n_2 ,\frame_error_count_reg[23]_i_1_n_3 ,\frame_error_count_reg[23]_i_1_n_4 ,\frame_error_count_reg[23]_i_1_n_5 ,\frame_error_count_reg[23]_i_1_n_6 ,\frame_error_count_reg[23]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\frame_error_count_reg[23]_i_1_n_8 ,\frame_error_count_reg[23]_i_1_n_9 ,\frame_error_count_reg[23]_i_1_n_10 ,\frame_error_count_reg[23]_i_1_n_11 ,\frame_error_count_reg[23]_i_1_n_12 ,\frame_error_count_reg[23]_i_1_n_13 ,\frame_error_count_reg[23]_i_1_n_14 ,\frame_error_count_reg[23]_i_1_n_15 }),
        .S(frame_error_count[23:16]));
  FDCE \frame_error_count_reg[24] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[31]_i_2_n_15 ),
        .Q(frame_error_count[24]));
  FDCE \frame_error_count_reg[25] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[31]_i_2_n_14 ),
        .Q(frame_error_count[25]));
  FDCE \frame_error_count_reg[26] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[31]_i_2_n_13 ),
        .Q(frame_error_count[26]));
  FDCE \frame_error_count_reg[27] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[31]_i_2_n_12 ),
        .Q(frame_error_count[27]));
  FDCE \frame_error_count_reg[28] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[31]_i_2_n_11 ),
        .Q(frame_error_count[28]));
  FDCE \frame_error_count_reg[29] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[31]_i_2_n_10 ),
        .Q(frame_error_count[29]));
  FDCE \frame_error_count_reg[2] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[7]_i_1_n_13 ),
        .Q(frame_error_count[2]));
  FDCE \frame_error_count_reg[30] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[31]_i_2_n_9 ),
        .Q(frame_error_count[30]));
  FDCE \frame_error_count_reg[31] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[31]_i_2_n_8 ),
        .Q(frame_error_count[31]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \frame_error_count_reg[31]_i_2 
       (.CI(\frame_error_count_reg[23]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_frame_error_count_reg[31]_i_2_CO_UNCONNECTED [7],\frame_error_count_reg[31]_i_2_n_1 ,\frame_error_count_reg[31]_i_2_n_2 ,\frame_error_count_reg[31]_i_2_n_3 ,\frame_error_count_reg[31]_i_2_n_4 ,\frame_error_count_reg[31]_i_2_n_5 ,\frame_error_count_reg[31]_i_2_n_6 ,\frame_error_count_reg[31]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\frame_error_count_reg[31]_i_2_n_8 ,\frame_error_count_reg[31]_i_2_n_9 ,\frame_error_count_reg[31]_i_2_n_10 ,\frame_error_count_reg[31]_i_2_n_11 ,\frame_error_count_reg[31]_i_2_n_12 ,\frame_error_count_reg[31]_i_2_n_13 ,\frame_error_count_reg[31]_i_2_n_14 ,\frame_error_count_reg[31]_i_2_n_15 }),
        .S(frame_error_count[31:24]));
  FDCE \frame_error_count_reg[3] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[7]_i_1_n_12 ),
        .Q(frame_error_count[3]));
  FDCE \frame_error_count_reg[4] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[7]_i_1_n_11 ),
        .Q(frame_error_count[4]));
  FDCE \frame_error_count_reg[5] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[7]_i_1_n_10 ),
        .Q(frame_error_count[5]));
  FDCE \frame_error_count_reg[6] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[7]_i_1_n_9 ),
        .Q(frame_error_count[6]));
  FDCE \frame_error_count_reg[7] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[7]_i_1_n_8 ),
        .Q(frame_error_count[7]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \frame_error_count_reg[7]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\frame_error_count_reg[7]_i_1_n_0 ,\frame_error_count_reg[7]_i_1_n_1 ,\frame_error_count_reg[7]_i_1_n_2 ,\frame_error_count_reg[7]_i_1_n_3 ,\frame_error_count_reg[7]_i_1_n_4 ,\frame_error_count_reg[7]_i_1_n_5 ,\frame_error_count_reg[7]_i_1_n_6 ,\frame_error_count_reg[7]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .O({\frame_error_count_reg[7]_i_1_n_8 ,\frame_error_count_reg[7]_i_1_n_9 ,\frame_error_count_reg[7]_i_1_n_10 ,\frame_error_count_reg[7]_i_1_n_11 ,\frame_error_count_reg[7]_i_1_n_12 ,\frame_error_count_reg[7]_i_1_n_13 ,\frame_error_count_reg[7]_i_1_n_14 ,\frame_error_count_reg[7]_i_1_n_15 }),
        .S({frame_error_count[7:1],\frame_error_count[7]_i_2_n_0 }));
  FDCE \frame_error_count_reg[8] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[15]_i_1_n_15 ),
        .Q(frame_error_count[8]));
  FDCE \frame_error_count_reg[9] 
       (.C(clk),
        .CE(\frame_error_count[31]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\frame_error_count_reg[15]_i_1_n_14 ),
        .Q(frame_error_count[9]));
  FDCE \i0_reg[0] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[0]),
        .Q(i0[0]));
  FDCE \i0_reg[10] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[10]),
        .Q(i0[10]));
  FDCE \i0_reg[11] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[11]),
        .Q(i0[11]));
  FDCE \i0_reg[12] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[12]),
        .Q(i0[12]));
  FDCE \i0_reg[13] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[13]),
        .Q(i0[13]));
  FDCE \i0_reg[14] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[14]),
        .Q(i0[14]));
  FDCE \i0_reg[15] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[15]),
        .Q(i0[15]));
  FDCE \i0_reg[1] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[1]),
        .Q(i0[1]));
  FDCE \i0_reg[2] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[2]),
        .Q(i0[2]));
  FDCE \i0_reg[3] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[3]),
        .Q(i0[3]));
  FDCE \i0_reg[4] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[4]),
        .Q(i0[4]));
  FDCE \i0_reg[5] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[5]),
        .Q(i0[5]));
  FDCE \i0_reg[6] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[6]),
        .Q(i0[6]));
  FDCE \i0_reg[7] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[7]),
        .Q(i0[7]));
  FDCE \i0_reg[8] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[8]),
        .Q(i0[8]));
  FDCE \i0_reg[9] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[9]),
        .Q(i0[9]));
  FDCE \i1_reg[0] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[32]),
        .Q(i1[0]));
  FDCE \i1_reg[10] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[42]),
        .Q(i1[10]));
  FDCE \i1_reg[11] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[43]),
        .Q(i1[11]));
  FDCE \i1_reg[12] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[44]),
        .Q(i1[12]));
  FDCE \i1_reg[13] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[45]),
        .Q(i1[13]));
  FDCE \i1_reg[14] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[46]),
        .Q(i1[14]));
  FDCE \i1_reg[15] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[47]),
        .Q(i1[15]));
  FDCE \i1_reg[1] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[33]),
        .Q(i1[1]));
  FDCE \i1_reg[2] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[34]),
        .Q(i1[2]));
  FDCE \i1_reg[3] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[35]),
        .Q(i1[3]));
  FDCE \i1_reg[4] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[36]),
        .Q(i1[4]));
  FDCE \i1_reg[5] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[37]),
        .Q(i1[5]));
  FDCE \i1_reg[6] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[38]),
        .Q(i1[6]));
  FDCE \i1_reg[7] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[39]),
        .Q(i1[7]));
  FDCE \i1_reg[8] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[40]),
        .Q(i1[8]));
  FDCE \i1_reg[9] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[41]),
        .Q(i1[9]));
  FDCE \i2_reg[0] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[64]),
        .Q(i2[0]));
  FDCE \i2_reg[10] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[74]),
        .Q(i2[10]));
  FDCE \i2_reg[11] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[75]),
        .Q(i2[11]));
  FDCE \i2_reg[12] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[76]),
        .Q(i2[12]));
  FDCE \i2_reg[13] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[77]),
        .Q(i2[13]));
  FDCE \i2_reg[14] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[78]),
        .Q(i2[14]));
  FDCE \i2_reg[15] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[79]),
        .Q(i2[15]));
  FDCE \i2_reg[1] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[65]),
        .Q(i2[1]));
  FDCE \i2_reg[2] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[66]),
        .Q(i2[2]));
  FDCE \i2_reg[3] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[67]),
        .Q(i2[3]));
  FDCE \i2_reg[4] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[68]),
        .Q(i2[4]));
  FDCE \i2_reg[5] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[69]),
        .Q(i2[5]));
  FDCE \i2_reg[6] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[70]),
        .Q(i2[6]));
  FDCE \i2_reg[7] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[71]),
        .Q(i2[7]));
  FDCE \i2_reg[8] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[72]),
        .Q(i2[8]));
  FDCE \i2_reg[9] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[73]),
        .Q(i2[9]));
  FDCE \i3_reg[0] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[96]),
        .Q(i3[0]));
  FDCE \i3_reg[10] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[106]),
        .Q(i3[10]));
  FDCE \i3_reg[11] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[107]),
        .Q(i3[11]));
  FDCE \i3_reg[12] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[108]),
        .Q(i3[12]));
  FDCE \i3_reg[13] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[109]),
        .Q(i3[13]));
  FDCE \i3_reg[14] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[110]),
        .Q(i3[14]));
  FDCE \i3_reg[15] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[111]),
        .Q(i3[15]));
  FDCE \i3_reg[1] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[97]),
        .Q(i3[1]));
  FDCE \i3_reg[2] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[98]),
        .Q(i3[2]));
  FDCE \i3_reg[3] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[99]),
        .Q(i3[3]));
  FDCE \i3_reg[4] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[100]),
        .Q(i3[4]));
  FDCE \i3_reg[5] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[101]),
        .Q(i3[5]));
  FDCE \i3_reg[6] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[102]),
        .Q(i3[6]));
  FDCE \i3_reg[7] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[103]),
        .Q(i3[7]));
  FDCE \i3_reg[8] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[104]),
        .Q(i3[8]));
  FDCE \i3_reg[9] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[105]),
        .Q(i3[9]));
  LUT6 #(
    .INIT(64'h8888888888888880)) 
    iq_valid_i_1
       (.I0(rx_valid),
        .I1(sync_locked_reg_0),
        .I2(\expected_w_reg_n_0_[2] ),
        .I3(\expected_w_reg_n_0_[3] ),
        .I4(\expected_w_reg_n_0_[0] ),
        .I5(\expected_w_reg_n_0_[1] ),
        .O(iq_valid_i_1_n_0));
  FDCE iq_valid_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(sync_locked_i_2_n_0),
        .D(iq_valid_i_1_n_0),
        .Q(iq_valid));
  FDCE \q0_reg[0] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[16]),
        .Q(q0[0]));
  FDCE \q0_reg[10] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[26]),
        .Q(q0[10]));
  FDCE \q0_reg[11] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[27]),
        .Q(q0[11]));
  FDCE \q0_reg[12] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[28]),
        .Q(q0[12]));
  FDCE \q0_reg[13] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[29]),
        .Q(q0[13]));
  FDCE \q0_reg[14] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[30]),
        .Q(q0[14]));
  FDCE \q0_reg[15] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[31]),
        .Q(q0[15]));
  FDCE \q0_reg[1] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[17]),
        .Q(q0[1]));
  FDCE \q0_reg[2] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[18]),
        .Q(q0[2]));
  FDCE \q0_reg[3] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[19]),
        .Q(q0[3]));
  FDCE \q0_reg[4] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[20]),
        .Q(q0[4]));
  FDCE \q0_reg[5] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[21]),
        .Q(q0[5]));
  FDCE \q0_reg[6] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[22]),
        .Q(q0[6]));
  FDCE \q0_reg[7] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[23]),
        .Q(q0[7]));
  FDCE \q0_reg[8] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[24]),
        .Q(q0[8]));
  FDCE \q0_reg[9] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[25]),
        .Q(q0[9]));
  FDCE \q1_reg[0] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[48]),
        .Q(q1[0]));
  FDCE \q1_reg[10] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[58]),
        .Q(q1[10]));
  FDCE \q1_reg[11] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[59]),
        .Q(q1[11]));
  FDCE \q1_reg[12] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[60]),
        .Q(q1[12]));
  FDCE \q1_reg[13] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[61]),
        .Q(q1[13]));
  FDCE \q1_reg[14] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[62]),
        .Q(q1[14]));
  FDCE \q1_reg[15] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[63]),
        .Q(q1[15]));
  FDCE \q1_reg[1] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[49]),
        .Q(q1[1]));
  FDCE \q1_reg[2] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[50]),
        .Q(q1[2]));
  FDCE \q1_reg[3] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[51]),
        .Q(q1[3]));
  FDCE \q1_reg[4] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[52]),
        .Q(q1[4]));
  FDCE \q1_reg[5] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[53]),
        .Q(q1[5]));
  FDCE \q1_reg[6] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[54]),
        .Q(q1[6]));
  FDCE \q1_reg[7] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[55]),
        .Q(q1[7]));
  FDCE \q1_reg[8] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[56]),
        .Q(q1[8]));
  FDCE \q1_reg[9] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[57]),
        .Q(q1[9]));
  FDCE \q2_reg[0] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[80]),
        .Q(q2[0]));
  FDCE \q2_reg[10] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[90]),
        .Q(q2[10]));
  FDCE \q2_reg[11] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[91]),
        .Q(q2[11]));
  FDCE \q2_reg[12] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[92]),
        .Q(q2[12]));
  FDCE \q2_reg[13] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[93]),
        .Q(q2[13]));
  FDCE \q2_reg[14] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[94]),
        .Q(q2[14]));
  FDCE \q2_reg[15] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[95]),
        .Q(q2[15]));
  FDCE \q2_reg[1] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[81]),
        .Q(q2[1]));
  FDCE \q2_reg[2] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[82]),
        .Q(q2[2]));
  FDCE \q2_reg[3] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[83]),
        .Q(q2[3]));
  FDCE \q2_reg[4] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[84]),
        .Q(q2[4]));
  FDCE \q2_reg[5] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[85]),
        .Q(q2[5]));
  FDCE \q2_reg[6] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[86]),
        .Q(q2[6]));
  FDCE \q2_reg[7] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[87]),
        .Q(q2[7]));
  FDCE \q2_reg[8] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[88]),
        .Q(q2[8]));
  FDCE \q2_reg[9] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[89]),
        .Q(q2[9]));
  FDCE \q3_reg[0] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[112]),
        .Q(q3[0]));
  FDCE \q3_reg[10] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[122]),
        .Q(q3[10]));
  FDCE \q3_reg[11] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[123]),
        .Q(q3[11]));
  FDCE \q3_reg[12] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[124]),
        .Q(q3[12]));
  FDCE \q3_reg[13] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[125]),
        .Q(q3[13]));
  FDCE \q3_reg[14] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[126]),
        .Q(q3[14]));
  FDCE \q3_reg[15] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[127]),
        .Q(q3[15]));
  FDCE \q3_reg[1] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[113]),
        .Q(q3[1]));
  FDCE \q3_reg[2] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[114]),
        .Q(q3[2]));
  FDCE \q3_reg[3] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[115]),
        .Q(q3[3]));
  FDCE \q3_reg[4] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[116]),
        .Q(q3[4]));
  FDCE \q3_reg[5] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[117]),
        .Q(q3[5]));
  FDCE \q3_reg[6] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[118]),
        .Q(q3[6]));
  FDCE \q3_reg[7] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[119]),
        .Q(q3[7]));
  FDCE \q3_reg[8] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[120]),
        .Q(q3[8]));
  FDCE \q3_reg[9] 
       (.C(clk),
        .CE(iq_valid_i_1_n_0),
        .CLR(sync_locked_i_2_n_0),
        .D(rx_word[121]),
        .Q(q3[9]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_w_index[0]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(\expected_w_reg_n_0_[0] ),
        .O(\rx_w_index[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_w_index[1]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(\expected_w_reg_n_0_[1] ),
        .O(\rx_w_index[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_w_index[2]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(\expected_w_reg_n_0_[2] ),
        .O(\rx_w_index[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h888A)) 
    \rx_w_index[3]_i_1 
       (.I0(rx_valid),
        .I1(sync_locked_reg_0),
        .I2(\rx_w_index[3]_i_3_n_0 ),
        .I3(\rx_w_index[3]_i_4_n_0 ),
        .O(\rx_w_index[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_w_index[3]_i_2 
       (.I0(sync_locked_reg_0),
        .I1(\expected_w_reg_n_0_[3] ),
        .O(\rx_w_index[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hEFFF)) 
    \rx_w_index[3]_i_3 
       (.I0(rx_word[121]),
        .I1(rx_word[120]),
        .I2(rx_word[123]),
        .I3(rx_word[125]),
        .O(\rx_w_index[3]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFF7F)) 
    \rx_w_index[3]_i_4 
       (.I0(rx_word[122]),
        .I1(rx_word[124]),
        .I2(rx_word[127]),
        .I3(rx_word[126]),
        .O(\rx_w_index[3]_i_4_n_0 ));
  FDCE \rx_w_index_reg[0] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_w_index[0]_i_1_n_0 ),
        .Q(rx_w_index[0]));
  FDCE \rx_w_index_reg[1] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_w_index[1]_i_1_n_0 ),
        .Q(rx_w_index[1]));
  FDCE \rx_w_index_reg[2] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_w_index[2]_i_1_n_0 ),
        .Q(rx_w_index[2]));
  FDCE \rx_w_index_reg[3] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_w_index[3]_i_2_n_0 ),
        .Q(rx_w_index[3]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_x_index[0]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(expected_x[0]),
        .O(\rx_x_index[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_x_index[1]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(expected_x[1]),
        .O(\rx_x_index[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_x_index[2]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(expected_x[2]),
        .O(\rx_x_index[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_x_index[3]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(expected_x[3]),
        .O(\rx_x_index[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_x_index[4]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(expected_x[4]),
        .O(\rx_x_index[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_x_index[5]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(expected_x[5]),
        .O(\rx_x_index[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_x_index[6]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(expected_x[6]),
        .O(\rx_x_index[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_x_index[7]_i_1 
       (.I0(sync_locked_reg_0),
        .I1(expected_x[7]),
        .O(\rx_x_index[7]_i_1_n_0 ));
  FDCE \rx_x_index_reg[0] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_x_index[0]_i_1_n_0 ),
        .Q(rx_x_index[0]));
  FDCE \rx_x_index_reg[1] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_x_index[1]_i_1_n_0 ),
        .Q(rx_x_index[1]));
  FDCE \rx_x_index_reg[2] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_x_index[2]_i_1_n_0 ),
        .Q(rx_x_index[2]));
  FDCE \rx_x_index_reg[3] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_x_index[3]_i_1_n_0 ),
        .Q(rx_x_index[3]));
  FDCE \rx_x_index_reg[4] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_x_index[4]_i_1_n_0 ),
        .Q(rx_x_index[4]));
  FDCE \rx_x_index_reg[5] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_x_index[5]_i_1_n_0 ),
        .Q(rx_x_index[5]));
  FDCE \rx_x_index_reg[6] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_x_index[6]_i_1_n_0 ),
        .Q(rx_x_index[6]));
  FDCE \rx_x_index_reg[7] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_x_index[7]_i_1_n_0 ),
        .Q(rx_x_index[7]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_z_index[0]_i_1 
       (.I0(expected_z[0]),
        .I1(sync_locked_reg_0),
        .I2(rx_word[112]),
        .O(\rx_z_index[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_z_index[1]_i_1 
       (.I0(expected_z[1]),
        .I1(sync_locked_reg_0),
        .I2(rx_word[113]),
        .O(\rx_z_index[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_z_index[2]_i_1 
       (.I0(expected_z[2]),
        .I1(sync_locked_reg_0),
        .I2(rx_word[114]),
        .O(\rx_z_index[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_z_index[3]_i_1 
       (.I0(expected_z[3]),
        .I1(sync_locked_reg_0),
        .I2(rx_word[115]),
        .O(\rx_z_index[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_z_index[4]_i_1 
       (.I0(expected_z[4]),
        .I1(sync_locked_reg_0),
        .I2(rx_word[116]),
        .O(\rx_z_index[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_z_index[5]_i_1 
       (.I0(expected_z[5]),
        .I1(sync_locked_reg_0),
        .I2(rx_word[117]),
        .O(\rx_z_index[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_z_index[6]_i_1 
       (.I0(expected_z[6]),
        .I1(sync_locked_reg_0),
        .I2(rx_word[118]),
        .O(\rx_z_index[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rx_z_index[7]_i_1 
       (.I0(expected_z[7]),
        .I1(sync_locked_reg_0),
        .I2(rx_word[119]),
        .O(\rx_z_index[7]_i_1_n_0 ));
  FDCE \rx_z_index_reg[0] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_z_index[0]_i_1_n_0 ),
        .Q(rx_z_index[0]));
  FDCE \rx_z_index_reg[1] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_z_index[1]_i_1_n_0 ),
        .Q(rx_z_index[1]));
  FDCE \rx_z_index_reg[2] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_z_index[2]_i_1_n_0 ),
        .Q(rx_z_index[2]));
  FDCE \rx_z_index_reg[3] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_z_index[3]_i_1_n_0 ),
        .Q(rx_z_index[3]));
  FDCE \rx_z_index_reg[4] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_z_index[4]_i_1_n_0 ),
        .Q(rx_z_index[4]));
  FDCE \rx_z_index_reg[5] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_z_index[5]_i_1_n_0 ),
        .Q(rx_z_index[5]));
  FDCE \rx_z_index_reg[6] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_z_index[6]_i_1_n_0 ),
        .Q(rx_z_index[6]));
  FDCE \rx_z_index_reg[7] 
       (.C(clk),
        .CE(\rx_w_index[3]_i_1_n_0 ),
        .CLR(sync_locked_i_2_n_0),
        .D(\rx_z_index[7]_i_1_n_0 ),
        .Q(rx_z_index[7]));
  LUT6 #(
    .INIT(64'hA0A0A0A0E5E5E5EE)) 
    sync_locked_i_1
       (.I0(sync_locked_reg_0),
        .I1(rx_valid),
        .I2(sync_locked_i_3_n_0),
        .I3(sync_locked_i_4_n_0),
        .I4(sync_locked_i_5_n_0),
        .I5(sync_locked_i_6_n_0),
        .O(sync_locked_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    sync_locked_i_2
       (.I0(rst_n),
        .O(sync_locked_i_2_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    sync_locked_i_3
       (.I0(sync_locked_i_7_n_0),
        .I1(expected_x[7]),
        .I2(expected_x[2]),
        .I3(expected_x[6]),
        .I4(expected_x[4]),
        .I5(sync_locked_i_8_n_0),
        .O(sync_locked_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFFF6FF6)) 
    sync_locked_i_4
       (.I0(rx_word[119]),
        .I1(expected_z[7]),
        .I2(rx_word[113]),
        .I3(expected_z[1]),
        .I4(sync_locked_i_9_n_0),
        .O(sync_locked_i_4_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    sync_locked_i_5
       (.I0(\frame_error_count[31]_i_4_n_0 ),
        .I1(\frame_error_count[31]_i_3_n_0 ),
        .O(sync_locked_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFFFFFFF7)) 
    sync_locked_i_6
       (.I0(rx_word[125]),
        .I1(rx_word[123]),
        .I2(rx_word[120]),
        .I3(rx_word[121]),
        .I4(\rx_w_index[3]_i_4_n_0 ),
        .O(sync_locked_i_6_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFF7)) 
    sync_locked_i_7
       (.I0(rx_valid),
        .I1(sync_locked_reg_0),
        .I2(expected_x[3]),
        .I3(expected_x[5]),
        .I4(expected_x[0]),
        .I5(expected_x[1]),
        .O(sync_locked_i_7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    sync_locked_i_8
       (.I0(\expected_w_reg_n_0_[1] ),
        .I1(\expected_w_reg_n_0_[0] ),
        .I2(\expected_w_reg_n_0_[3] ),
        .I3(\expected_w_reg_n_0_[2] ),
        .O(sync_locked_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h6FF6)) 
    sync_locked_i_9
       (.I0(expected_z[3]),
        .I1(rx_word[115]),
        .I2(expected_z[5]),
        .I3(rx_word[117]),
        .O(sync_locked_i_9_n_0));
  FDCE sync_locked_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(sync_locked_i_2_n_0),
        .D(sync_locked_i_1_n_0),
        .Q(sync_locked_reg_0));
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
