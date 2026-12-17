// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Thu Dec 17 09:33:32 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {d:/FPGA/Vivaldo
//               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_iq_data_checker_0_0/full_ecpri_iq_data_checker_0_0_sim_netlist.v}
// Design      : full_ecpri_iq_data_checker_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "full_ecpri_iq_data_checker_0_0,iq_data_checker,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "iq_data_checker,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module full_ecpri_iq_data_checker_0_0
   (clk,
    rst_n,
    i0,
    q0,
    i1,
    q1,
    iq_valid,
    iq_ready,
    sample_count,
    error_count);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_ecpri_clk_rx, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  input [15:0]i0;
  input [15:0]q0;
  input [15:0]i1;
  input [15:0]q1;
  input iq_valid;
  output iq_ready;
  output [31:0]sample_count;
  output [31:0]error_count;

  wire \<const0> ;
  wire clk;
  wire [31:0]error_count;
  wire [15:0]i0;
  wire [15:0]i1;
  wire iq_valid;
  wire [15:0]q0;
  wire [15:0]q1;
  wire rst_n;
  wire [31:1]\^sample_count ;

  assign iq_ready = rst_n;
  assign sample_count[31:1] = \^sample_count [31:1];
  assign sample_count[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  full_ecpri_iq_data_checker_0_0_iq_data_checker inst
       (.clk(clk),
        .error_count(error_count),
        .i0(i0),
        .i1(i1),
        .iq_valid(iq_valid),
        .q0(q0),
        .q1(q1),
        .rst_n(rst_n),
        .sample_count(\^sample_count ));
endmodule

(* ORIG_REF_NAME = "iq_data_checker" *) 
module full_ecpri_iq_data_checker_0_0_iq_data_checker
   (sample_count,
    error_count,
    q0,
    i1,
    q1,
    clk,
    iq_valid,
    rst_n,
    i0);
  output [30:0]sample_count;
  output [31:0]error_count;
  input [15:0]q0;
  input [15:0]i1;
  input [15:0]q1;
  input clk;
  input iq_valid;
  input rst_n;
  input [15:0]i0;

  wire clk;
  wire [31:0]error_count;
  wire error_count1__29;
  wire error_count20_out;
  wire error_count3__60;
  wire \error_count[31]_i_10_n_0 ;
  wire \error_count[31]_i_11_n_0 ;
  wire \error_count[31]_i_12_n_0 ;
  wire \error_count[31]_i_13_n_0 ;
  wire \error_count[31]_i_14_n_0 ;
  wire \error_count[31]_i_15_n_0 ;
  wire \error_count[31]_i_16_n_0 ;
  wire \error_count[31]_i_17_n_0 ;
  wire \error_count[31]_i_18_n_0 ;
  wire \error_count[31]_i_19_n_0 ;
  wire \error_count[31]_i_1_n_0 ;
  wire \error_count[31]_i_20_n_0 ;
  wire \error_count[31]_i_21_n_0 ;
  wire \error_count[31]_i_22_n_0 ;
  wire \error_count[31]_i_23_n_0 ;
  wire \error_count[31]_i_24_n_0 ;
  wire \error_count[31]_i_25_n_0 ;
  wire \error_count[31]_i_26_n_0 ;
  wire \error_count[31]_i_27_n_0 ;
  wire \error_count[31]_i_28_n_0 ;
  wire \error_count[31]_i_29_n_0 ;
  wire \error_count[31]_i_5_n_0 ;
  wire \error_count[31]_i_6_n_0 ;
  wire \error_count[31]_i_8_n_0 ;
  wire \error_count[31]_i_9_n_0 ;
  wire \error_count[7]_i_2_n_0 ;
  wire \error_count_reg[15]_i_1_n_0 ;
  wire \error_count_reg[15]_i_1_n_1 ;
  wire \error_count_reg[15]_i_1_n_10 ;
  wire \error_count_reg[15]_i_1_n_11 ;
  wire \error_count_reg[15]_i_1_n_12 ;
  wire \error_count_reg[15]_i_1_n_13 ;
  wire \error_count_reg[15]_i_1_n_14 ;
  wire \error_count_reg[15]_i_1_n_15 ;
  wire \error_count_reg[15]_i_1_n_2 ;
  wire \error_count_reg[15]_i_1_n_3 ;
  wire \error_count_reg[15]_i_1_n_4 ;
  wire \error_count_reg[15]_i_1_n_5 ;
  wire \error_count_reg[15]_i_1_n_6 ;
  wire \error_count_reg[15]_i_1_n_7 ;
  wire \error_count_reg[15]_i_1_n_8 ;
  wire \error_count_reg[15]_i_1_n_9 ;
  wire \error_count_reg[23]_i_1_n_0 ;
  wire \error_count_reg[23]_i_1_n_1 ;
  wire \error_count_reg[23]_i_1_n_10 ;
  wire \error_count_reg[23]_i_1_n_11 ;
  wire \error_count_reg[23]_i_1_n_12 ;
  wire \error_count_reg[23]_i_1_n_13 ;
  wire \error_count_reg[23]_i_1_n_14 ;
  wire \error_count_reg[23]_i_1_n_15 ;
  wire \error_count_reg[23]_i_1_n_2 ;
  wire \error_count_reg[23]_i_1_n_3 ;
  wire \error_count_reg[23]_i_1_n_4 ;
  wire \error_count_reg[23]_i_1_n_5 ;
  wire \error_count_reg[23]_i_1_n_6 ;
  wire \error_count_reg[23]_i_1_n_7 ;
  wire \error_count_reg[23]_i_1_n_8 ;
  wire \error_count_reg[23]_i_1_n_9 ;
  wire \error_count_reg[31]_i_2_n_1 ;
  wire \error_count_reg[31]_i_2_n_10 ;
  wire \error_count_reg[31]_i_2_n_11 ;
  wire \error_count_reg[31]_i_2_n_12 ;
  wire \error_count_reg[31]_i_2_n_13 ;
  wire \error_count_reg[31]_i_2_n_14 ;
  wire \error_count_reg[31]_i_2_n_15 ;
  wire \error_count_reg[31]_i_2_n_2 ;
  wire \error_count_reg[31]_i_2_n_3 ;
  wire \error_count_reg[31]_i_2_n_4 ;
  wire \error_count_reg[31]_i_2_n_5 ;
  wire \error_count_reg[31]_i_2_n_6 ;
  wire \error_count_reg[31]_i_2_n_7 ;
  wire \error_count_reg[31]_i_2_n_8 ;
  wire \error_count_reg[31]_i_2_n_9 ;
  wire \error_count_reg[7]_i_1_n_0 ;
  wire \error_count_reg[7]_i_1_n_1 ;
  wire \error_count_reg[7]_i_1_n_10 ;
  wire \error_count_reg[7]_i_1_n_11 ;
  wire \error_count_reg[7]_i_1_n_12 ;
  wire \error_count_reg[7]_i_1_n_13 ;
  wire \error_count_reg[7]_i_1_n_14 ;
  wire \error_count_reg[7]_i_1_n_15 ;
  wire \error_count_reg[7]_i_1_n_2 ;
  wire \error_count_reg[7]_i_1_n_3 ;
  wire \error_count_reg[7]_i_1_n_4 ;
  wire \error_count_reg[7]_i_1_n_5 ;
  wire \error_count_reg[7]_i_1_n_6 ;
  wire \error_count_reg[7]_i_1_n_7 ;
  wire \error_count_reg[7]_i_1_n_8 ;
  wire \error_count_reg[7]_i_1_n_9 ;
  wire [15:0]i0;
  wire [15:0]i1;
  wire iq_valid;
  wire [15:0]q0;
  wire [15:0]q1;
  wire rst_n;
  wire [30:0]sample_count;
  wire \sample_count[31]_i_1_n_0 ;
  wire \sample_count[31]_i_3_n_0 ;
  wire \sample_count[8]_i_2_n_0 ;
  wire \sample_count_reg[16]_i_1_n_0 ;
  wire \sample_count_reg[16]_i_1_n_1 ;
  wire \sample_count_reg[16]_i_1_n_10 ;
  wire \sample_count_reg[16]_i_1_n_11 ;
  wire \sample_count_reg[16]_i_1_n_12 ;
  wire \sample_count_reg[16]_i_1_n_13 ;
  wire \sample_count_reg[16]_i_1_n_14 ;
  wire \sample_count_reg[16]_i_1_n_15 ;
  wire \sample_count_reg[16]_i_1_n_2 ;
  wire \sample_count_reg[16]_i_1_n_3 ;
  wire \sample_count_reg[16]_i_1_n_4 ;
  wire \sample_count_reg[16]_i_1_n_5 ;
  wire \sample_count_reg[16]_i_1_n_6 ;
  wire \sample_count_reg[16]_i_1_n_7 ;
  wire \sample_count_reg[16]_i_1_n_8 ;
  wire \sample_count_reg[16]_i_1_n_9 ;
  wire \sample_count_reg[24]_i_1_n_0 ;
  wire \sample_count_reg[24]_i_1_n_1 ;
  wire \sample_count_reg[24]_i_1_n_10 ;
  wire \sample_count_reg[24]_i_1_n_11 ;
  wire \sample_count_reg[24]_i_1_n_12 ;
  wire \sample_count_reg[24]_i_1_n_13 ;
  wire \sample_count_reg[24]_i_1_n_14 ;
  wire \sample_count_reg[24]_i_1_n_15 ;
  wire \sample_count_reg[24]_i_1_n_2 ;
  wire \sample_count_reg[24]_i_1_n_3 ;
  wire \sample_count_reg[24]_i_1_n_4 ;
  wire \sample_count_reg[24]_i_1_n_5 ;
  wire \sample_count_reg[24]_i_1_n_6 ;
  wire \sample_count_reg[24]_i_1_n_7 ;
  wire \sample_count_reg[24]_i_1_n_8 ;
  wire \sample_count_reg[24]_i_1_n_9 ;
  wire \sample_count_reg[31]_i_2_n_10 ;
  wire \sample_count_reg[31]_i_2_n_11 ;
  wire \sample_count_reg[31]_i_2_n_12 ;
  wire \sample_count_reg[31]_i_2_n_13 ;
  wire \sample_count_reg[31]_i_2_n_14 ;
  wire \sample_count_reg[31]_i_2_n_15 ;
  wire \sample_count_reg[31]_i_2_n_2 ;
  wire \sample_count_reg[31]_i_2_n_3 ;
  wire \sample_count_reg[31]_i_2_n_4 ;
  wire \sample_count_reg[31]_i_2_n_5 ;
  wire \sample_count_reg[31]_i_2_n_6 ;
  wire \sample_count_reg[31]_i_2_n_7 ;
  wire \sample_count_reg[31]_i_2_n_9 ;
  wire \sample_count_reg[8]_i_1_n_0 ;
  wire \sample_count_reg[8]_i_1_n_1 ;
  wire \sample_count_reg[8]_i_1_n_10 ;
  wire \sample_count_reg[8]_i_1_n_11 ;
  wire \sample_count_reg[8]_i_1_n_12 ;
  wire \sample_count_reg[8]_i_1_n_13 ;
  wire \sample_count_reg[8]_i_1_n_14 ;
  wire \sample_count_reg[8]_i_1_n_15 ;
  wire \sample_count_reg[8]_i_1_n_2 ;
  wire \sample_count_reg[8]_i_1_n_3 ;
  wire \sample_count_reg[8]_i_1_n_4 ;
  wire \sample_count_reg[8]_i_1_n_5 ;
  wire \sample_count_reg[8]_i_1_n_6 ;
  wire \sample_count_reg[8]_i_1_n_7 ;
  wire \sample_count_reg[8]_i_1_n_8 ;
  wire \sample_count_reg[8]_i_1_n_9 ;
  wire [7:7]\NLW_error_count_reg[31]_i_2_CO_UNCONNECTED ;
  wire [7:6]\NLW_sample_count_reg[31]_i_2_CO_UNCONNECTED ;
  wire [7:7]\NLW_sample_count_reg[31]_i_2_O_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAA8)) 
    \error_count[31]_i_1 
       (.I0(\sample_count[31]_i_1_n_0 ),
        .I1(error_count20_out),
        .I2(error_count3__60),
        .I3(\error_count[31]_i_5_n_0 ),
        .I4(\error_count[31]_i_6_n_0 ),
        .I5(error_count1__29),
        .O(\error_count[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h6FF6FFFF)) 
    \error_count[31]_i_10 
       (.I0(sample_count[1]),
        .I1(i1[2]),
        .I2(sample_count[0]),
        .I3(i1[1]),
        .I4(i1[0]),
        .O(\error_count[31]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    \error_count[31]_i_11 
       (.I0(i1[9]),
        .I1(sample_count[8]),
        .I2(sample_count[10]),
        .I3(i1[11]),
        .I4(sample_count[9]),
        .I5(i1[10]),
        .O(\error_count[31]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    \error_count[31]_i_12 
       (.I0(i1[6]),
        .I1(sample_count[5]),
        .I2(sample_count[7]),
        .I3(i1[8]),
        .I4(sample_count[6]),
        .I5(i1[7]),
        .O(\error_count[31]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \error_count[31]_i_13 
       (.I0(sample_count[14]),
        .I1(i1[15]),
        .O(\error_count[31]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF99FF99FFFFF)) 
    \error_count[31]_i_14 
       (.I0(q0[12]),
        .I1(sample_count[11]),
        .I2(sample_count[13]),
        .I3(q0[14]),
        .I4(sample_count[12]),
        .I5(q0[13]),
        .O(\error_count[31]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF99FF99FFFFF)) 
    \error_count[31]_i_15 
       (.I0(q0[3]),
        .I1(sample_count[2]),
        .I2(sample_count[4]),
        .I3(q0[5]),
        .I4(sample_count[3]),
        .I5(q0[4]),
        .O(\error_count[31]_i_15_n_0 ));
  LUT5 #(
    .INIT(32'hF99FFFFF)) 
    \error_count[31]_i_16 
       (.I0(sample_count[1]),
        .I1(q0[2]),
        .I2(sample_count[0]),
        .I3(q0[1]),
        .I4(q0[0]),
        .O(\error_count[31]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF99FF99FFFFF)) 
    \error_count[31]_i_17 
       (.I0(q0[9]),
        .I1(sample_count[8]),
        .I2(sample_count[10]),
        .I3(q0[11]),
        .I4(sample_count[9]),
        .I5(q0[10]),
        .O(\error_count[31]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF99FF99FFFFF)) 
    \error_count[31]_i_18 
       (.I0(q0[6]),
        .I1(sample_count[5]),
        .I2(sample_count[7]),
        .I3(q0[8]),
        .I4(sample_count[6]),
        .I5(q0[7]),
        .O(\error_count[31]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h9)) 
    \error_count[31]_i_19 
       (.I0(sample_count[14]),
        .I1(q0[15]),
        .O(\error_count[31]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    \error_count[31]_i_20 
       (.I0(i0[6]),
        .I1(sample_count[5]),
        .I2(sample_count[7]),
        .I3(i0[8]),
        .I4(sample_count[6]),
        .I5(i0[7]),
        .O(\error_count[31]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    \error_count[31]_i_21 
       (.I0(i0[9]),
        .I1(sample_count[8]),
        .I2(sample_count[10]),
        .I3(i0[11]),
        .I4(sample_count[9]),
        .I5(i0[10]),
        .O(\error_count[31]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'hBEFFFFBE)) 
    \error_count[31]_i_22 
       (.I0(i0[0]),
        .I1(sample_count[1]),
        .I2(i0[2]),
        .I3(sample_count[0]),
        .I4(i0[1]),
        .O(\error_count[31]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    \error_count[31]_i_23 
       (.I0(i0[3]),
        .I1(sample_count[2]),
        .I2(sample_count[4]),
        .I3(i0[5]),
        .I4(sample_count[3]),
        .I5(i0[4]),
        .O(\error_count[31]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF99FF99FFFFF)) 
    \error_count[31]_i_24 
       (.I0(q1[12]),
        .I1(sample_count[11]),
        .I2(sample_count[13]),
        .I3(q1[14]),
        .I4(sample_count[12]),
        .I5(q1[13]),
        .O(\error_count[31]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF99FF99FFFFF)) 
    \error_count[31]_i_25 
       (.I0(q1[3]),
        .I1(sample_count[2]),
        .I2(sample_count[4]),
        .I3(q1[5]),
        .I4(sample_count[3]),
        .I5(q1[4]),
        .O(\error_count[31]_i_25_n_0 ));
  LUT5 #(
    .INIT(32'hFFEBEBFF)) 
    \error_count[31]_i_26 
       (.I0(q1[0]),
        .I1(sample_count[1]),
        .I2(q1[2]),
        .I3(sample_count[0]),
        .I4(q1[1]),
        .O(\error_count[31]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF99FF99FFFFF)) 
    \error_count[31]_i_27 
       (.I0(q1[9]),
        .I1(sample_count[8]),
        .I2(sample_count[10]),
        .I3(q1[11]),
        .I4(sample_count[9]),
        .I5(q1[10]),
        .O(\error_count[31]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF99FF99FFFFF)) 
    \error_count[31]_i_28 
       (.I0(q1[6]),
        .I1(sample_count[5]),
        .I2(sample_count[7]),
        .I3(q1[8]),
        .I4(sample_count[6]),
        .I5(q1[7]),
        .O(\error_count[31]_i_28_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h9)) 
    \error_count[31]_i_29 
       (.I0(sample_count[14]),
        .I1(q1[15]),
        .O(\error_count[31]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \error_count[31]_i_3 
       (.I0(\error_count[31]_i_8_n_0 ),
        .I1(\error_count[31]_i_9_n_0 ),
        .I2(\error_count[31]_i_10_n_0 ),
        .I3(\error_count[31]_i_11_n_0 ),
        .I4(\error_count[31]_i_12_n_0 ),
        .I5(\error_count[31]_i_13_n_0 ),
        .O(error_count20_out));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \error_count[31]_i_4 
       (.I0(\error_count[31]_i_14_n_0 ),
        .I1(\error_count[31]_i_15_n_0 ),
        .I2(\error_count[31]_i_16_n_0 ),
        .I3(\error_count[31]_i_17_n_0 ),
        .I4(\error_count[31]_i_18_n_0 ),
        .I5(\error_count[31]_i_19_n_0 ),
        .O(error_count3__60));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFF6)) 
    \error_count[31]_i_5 
       (.I0(i0[15]),
        .I1(sample_count[14]),
        .I2(\error_count[31]_i_20_n_0 ),
        .I3(\error_count[31]_i_21_n_0 ),
        .I4(\error_count[31]_i_22_n_0 ),
        .I5(\error_count[31]_i_23_n_0 ),
        .O(\error_count[31]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    \error_count[31]_i_6 
       (.I0(i0[12]),
        .I1(sample_count[11]),
        .I2(sample_count[13]),
        .I3(i0[14]),
        .I4(sample_count[12]),
        .I5(i0[13]),
        .O(\error_count[31]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \error_count[31]_i_7 
       (.I0(\error_count[31]_i_24_n_0 ),
        .I1(\error_count[31]_i_25_n_0 ),
        .I2(\error_count[31]_i_26_n_0 ),
        .I3(\error_count[31]_i_27_n_0 ),
        .I4(\error_count[31]_i_28_n_0 ),
        .I5(\error_count[31]_i_29_n_0 ),
        .O(error_count1__29));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    \error_count[31]_i_8 
       (.I0(i1[12]),
        .I1(sample_count[11]),
        .I2(sample_count[13]),
        .I3(i1[14]),
        .I4(sample_count[12]),
        .I5(i1[13]),
        .O(\error_count[31]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    \error_count[31]_i_9 
       (.I0(i1[3]),
        .I1(sample_count[2]),
        .I2(sample_count[4]),
        .I3(i1[5]),
        .I4(sample_count[3]),
        .I5(i1[4]),
        .O(\error_count[31]_i_9_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \error_count[7]_i_2 
       (.I0(error_count[0]),
        .O(\error_count[7]_i_2_n_0 ));
  FDCE \error_count_reg[0] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[7]_i_1_n_15 ),
        .Q(error_count[0]));
  FDCE \error_count_reg[10] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[15]_i_1_n_13 ),
        .Q(error_count[10]));
  FDCE \error_count_reg[11] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[15]_i_1_n_12 ),
        .Q(error_count[11]));
  FDCE \error_count_reg[12] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[15]_i_1_n_11 ),
        .Q(error_count[12]));
  FDCE \error_count_reg[13] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[15]_i_1_n_10 ),
        .Q(error_count[13]));
  FDCE \error_count_reg[14] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[15]_i_1_n_9 ),
        .Q(error_count[14]));
  FDCE \error_count_reg[15] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[15]_i_1_n_8 ),
        .Q(error_count[15]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \error_count_reg[15]_i_1 
       (.CI(\error_count_reg[7]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\error_count_reg[15]_i_1_n_0 ,\error_count_reg[15]_i_1_n_1 ,\error_count_reg[15]_i_1_n_2 ,\error_count_reg[15]_i_1_n_3 ,\error_count_reg[15]_i_1_n_4 ,\error_count_reg[15]_i_1_n_5 ,\error_count_reg[15]_i_1_n_6 ,\error_count_reg[15]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\error_count_reg[15]_i_1_n_8 ,\error_count_reg[15]_i_1_n_9 ,\error_count_reg[15]_i_1_n_10 ,\error_count_reg[15]_i_1_n_11 ,\error_count_reg[15]_i_1_n_12 ,\error_count_reg[15]_i_1_n_13 ,\error_count_reg[15]_i_1_n_14 ,\error_count_reg[15]_i_1_n_15 }),
        .S(error_count[15:8]));
  FDCE \error_count_reg[16] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[23]_i_1_n_15 ),
        .Q(error_count[16]));
  FDCE \error_count_reg[17] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[23]_i_1_n_14 ),
        .Q(error_count[17]));
  FDCE \error_count_reg[18] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[23]_i_1_n_13 ),
        .Q(error_count[18]));
  FDCE \error_count_reg[19] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[23]_i_1_n_12 ),
        .Q(error_count[19]));
  FDCE \error_count_reg[1] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[7]_i_1_n_14 ),
        .Q(error_count[1]));
  FDCE \error_count_reg[20] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[23]_i_1_n_11 ),
        .Q(error_count[20]));
  FDCE \error_count_reg[21] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[23]_i_1_n_10 ),
        .Q(error_count[21]));
  FDCE \error_count_reg[22] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[23]_i_1_n_9 ),
        .Q(error_count[22]));
  FDCE \error_count_reg[23] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[23]_i_1_n_8 ),
        .Q(error_count[23]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \error_count_reg[23]_i_1 
       (.CI(\error_count_reg[15]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\error_count_reg[23]_i_1_n_0 ,\error_count_reg[23]_i_1_n_1 ,\error_count_reg[23]_i_1_n_2 ,\error_count_reg[23]_i_1_n_3 ,\error_count_reg[23]_i_1_n_4 ,\error_count_reg[23]_i_1_n_5 ,\error_count_reg[23]_i_1_n_6 ,\error_count_reg[23]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\error_count_reg[23]_i_1_n_8 ,\error_count_reg[23]_i_1_n_9 ,\error_count_reg[23]_i_1_n_10 ,\error_count_reg[23]_i_1_n_11 ,\error_count_reg[23]_i_1_n_12 ,\error_count_reg[23]_i_1_n_13 ,\error_count_reg[23]_i_1_n_14 ,\error_count_reg[23]_i_1_n_15 }),
        .S(error_count[23:16]));
  FDCE \error_count_reg[24] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[31]_i_2_n_15 ),
        .Q(error_count[24]));
  FDCE \error_count_reg[25] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[31]_i_2_n_14 ),
        .Q(error_count[25]));
  FDCE \error_count_reg[26] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[31]_i_2_n_13 ),
        .Q(error_count[26]));
  FDCE \error_count_reg[27] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[31]_i_2_n_12 ),
        .Q(error_count[27]));
  FDCE \error_count_reg[28] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[31]_i_2_n_11 ),
        .Q(error_count[28]));
  FDCE \error_count_reg[29] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[31]_i_2_n_10 ),
        .Q(error_count[29]));
  FDCE \error_count_reg[2] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[7]_i_1_n_13 ),
        .Q(error_count[2]));
  FDCE \error_count_reg[30] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[31]_i_2_n_9 ),
        .Q(error_count[30]));
  FDCE \error_count_reg[31] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[31]_i_2_n_8 ),
        .Q(error_count[31]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \error_count_reg[31]_i_2 
       (.CI(\error_count_reg[23]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_error_count_reg[31]_i_2_CO_UNCONNECTED [7],\error_count_reg[31]_i_2_n_1 ,\error_count_reg[31]_i_2_n_2 ,\error_count_reg[31]_i_2_n_3 ,\error_count_reg[31]_i_2_n_4 ,\error_count_reg[31]_i_2_n_5 ,\error_count_reg[31]_i_2_n_6 ,\error_count_reg[31]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\error_count_reg[31]_i_2_n_8 ,\error_count_reg[31]_i_2_n_9 ,\error_count_reg[31]_i_2_n_10 ,\error_count_reg[31]_i_2_n_11 ,\error_count_reg[31]_i_2_n_12 ,\error_count_reg[31]_i_2_n_13 ,\error_count_reg[31]_i_2_n_14 ,\error_count_reg[31]_i_2_n_15 }),
        .S(error_count[31:24]));
  FDCE \error_count_reg[3] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[7]_i_1_n_12 ),
        .Q(error_count[3]));
  FDCE \error_count_reg[4] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[7]_i_1_n_11 ),
        .Q(error_count[4]));
  FDCE \error_count_reg[5] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[7]_i_1_n_10 ),
        .Q(error_count[5]));
  FDCE \error_count_reg[6] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[7]_i_1_n_9 ),
        .Q(error_count[6]));
  FDCE \error_count_reg[7] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[7]_i_1_n_8 ),
        .Q(error_count[7]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \error_count_reg[7]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\error_count_reg[7]_i_1_n_0 ,\error_count_reg[7]_i_1_n_1 ,\error_count_reg[7]_i_1_n_2 ,\error_count_reg[7]_i_1_n_3 ,\error_count_reg[7]_i_1_n_4 ,\error_count_reg[7]_i_1_n_5 ,\error_count_reg[7]_i_1_n_6 ,\error_count_reg[7]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .O({\error_count_reg[7]_i_1_n_8 ,\error_count_reg[7]_i_1_n_9 ,\error_count_reg[7]_i_1_n_10 ,\error_count_reg[7]_i_1_n_11 ,\error_count_reg[7]_i_1_n_12 ,\error_count_reg[7]_i_1_n_13 ,\error_count_reg[7]_i_1_n_14 ,\error_count_reg[7]_i_1_n_15 }),
        .S({error_count[7:1],\error_count[7]_i_2_n_0 }));
  FDCE \error_count_reg[8] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[15]_i_1_n_15 ),
        .Q(error_count[8]));
  FDCE \error_count_reg[9] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\error_count_reg[15]_i_1_n_14 ),
        .Q(error_count[9]));
  LUT2 #(
    .INIT(4'h8)) 
    \sample_count[31]_i_1 
       (.I0(iq_valid),
        .I1(rst_n),
        .O(\sample_count[31]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sample_count[31]_i_3 
       (.I0(rst_n),
        .O(\sample_count[31]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sample_count[8]_i_2 
       (.I0(sample_count[0]),
        .O(\sample_count[8]_i_2_n_0 ));
  FDCE \sample_count_reg[10] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[16]_i_1_n_14 ),
        .Q(sample_count[9]));
  FDCE \sample_count_reg[11] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[16]_i_1_n_13 ),
        .Q(sample_count[10]));
  FDCE \sample_count_reg[12] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[16]_i_1_n_12 ),
        .Q(sample_count[11]));
  FDCE \sample_count_reg[13] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[16]_i_1_n_11 ),
        .Q(sample_count[12]));
  FDCE \sample_count_reg[14] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[16]_i_1_n_10 ),
        .Q(sample_count[13]));
  FDCE \sample_count_reg[15] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[16]_i_1_n_9 ),
        .Q(sample_count[14]));
  FDCE \sample_count_reg[16] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[16]_i_1_n_8 ),
        .Q(sample_count[15]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \sample_count_reg[16]_i_1 
       (.CI(\sample_count_reg[8]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\sample_count_reg[16]_i_1_n_0 ,\sample_count_reg[16]_i_1_n_1 ,\sample_count_reg[16]_i_1_n_2 ,\sample_count_reg[16]_i_1_n_3 ,\sample_count_reg[16]_i_1_n_4 ,\sample_count_reg[16]_i_1_n_5 ,\sample_count_reg[16]_i_1_n_6 ,\sample_count_reg[16]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\sample_count_reg[16]_i_1_n_8 ,\sample_count_reg[16]_i_1_n_9 ,\sample_count_reg[16]_i_1_n_10 ,\sample_count_reg[16]_i_1_n_11 ,\sample_count_reg[16]_i_1_n_12 ,\sample_count_reg[16]_i_1_n_13 ,\sample_count_reg[16]_i_1_n_14 ,\sample_count_reg[16]_i_1_n_15 }),
        .S(sample_count[15:8]));
  FDCE \sample_count_reg[17] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[24]_i_1_n_15 ),
        .Q(sample_count[16]));
  FDCE \sample_count_reg[18] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[24]_i_1_n_14 ),
        .Q(sample_count[17]));
  FDCE \sample_count_reg[19] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[24]_i_1_n_13 ),
        .Q(sample_count[18]));
  FDCE \sample_count_reg[1] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[8]_i_1_n_15 ),
        .Q(sample_count[0]));
  FDCE \sample_count_reg[20] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[24]_i_1_n_12 ),
        .Q(sample_count[19]));
  FDCE \sample_count_reg[21] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[24]_i_1_n_11 ),
        .Q(sample_count[20]));
  FDCE \sample_count_reg[22] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[24]_i_1_n_10 ),
        .Q(sample_count[21]));
  FDCE \sample_count_reg[23] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[24]_i_1_n_9 ),
        .Q(sample_count[22]));
  FDCE \sample_count_reg[24] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[24]_i_1_n_8 ),
        .Q(sample_count[23]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \sample_count_reg[24]_i_1 
       (.CI(\sample_count_reg[16]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\sample_count_reg[24]_i_1_n_0 ,\sample_count_reg[24]_i_1_n_1 ,\sample_count_reg[24]_i_1_n_2 ,\sample_count_reg[24]_i_1_n_3 ,\sample_count_reg[24]_i_1_n_4 ,\sample_count_reg[24]_i_1_n_5 ,\sample_count_reg[24]_i_1_n_6 ,\sample_count_reg[24]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\sample_count_reg[24]_i_1_n_8 ,\sample_count_reg[24]_i_1_n_9 ,\sample_count_reg[24]_i_1_n_10 ,\sample_count_reg[24]_i_1_n_11 ,\sample_count_reg[24]_i_1_n_12 ,\sample_count_reg[24]_i_1_n_13 ,\sample_count_reg[24]_i_1_n_14 ,\sample_count_reg[24]_i_1_n_15 }),
        .S(sample_count[23:16]));
  FDCE \sample_count_reg[25] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[31]_i_2_n_15 ),
        .Q(sample_count[24]));
  FDCE \sample_count_reg[26] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[31]_i_2_n_14 ),
        .Q(sample_count[25]));
  FDCE \sample_count_reg[27] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[31]_i_2_n_13 ),
        .Q(sample_count[26]));
  FDCE \sample_count_reg[28] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[31]_i_2_n_12 ),
        .Q(sample_count[27]));
  FDCE \sample_count_reg[29] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[31]_i_2_n_11 ),
        .Q(sample_count[28]));
  FDCE \sample_count_reg[2] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[8]_i_1_n_14 ),
        .Q(sample_count[1]));
  FDCE \sample_count_reg[30] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[31]_i_2_n_10 ),
        .Q(sample_count[29]));
  FDCE \sample_count_reg[31] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[31]_i_2_n_9 ),
        .Q(sample_count[30]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \sample_count_reg[31]_i_2 
       (.CI(\sample_count_reg[24]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_sample_count_reg[31]_i_2_CO_UNCONNECTED [7:6],\sample_count_reg[31]_i_2_n_2 ,\sample_count_reg[31]_i_2_n_3 ,\sample_count_reg[31]_i_2_n_4 ,\sample_count_reg[31]_i_2_n_5 ,\sample_count_reg[31]_i_2_n_6 ,\sample_count_reg[31]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_sample_count_reg[31]_i_2_O_UNCONNECTED [7],\sample_count_reg[31]_i_2_n_9 ,\sample_count_reg[31]_i_2_n_10 ,\sample_count_reg[31]_i_2_n_11 ,\sample_count_reg[31]_i_2_n_12 ,\sample_count_reg[31]_i_2_n_13 ,\sample_count_reg[31]_i_2_n_14 ,\sample_count_reg[31]_i_2_n_15 }),
        .S({1'b0,sample_count[30:24]}));
  FDCE \sample_count_reg[3] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[8]_i_1_n_13 ),
        .Q(sample_count[2]));
  FDCE \sample_count_reg[4] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[8]_i_1_n_12 ),
        .Q(sample_count[3]));
  FDCE \sample_count_reg[5] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[8]_i_1_n_11 ),
        .Q(sample_count[4]));
  FDCE \sample_count_reg[6] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[8]_i_1_n_10 ),
        .Q(sample_count[5]));
  FDCE \sample_count_reg[7] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[8]_i_1_n_9 ),
        .Q(sample_count[6]));
  FDCE \sample_count_reg[8] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[8]_i_1_n_8 ),
        .Q(sample_count[7]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \sample_count_reg[8]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\sample_count_reg[8]_i_1_n_0 ,\sample_count_reg[8]_i_1_n_1 ,\sample_count_reg[8]_i_1_n_2 ,\sample_count_reg[8]_i_1_n_3 ,\sample_count_reg[8]_i_1_n_4 ,\sample_count_reg[8]_i_1_n_5 ,\sample_count_reg[8]_i_1_n_6 ,\sample_count_reg[8]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .O({\sample_count_reg[8]_i_1_n_8 ,\sample_count_reg[8]_i_1_n_9 ,\sample_count_reg[8]_i_1_n_10 ,\sample_count_reg[8]_i_1_n_11 ,\sample_count_reg[8]_i_1_n_12 ,\sample_count_reg[8]_i_1_n_13 ,\sample_count_reg[8]_i_1_n_14 ,\sample_count_reg[8]_i_1_n_15 }),
        .S({sample_count[7:1],\sample_count[8]_i_2_n_0 }));
  FDCE \sample_count_reg[9] 
       (.C(clk),
        .CE(\sample_count[31]_i_1_n_0 ),
        .CLR(\sample_count[31]_i_3_n_0 ),
        .D(\sample_count_reg[16]_i_1_n_15 ),
        .Q(sample_count[8]));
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
