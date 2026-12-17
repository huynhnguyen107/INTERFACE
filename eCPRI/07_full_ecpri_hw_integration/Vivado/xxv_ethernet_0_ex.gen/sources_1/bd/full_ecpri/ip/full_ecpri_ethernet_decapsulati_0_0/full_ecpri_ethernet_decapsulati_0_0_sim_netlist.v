// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Thu Dec 17 09:33:32 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {d:/FPGA/Vivaldo
//               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_ethernet_decapsulati_0_0/full_ecpri_ethernet_decapsulati_0_0_sim_netlist.v}
// Design      : full_ecpri_ethernet_decapsulati_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "full_ecpri_ethernet_decapsulati_0_0,ethernet_decapsulation,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "ethernet_decapsulation,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module full_ecpri_ethernet_decapsulati_0_0
   (clk,
    rst_n,
    s_tdata,
    s_tkeep,
    s_tvalid,
    s_tlast,
    s_tready,
    m_tdata,
    m_tkeep,
    m_tvalid,
    m_tlast,
    m_tready,
    packet_count,
    error_count);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m:s, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_ecpri_clk_rx, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s TDATA" *) input [63:0]s_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s TKEEP" *) input [7:0]s_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s TVALID" *) input s_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s TLAST" *) input s_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s TREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 156250000, PHASE 0.0, CLK_DOMAIN full_ecpri_clk_rx, LAYERED_METADATA undef, INSERT_VIP 0" *) output s_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m TDATA" *) output [63:0]m_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m TKEEP" *) output [7:0]m_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m TVALID" *) output m_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m TLAST" *) output m_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m TREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 156250000, PHASE 0.0, CLK_DOMAIN full_ecpri_clk_rx, LAYERED_METADATA undef, INSERT_VIP 0" *) input m_tready;
  output [31:0]packet_count;
  output [31:0]error_count;

  wire clk;
  wire [31:0]error_count;
  wire [15:0]\^m_tdata ;
  wire [7:0]\^m_tkeep ;
  wire m_tlast;
  wire m_tready;
  wire [31:0]packet_count;
  wire rst_n;
  wire [63:0]s_tdata;
  wire [7:0]s_tkeep;
  wire s_tlast;
  wire s_tready;
  wire s_tvalid;

  assign m_tdata[63:16] = s_tdata[47:0];
  assign m_tdata[15:0] = \^m_tdata [15:0];
  assign m_tkeep[7:2] = \^m_tkeep [7:2];
  assign m_tkeep[1] = \^m_tkeep [0];
  assign m_tkeep[0] = \^m_tkeep [0];
  assign m_tvalid = \^m_tkeep [0];
  full_ecpri_ethernet_decapsulati_0_0_ethernet_decapsulation inst
       (.clk(clk),
        .error_count(error_count),
        .m_tdata(\^m_tdata ),
        .m_tkeep({\^m_tkeep [7:2],\^m_tkeep [0]}),
        .m_tlast(m_tlast),
        .m_tready(m_tready),
        .packet_count(packet_count),
        .rst_n(rst_n),
        .s_tdata(s_tdata),
        .s_tkeep(s_tkeep),
        .s_tlast(s_tlast),
        .s_tready(s_tready),
        .s_tvalid(s_tvalid));
endmodule

(* ORIG_REF_NAME = "ethernet_decapsulation" *) 
module full_ecpri_ethernet_decapsulati_0_0_ethernet_decapsulation
   (m_tdata,
    packet_count,
    error_count,
    m_tlast,
    m_tkeep,
    s_tready,
    clk,
    s_tdata,
    s_tlast,
    rst_n,
    s_tvalid,
    m_tready,
    s_tkeep);
  output [15:0]m_tdata;
  output [31:0]packet_count;
  output [31:0]error_count;
  output m_tlast;
  output [6:0]m_tkeep;
  output s_tready;
  input clk;
  input [63:0]s_tdata;
  input s_tlast;
  input rst_n;
  input s_tvalid;
  input m_tready;
  input [7:0]s_tkeep;

  wire clk;
  wire [31:0]error_count;
  wire \error_count[31]_i_10_n_0 ;
  wire \error_count[31]_i_11_n_0 ;
  wire \error_count[31]_i_12_n_0 ;
  wire \error_count[31]_i_13_n_0 ;
  wire \error_count[31]_i_14_n_0 ;
  wire \error_count[31]_i_15_n_0 ;
  wire \error_count[31]_i_16_n_0 ;
  wire \error_count[31]_i_1_n_0 ;
  wire \error_count[31]_i_3_n_0 ;
  wire \error_count[31]_i_4_n_0 ;
  wire \error_count[31]_i_5_n_0 ;
  wire \error_count[31]_i_6_n_0 ;
  wire \error_count[31]_i_7_n_0 ;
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
  wire [15:0]m_tdata;
  wire [6:0]m_tkeep;
  wire m_tlast;
  wire m_tready;
  wire [31:0]packet_count;
  wire \packet_count[31]_i_1_n_0 ;
  wire \packet_count[7]_i_2_n_0 ;
  wire \packet_count_reg[15]_i_1_n_0 ;
  wire \packet_count_reg[15]_i_1_n_1 ;
  wire \packet_count_reg[15]_i_1_n_10 ;
  wire \packet_count_reg[15]_i_1_n_11 ;
  wire \packet_count_reg[15]_i_1_n_12 ;
  wire \packet_count_reg[15]_i_1_n_13 ;
  wire \packet_count_reg[15]_i_1_n_14 ;
  wire \packet_count_reg[15]_i_1_n_15 ;
  wire \packet_count_reg[15]_i_1_n_2 ;
  wire \packet_count_reg[15]_i_1_n_3 ;
  wire \packet_count_reg[15]_i_1_n_4 ;
  wire \packet_count_reg[15]_i_1_n_5 ;
  wire \packet_count_reg[15]_i_1_n_6 ;
  wire \packet_count_reg[15]_i_1_n_7 ;
  wire \packet_count_reg[15]_i_1_n_8 ;
  wire \packet_count_reg[15]_i_1_n_9 ;
  wire \packet_count_reg[23]_i_1_n_0 ;
  wire \packet_count_reg[23]_i_1_n_1 ;
  wire \packet_count_reg[23]_i_1_n_10 ;
  wire \packet_count_reg[23]_i_1_n_11 ;
  wire \packet_count_reg[23]_i_1_n_12 ;
  wire \packet_count_reg[23]_i_1_n_13 ;
  wire \packet_count_reg[23]_i_1_n_14 ;
  wire \packet_count_reg[23]_i_1_n_15 ;
  wire \packet_count_reg[23]_i_1_n_2 ;
  wire \packet_count_reg[23]_i_1_n_3 ;
  wire \packet_count_reg[23]_i_1_n_4 ;
  wire \packet_count_reg[23]_i_1_n_5 ;
  wire \packet_count_reg[23]_i_1_n_6 ;
  wire \packet_count_reg[23]_i_1_n_7 ;
  wire \packet_count_reg[23]_i_1_n_8 ;
  wire \packet_count_reg[23]_i_1_n_9 ;
  wire \packet_count_reg[31]_i_2_n_1 ;
  wire \packet_count_reg[31]_i_2_n_10 ;
  wire \packet_count_reg[31]_i_2_n_11 ;
  wire \packet_count_reg[31]_i_2_n_12 ;
  wire \packet_count_reg[31]_i_2_n_13 ;
  wire \packet_count_reg[31]_i_2_n_14 ;
  wire \packet_count_reg[31]_i_2_n_15 ;
  wire \packet_count_reg[31]_i_2_n_2 ;
  wire \packet_count_reg[31]_i_2_n_3 ;
  wire \packet_count_reg[31]_i_2_n_4 ;
  wire \packet_count_reg[31]_i_2_n_5 ;
  wire \packet_count_reg[31]_i_2_n_6 ;
  wire \packet_count_reg[31]_i_2_n_7 ;
  wire \packet_count_reg[31]_i_2_n_8 ;
  wire \packet_count_reg[31]_i_2_n_9 ;
  wire \packet_count_reg[7]_i_1_n_0 ;
  wire \packet_count_reg[7]_i_1_n_1 ;
  wire \packet_count_reg[7]_i_1_n_10 ;
  wire \packet_count_reg[7]_i_1_n_11 ;
  wire \packet_count_reg[7]_i_1_n_12 ;
  wire \packet_count_reg[7]_i_1_n_13 ;
  wire \packet_count_reg[7]_i_1_n_14 ;
  wire \packet_count_reg[7]_i_1_n_15 ;
  wire \packet_count_reg[7]_i_1_n_2 ;
  wire \packet_count_reg[7]_i_1_n_3 ;
  wire \packet_count_reg[7]_i_1_n_4 ;
  wire \packet_count_reg[7]_i_1_n_5 ;
  wire \packet_count_reg[7]_i_1_n_6 ;
  wire \packet_count_reg[7]_i_1_n_7 ;
  wire \packet_count_reg[7]_i_1_n_8 ;
  wire \packet_count_reg[7]_i_1_n_9 ;
  wire \prev_data[15]_i_2_n_0 ;
  wire rst_n;
  wire s_fire;
  wire [63:0]s_tdata;
  wire [7:0]s_tkeep;
  wire s_tlast;
  wire s_tready;
  wire s_tvalid;
  wire [1:0]state;
  wire \state[0]_i_1_n_0 ;
  wire \state[0]_i_2_n_0 ;
  wire \state[0]_i_3_n_0 ;
  wire \state[0]_i_4_n_0 ;
  wire \state[1]_i_1_n_0 ;
  wire \state[1]_i_2_n_0 ;
  wire \state[1]_i_3_n_0 ;
  wire \state[1]_i_4_n_0 ;
  wire \state[1]_i_5_n_0 ;
  wire \state[1]_i_6_n_0 ;
  wire \state[1]_i_7_n_0 ;
  wire [7:7]\NLW_error_count_reg[31]_i_2_CO_UNCONNECTED ;
  wire [7:7]\NLW_packet_count_reg[31]_i_2_CO_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hFFFFFFFF00400000)) 
    \error_count[31]_i_1 
       (.I0(state[1]),
        .I1(rst_n),
        .I2(s_tvalid),
        .I3(s_tdata[33]),
        .I4(\error_count[31]_i_3_n_0 ),
        .I5(\error_count[31]_i_4_n_0 ),
        .O(\error_count[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \error_count[31]_i_10 
       (.I0(s_tvalid),
        .I1(rst_n),
        .I2(state[1]),
        .O(\error_count[31]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \error_count[31]_i_11 
       (.I0(s_tdata[44]),
        .I1(s_tdata[43]),
        .I2(s_tdata[46]),
        .I3(s_tdata[45]),
        .O(\error_count[31]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'hFFFD)) 
    \error_count[31]_i_12 
       (.I0(s_tdata[1]),
        .I1(s_tdata[2]),
        .I2(s_tdata[4]),
        .I3(s_tdata[3]),
        .O(\error_count[31]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \error_count[31]_i_13 
       (.I0(s_tdata[26]),
        .I1(s_tdata[25]),
        .I2(s_tdata[28]),
        .I3(s_tdata[27]),
        .O(\error_count[31]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \error_count[31]_i_14 
       (.I0(s_tdata[37]),
        .I1(s_tdata[35]),
        .I2(s_tdata[42]),
        .I3(s_tdata[39]),
        .O(\error_count[31]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \error_count[31]_i_15 
       (.I0(s_tdata[18]),
        .I1(s_tdata[17]),
        .I2(s_tdata[20]),
        .I3(s_tdata[19]),
        .O(\error_count[31]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \error_count[31]_i_16 
       (.I0(s_tdata[10]),
        .I1(s_tdata[9]),
        .I2(s_tdata[12]),
        .I3(s_tdata[11]),
        .O(\error_count[31]_i_16_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \error_count[31]_i_3 
       (.I0(\error_count[31]_i_5_n_0 ),
        .I1(\error_count[31]_i_6_n_0 ),
        .I2(\error_count[31]_i_7_n_0 ),
        .I3(\error_count[31]_i_8_n_0 ),
        .I4(\error_count[31]_i_9_n_0 ),
        .O(\error_count[31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF0E0F0C0F0F0F0C0)) 
    \error_count[31]_i_4 
       (.I0(\state[0]_i_3_n_0 ),
        .I1(\state[1]_i_4_n_0 ),
        .I2(\error_count[31]_i_10_n_0 ),
        .I3(s_tlast),
        .I4(s_tdata[33]),
        .I5(state[0]),
        .O(\error_count[31]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \error_count[31]_i_5 
       (.I0(state[0]),
        .I1(s_tdata[47]),
        .I2(s_tdata[0]),
        .I3(\error_count[31]_i_11_n_0 ),
        .I4(\error_count[31]_i_12_n_0 ),
        .O(\error_count[31]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \error_count[31]_i_6 
       (.I0(s_tdata[23]),
        .I1(s_tdata[24]),
        .I2(s_tdata[21]),
        .I3(s_tdata[22]),
        .I4(\error_count[31]_i_13_n_0 ),
        .O(\error_count[31]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \error_count[31]_i_7 
       (.I0(s_tdata[31]),
        .I1(s_tdata[34]),
        .I2(s_tdata[29]),
        .I3(s_tdata[30]),
        .I4(\error_count[31]_i_14_n_0 ),
        .O(\error_count[31]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \error_count[31]_i_8 
       (.I0(s_tdata[15]),
        .I1(s_tdata[16]),
        .I2(s_tdata[13]),
        .I3(s_tdata[14]),
        .I4(\error_count[31]_i_15_n_0 ),
        .O(\error_count[31]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \error_count[31]_i_9 
       (.I0(s_tdata[7]),
        .I1(s_tdata[8]),
        .I2(s_tdata[5]),
        .I3(s_tdata[6]),
        .I4(\error_count[31]_i_16_n_0 ),
        .O(\error_count[31]_i_9_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \error_count[7]_i_2 
       (.I0(error_count[0]),
        .O(\error_count[7]_i_2_n_0 ));
  FDCE \error_count_reg[0] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[7]_i_1_n_15 ),
        .Q(error_count[0]));
  FDCE \error_count_reg[10] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[15]_i_1_n_13 ),
        .Q(error_count[10]));
  FDCE \error_count_reg[11] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[15]_i_1_n_12 ),
        .Q(error_count[11]));
  FDCE \error_count_reg[12] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[15]_i_1_n_11 ),
        .Q(error_count[12]));
  FDCE \error_count_reg[13] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[15]_i_1_n_10 ),
        .Q(error_count[13]));
  FDCE \error_count_reg[14] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[15]_i_1_n_9 ),
        .Q(error_count[14]));
  FDCE \error_count_reg[15] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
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
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[23]_i_1_n_15 ),
        .Q(error_count[16]));
  FDCE \error_count_reg[17] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[23]_i_1_n_14 ),
        .Q(error_count[17]));
  FDCE \error_count_reg[18] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[23]_i_1_n_13 ),
        .Q(error_count[18]));
  FDCE \error_count_reg[19] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[23]_i_1_n_12 ),
        .Q(error_count[19]));
  FDCE \error_count_reg[1] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[7]_i_1_n_14 ),
        .Q(error_count[1]));
  FDCE \error_count_reg[20] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[23]_i_1_n_11 ),
        .Q(error_count[20]));
  FDCE \error_count_reg[21] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[23]_i_1_n_10 ),
        .Q(error_count[21]));
  FDCE \error_count_reg[22] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[23]_i_1_n_9 ),
        .Q(error_count[22]));
  FDCE \error_count_reg[23] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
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
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[31]_i_2_n_15 ),
        .Q(error_count[24]));
  FDCE \error_count_reg[25] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[31]_i_2_n_14 ),
        .Q(error_count[25]));
  FDCE \error_count_reg[26] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[31]_i_2_n_13 ),
        .Q(error_count[26]));
  FDCE \error_count_reg[27] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[31]_i_2_n_12 ),
        .Q(error_count[27]));
  FDCE \error_count_reg[28] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[31]_i_2_n_11 ),
        .Q(error_count[28]));
  FDCE \error_count_reg[29] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[31]_i_2_n_10 ),
        .Q(error_count[29]));
  FDCE \error_count_reg[2] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[7]_i_1_n_13 ),
        .Q(error_count[2]));
  FDCE \error_count_reg[30] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[31]_i_2_n_9 ),
        .Q(error_count[30]));
  FDCE \error_count_reg[31] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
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
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[7]_i_1_n_12 ),
        .Q(error_count[3]));
  FDCE \error_count_reg[4] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[7]_i_1_n_11 ),
        .Q(error_count[4]));
  FDCE \error_count_reg[5] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[7]_i_1_n_10 ),
        .Q(error_count[5]));
  FDCE \error_count_reg[6] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[7]_i_1_n_9 ),
        .Q(error_count[6]));
  FDCE \error_count_reg[7] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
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
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[15]_i_1_n_15 ),
        .Q(error_count[8]));
  FDCE \error_count_reg[9] 
       (.C(clk),
        .CE(\error_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\error_count_reg[15]_i_1_n_14 ),
        .Q(error_count[9]));
  LUT5 #(
    .INIT(32'h08000000)) 
    \m_tkeep[2]_INST_0 
       (.I0(rst_n),
        .I1(s_tvalid),
        .I2(state[0]),
        .I3(state[1]),
        .I4(s_tkeep[0]),
        .O(m_tkeep[1]));
  LUT5 #(
    .INIT(32'h08000000)) 
    \m_tkeep[3]_INST_0 
       (.I0(rst_n),
        .I1(s_tvalid),
        .I2(state[0]),
        .I3(state[1]),
        .I4(s_tkeep[1]),
        .O(m_tkeep[2]));
  LUT5 #(
    .INIT(32'h08000000)) 
    \m_tkeep[4]_INST_0 
       (.I0(rst_n),
        .I1(s_tvalid),
        .I2(state[0]),
        .I3(state[1]),
        .I4(s_tkeep[2]),
        .O(m_tkeep[3]));
  LUT5 #(
    .INIT(32'h08000000)) 
    \m_tkeep[5]_INST_0 
       (.I0(rst_n),
        .I1(s_tvalid),
        .I2(state[0]),
        .I3(state[1]),
        .I4(s_tkeep[3]),
        .O(m_tkeep[4]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h08000000)) 
    \m_tkeep[6]_INST_0 
       (.I0(rst_n),
        .I1(s_tvalid),
        .I2(state[0]),
        .I3(state[1]),
        .I4(s_tkeep[4]),
        .O(m_tkeep[5]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h08000000)) 
    \m_tkeep[7]_INST_0 
       (.I0(rst_n),
        .I1(s_tvalid),
        .I2(state[0]),
        .I3(state[1]),
        .I4(s_tkeep[5]),
        .O(m_tkeep[6]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h08000000)) 
    m_tlast_INST_0
       (.I0(rst_n),
        .I1(s_tvalid),
        .I2(state[0]),
        .I3(state[1]),
        .I4(s_tlast),
        .O(m_tlast));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h2000)) 
    m_tvalid_INST_0
       (.I0(state[1]),
        .I1(state[0]),
        .I2(s_tvalid),
        .I3(rst_n),
        .O(m_tkeep[0]));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \packet_count[31]_i_1 
       (.I0(s_tlast),
        .I1(m_tready),
        .I2(rst_n),
        .I3(s_tvalid),
        .I4(state[0]),
        .I5(state[1]),
        .O(\packet_count[31]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \packet_count[7]_i_2 
       (.I0(packet_count[0]),
        .O(\packet_count[7]_i_2_n_0 ));
  FDCE \packet_count_reg[0] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_15 ),
        .Q(packet_count[0]));
  FDCE \packet_count_reg[10] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_13 ),
        .Q(packet_count[10]));
  FDCE \packet_count_reg[11] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_12 ),
        .Q(packet_count[11]));
  FDCE \packet_count_reg[12] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_11 ),
        .Q(packet_count[12]));
  FDCE \packet_count_reg[13] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_10 ),
        .Q(packet_count[13]));
  FDCE \packet_count_reg[14] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_9 ),
        .Q(packet_count[14]));
  FDCE \packet_count_reg[15] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_8 ),
        .Q(packet_count[15]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \packet_count_reg[15]_i_1 
       (.CI(\packet_count_reg[7]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\packet_count_reg[15]_i_1_n_0 ,\packet_count_reg[15]_i_1_n_1 ,\packet_count_reg[15]_i_1_n_2 ,\packet_count_reg[15]_i_1_n_3 ,\packet_count_reg[15]_i_1_n_4 ,\packet_count_reg[15]_i_1_n_5 ,\packet_count_reg[15]_i_1_n_6 ,\packet_count_reg[15]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\packet_count_reg[15]_i_1_n_8 ,\packet_count_reg[15]_i_1_n_9 ,\packet_count_reg[15]_i_1_n_10 ,\packet_count_reg[15]_i_1_n_11 ,\packet_count_reg[15]_i_1_n_12 ,\packet_count_reg[15]_i_1_n_13 ,\packet_count_reg[15]_i_1_n_14 ,\packet_count_reg[15]_i_1_n_15 }),
        .S(packet_count[15:8]));
  FDCE \packet_count_reg[16] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_15 ),
        .Q(packet_count[16]));
  FDCE \packet_count_reg[17] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_14 ),
        .Q(packet_count[17]));
  FDCE \packet_count_reg[18] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_13 ),
        .Q(packet_count[18]));
  FDCE \packet_count_reg[19] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_12 ),
        .Q(packet_count[19]));
  FDCE \packet_count_reg[1] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_14 ),
        .Q(packet_count[1]));
  FDCE \packet_count_reg[20] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_11 ),
        .Q(packet_count[20]));
  FDCE \packet_count_reg[21] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_10 ),
        .Q(packet_count[21]));
  FDCE \packet_count_reg[22] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_9 ),
        .Q(packet_count[22]));
  FDCE \packet_count_reg[23] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_8 ),
        .Q(packet_count[23]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \packet_count_reg[23]_i_1 
       (.CI(\packet_count_reg[15]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\packet_count_reg[23]_i_1_n_0 ,\packet_count_reg[23]_i_1_n_1 ,\packet_count_reg[23]_i_1_n_2 ,\packet_count_reg[23]_i_1_n_3 ,\packet_count_reg[23]_i_1_n_4 ,\packet_count_reg[23]_i_1_n_5 ,\packet_count_reg[23]_i_1_n_6 ,\packet_count_reg[23]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\packet_count_reg[23]_i_1_n_8 ,\packet_count_reg[23]_i_1_n_9 ,\packet_count_reg[23]_i_1_n_10 ,\packet_count_reg[23]_i_1_n_11 ,\packet_count_reg[23]_i_1_n_12 ,\packet_count_reg[23]_i_1_n_13 ,\packet_count_reg[23]_i_1_n_14 ,\packet_count_reg[23]_i_1_n_15 }),
        .S(packet_count[23:16]));
  FDCE \packet_count_reg[24] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_2_n_15 ),
        .Q(packet_count[24]));
  FDCE \packet_count_reg[25] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_2_n_14 ),
        .Q(packet_count[25]));
  FDCE \packet_count_reg[26] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_2_n_13 ),
        .Q(packet_count[26]));
  FDCE \packet_count_reg[27] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_2_n_12 ),
        .Q(packet_count[27]));
  FDCE \packet_count_reg[28] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_2_n_11 ),
        .Q(packet_count[28]));
  FDCE \packet_count_reg[29] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_2_n_10 ),
        .Q(packet_count[29]));
  FDCE \packet_count_reg[2] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_13 ),
        .Q(packet_count[2]));
  FDCE \packet_count_reg[30] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_2_n_9 ),
        .Q(packet_count[30]));
  FDCE \packet_count_reg[31] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_2_n_8 ),
        .Q(packet_count[31]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \packet_count_reg[31]_i_2 
       (.CI(\packet_count_reg[23]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_packet_count_reg[31]_i_2_CO_UNCONNECTED [7],\packet_count_reg[31]_i_2_n_1 ,\packet_count_reg[31]_i_2_n_2 ,\packet_count_reg[31]_i_2_n_3 ,\packet_count_reg[31]_i_2_n_4 ,\packet_count_reg[31]_i_2_n_5 ,\packet_count_reg[31]_i_2_n_6 ,\packet_count_reg[31]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\packet_count_reg[31]_i_2_n_8 ,\packet_count_reg[31]_i_2_n_9 ,\packet_count_reg[31]_i_2_n_10 ,\packet_count_reg[31]_i_2_n_11 ,\packet_count_reg[31]_i_2_n_12 ,\packet_count_reg[31]_i_2_n_13 ,\packet_count_reg[31]_i_2_n_14 ,\packet_count_reg[31]_i_2_n_15 }),
        .S(packet_count[31:24]));
  FDCE \packet_count_reg[3] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_12 ),
        .Q(packet_count[3]));
  FDCE \packet_count_reg[4] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_11 ),
        .Q(packet_count[4]));
  FDCE \packet_count_reg[5] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_10 ),
        .Q(packet_count[5]));
  FDCE \packet_count_reg[6] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_9 ),
        .Q(packet_count[6]));
  FDCE \packet_count_reg[7] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_8 ),
        .Q(packet_count[7]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \packet_count_reg[7]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\packet_count_reg[7]_i_1_n_0 ,\packet_count_reg[7]_i_1_n_1 ,\packet_count_reg[7]_i_1_n_2 ,\packet_count_reg[7]_i_1_n_3 ,\packet_count_reg[7]_i_1_n_4 ,\packet_count_reg[7]_i_1_n_5 ,\packet_count_reg[7]_i_1_n_6 ,\packet_count_reg[7]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .O({\packet_count_reg[7]_i_1_n_8 ,\packet_count_reg[7]_i_1_n_9 ,\packet_count_reg[7]_i_1_n_10 ,\packet_count_reg[7]_i_1_n_11 ,\packet_count_reg[7]_i_1_n_12 ,\packet_count_reg[7]_i_1_n_13 ,\packet_count_reg[7]_i_1_n_14 ,\packet_count_reg[7]_i_1_n_15 }),
        .S({packet_count[7:1],\packet_count[7]_i_2_n_0 }));
  FDCE \packet_count_reg[8] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_15 ),
        .Q(packet_count[8]));
  FDCE \packet_count_reg[9] 
       (.C(clk),
        .CE(\packet_count[31]_i_1_n_0 ),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_14 ),
        .Q(packet_count[9]));
  LUT5 #(
    .INIT(32'hF000D000)) 
    \prev_data[15]_i_1 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(rst_n),
        .I3(s_tvalid),
        .I4(m_tready),
        .O(s_fire));
  LUT1 #(
    .INIT(2'h1)) 
    \prev_data[15]_i_2 
       (.I0(rst_n),
        .O(\prev_data[15]_i_2_n_0 ));
  FDCE \prev_data_reg[0] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[48]),
        .Q(m_tdata[0]));
  FDCE \prev_data_reg[10] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[58]),
        .Q(m_tdata[10]));
  FDCE \prev_data_reg[11] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[59]),
        .Q(m_tdata[11]));
  FDCE \prev_data_reg[12] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[60]),
        .Q(m_tdata[12]));
  FDCE \prev_data_reg[13] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[61]),
        .Q(m_tdata[13]));
  FDCE \prev_data_reg[14] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[62]),
        .Q(m_tdata[14]));
  FDCE \prev_data_reg[15] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[63]),
        .Q(m_tdata[15]));
  FDCE \prev_data_reg[1] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[49]),
        .Q(m_tdata[1]));
  FDCE \prev_data_reg[2] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[50]),
        .Q(m_tdata[2]));
  FDCE \prev_data_reg[3] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[51]),
        .Q(m_tdata[3]));
  FDCE \prev_data_reg[4] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[52]),
        .Q(m_tdata[4]));
  FDCE \prev_data_reg[5] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[53]),
        .Q(m_tdata[5]));
  FDCE \prev_data_reg[6] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[54]),
        .Q(m_tdata[6]));
  FDCE \prev_data_reg[7] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[55]),
        .Q(m_tdata[7]));
  FDCE \prev_data_reg[8] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[56]),
        .Q(m_tdata[8]));
  FDCE \prev_data_reg[9] 
       (.C(clk),
        .CE(s_fire),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(s_tdata[57]),
        .Q(m_tdata[9]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hEF00)) 
    s_tready_INST_0
       (.I0(m_tready),
        .I1(state[0]),
        .I2(state[1]),
        .I3(rst_n),
        .O(s_tready));
  LUT6 #(
    .INIT(64'hF0F0FFFDF0F0F0F0)) 
    \state[0]_i_1 
       (.I0(s_tdata[33]),
        .I1(\state[1]_i_4_n_0 ),
        .I2(\state[0]_i_2_n_0 ),
        .I3(\state[0]_i_3_n_0 ),
        .I4(s_tlast),
        .I5(state[0]),
        .O(\state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7700F708)) 
    \state[0]_i_2 
       (.I0(rst_n),
        .I1(s_tvalid),
        .I2(state[1]),
        .I3(state[0]),
        .I4(s_tlast),
        .O(\state[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hBFFFFFFF)) 
    \state[0]_i_3 
       (.I0(\state[0]_i_4_n_0 ),
        .I1(s_tdata[42]),
        .I2(s_tdata[43]),
        .I3(s_tdata[37]),
        .I4(s_tdata[39]),
        .O(\state[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \state[0]_i_4 
       (.I0(s_tdata[46]),
        .I1(s_tdata[47]),
        .I2(s_tdata[44]),
        .I3(s_tdata[45]),
        .I4(s_tdata[35]),
        .I5(s_tdata[34]),
        .O(\state[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hEEEEEEFFEEEEEEFE)) 
    \state[1]_i_1 
       (.I0(\state[1]_i_2_n_0 ),
        .I1(\state[1]_i_3_n_0 ),
        .I2(\state[1]_i_4_n_0 ),
        .I3(\state[1]_i_5_n_0 ),
        .I4(s_tlast),
        .I5(\error_count[31]_i_3_n_0 ),
        .O(\state[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h5700)) 
    \state[1]_i_2 
       (.I0(s_tlast),
        .I1(m_tready),
        .I2(state[0]),
        .I3(state[1]),
        .O(\state[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h22F0F0F0)) 
    \state[1]_i_3 
       (.I0(s_tdata[33]),
        .I1(s_tlast),
        .I2(state[1]),
        .I3(rst_n),
        .I4(s_tvalid),
        .O(\state[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFBFFFFFFF)) 
    \state[1]_i_4 
       (.I0(\state[1]_i_6_n_0 ),
        .I1(s_tkeep[4]),
        .I2(s_tkeep[3]),
        .I3(s_tkeep[6]),
        .I4(s_tkeep[5]),
        .I5(\state[1]_i_7_n_0 ),
        .O(\state[1]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \state[1]_i_5 
       (.I0(rst_n),
        .I1(s_tvalid),
        .O(\state[1]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hFFFD)) 
    \state[1]_i_6 
       (.I0(s_tkeep[7]),
        .I1(s_tdata[32]),
        .I2(s_tdata[38]),
        .I3(s_tdata[36]),
        .O(\state[1]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hDFFFFFFF)) 
    \state[1]_i_7 
       (.I0(s_tkeep[0]),
        .I1(s_tdata[40]),
        .I2(s_tdata[41]),
        .I3(s_tkeep[2]),
        .I4(s_tkeep[1]),
        .O(\state[1]_i_7_n_0 ));
  FDCE \state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\state[0]_i_1_n_0 ),
        .Q(state[0]));
  FDCE \state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\prev_data[15]_i_2_n_0 ),
        .D(\state[1]_i_1_n_0 ),
        .Q(state[1]));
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
