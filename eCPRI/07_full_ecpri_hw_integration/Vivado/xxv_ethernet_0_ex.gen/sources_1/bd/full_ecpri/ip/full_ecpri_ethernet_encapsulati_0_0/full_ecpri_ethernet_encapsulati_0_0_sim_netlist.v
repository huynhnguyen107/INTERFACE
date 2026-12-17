// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Thu Dec 17 09:33:32 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {d:/FPGA/Vivaldo
//               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_ethernet_encapsulati_0_0/full_ecpri_ethernet_encapsulati_0_0_sim_netlist.v}
// Design      : full_ecpri_ethernet_encapsulati_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "full_ecpri_ethernet_encapsulati_0_0,ethernet_encapsulation,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "ethernet_encapsulation,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module full_ecpri_ethernet_encapsulati_0_0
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
    m_tready);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m:s, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_ecpri_clk, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s TDATA" *) input [63:0]s_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s TKEEP" *) input [7:0]s_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s TVALID" *) input s_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s TLAST" *) input s_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s TREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 156250000, PHASE 0.0, CLK_DOMAIN full_ecpri_clk, LAYERED_METADATA undef, INSERT_VIP 0" *) output s_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m TDATA" *) output [63:0]m_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m TKEEP" *) output [7:0]m_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m TVALID" *) output m_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m TLAST" *) output m_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m TREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 156250000, PHASE 0.0, CLK_DOMAIN full_ecpri_clk, LAYERED_METADATA undef, INSERT_VIP 0" *) input m_tready;

  wire \<const1> ;
  wire clk;
  wire [63:0]m_tdata;
  wire [7:7]\^m_tkeep ;
  wire m_tlast;
  wire m_tready;
  wire m_tvalid;
  wire rst_n;
  wire [63:0]s_tdata;
  wire s_tlast;
  wire s_tready;
  wire s_tvalid;

  assign m_tkeep[7] = \^m_tkeep [7];
  assign m_tkeep[6] = \^m_tkeep [7];
  assign m_tkeep[5] = \<const1> ;
  assign m_tkeep[4] = \<const1> ;
  assign m_tkeep[3] = \<const1> ;
  assign m_tkeep[2] = \<const1> ;
  assign m_tkeep[1] = \<const1> ;
  assign m_tkeep[0] = \<const1> ;
  VCC VCC
       (.P(\<const1> ));
  full_ecpri_ethernet_encapsulati_0_0_ethernet_encapsulation inst
       (.clk(clk),
        .m_tdata(m_tdata),
        .m_tkeep(\^m_tkeep ),
        .m_tlast(m_tlast),
        .m_tready(m_tready),
        .m_tvalid(m_tvalid),
        .rst_n(rst_n),
        .s_tdata(s_tdata),
        .s_tlast(s_tlast),
        .s_tready(s_tready),
        .s_tvalid(s_tvalid));
endmodule

(* ORIG_REF_NAME = "ethernet_encapsulation" *) 
module full_ecpri_ethernet_encapsulati_0_0_ethernet_encapsulation
   (m_tvalid,
    m_tdata,
    m_tlast,
    m_tkeep,
    s_tready,
    s_tvalid,
    clk,
    s_tdata,
    m_tready,
    s_tlast,
    rst_n);
  output m_tvalid;
  output [63:0]m_tdata;
  output m_tlast;
  output [0:0]m_tkeep;
  output s_tready;
  input s_tvalid;
  input clk;
  input [63:0]s_tdata;
  input m_tready;
  input s_tlast;
  input rst_n;

  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state_reg_n_0_[0] ;
  wire \FSM_sequential_state_reg_n_0_[1] ;
  wire clk;
  wire [63:0]m_tdata;
  wire [0:0]m_tkeep;
  wire m_tlast;
  wire m_tready;
  wire m_tvalid;
  wire [1:0]next_state;
  wire [1:0]next_state__0;
  wire \next_state_inferred__0/i__n_0 ;
  wire [47:0]prev_data;
  wire prev_data0__0;
  wire rst_n;
  wire [63:0]s_tdata;
  wire s_tlast;
  wire s_tready;
  wire s_tvalid;

  (* XILINX_LEGACY_PRIM = "LD" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE GND:CLR" *) 
  LDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_next_state_reg[0] 
       (.CLR(1'b0),
        .D(next_state__0[0]),
        .G(\next_state_inferred__0/i__n_0 ),
        .GE(1'b1),
        .Q(next_state[0]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h4D08A8A8)) 
    \FSM_sequential_next_state_reg[0]_i_1 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(s_tlast),
        .I2(\FSM_sequential_state_reg_n_0_[1] ),
        .I3(s_tvalid),
        .I4(m_tready),
        .O(next_state__0[0]));
  (* XILINX_LEGACY_PRIM = "LD" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE GND:CLR" *) 
  LDCE #(
    .INIT(1'b0)) 
    \FSM_sequential_next_state_reg[1] 
       (.CLR(1'b0),
        .D(next_state__0[1]),
        .G(\next_state_inferred__0/i__n_0 ),
        .GE(1'b1),
        .Q(next_state[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h7C)) 
    \FSM_sequential_next_state_reg[1]_i_1 
       (.I0(m_tready),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(next_state__0[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(rst_n),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "HEADER_1:01,PAYLOAD:10,TAIL:11,HEADER_0:00" *) 
  FDCE \FSM_sequential_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(next_state[0]),
        .Q(\FSM_sequential_state_reg_n_0_[0] ));
  (* FSM_ENCODED_STATES = "HEADER_1:01,PAYLOAD:10,TAIL:11,HEADER_0:00" *) 
  FDCE \FSM_sequential_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(next_state[1]),
        .Q(\FSM_sequential_state_reg_n_0_[1] ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[0]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[0]),
        .O(m_tdata[0]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[10]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[10]),
        .O(m_tdata[10]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[11]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[11]),
        .O(m_tdata[11]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[12]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[12]),
        .O(m_tdata[12]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[13]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[13]),
        .O(m_tdata[13]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[14]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[14]),
        .O(m_tdata[14]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[15]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[15]),
        .O(m_tdata[15]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[16]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[16]),
        .O(m_tdata[16]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[17]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[17]),
        .O(m_tdata[17]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[18]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[18]),
        .O(m_tdata[18]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[19]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[19]),
        .O(m_tdata[19]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hC5)) 
    \m_tdata[1]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(prev_data[1]),
        .I2(\FSM_sequential_state_reg_n_0_[1] ),
        .O(m_tdata[1]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[20]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[20]),
        .O(m_tdata[20]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[21]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[21]),
        .O(m_tdata[21]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[22]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[22]),
        .O(m_tdata[22]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[23]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[23]),
        .O(m_tdata[23]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    \m_tdata[24]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(prev_data[24]),
        .O(m_tdata[24]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[25]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[25]),
        .O(m_tdata[25]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[26]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[26]),
        .O(m_tdata[26]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[27]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[27]),
        .O(m_tdata[27]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[28]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[28]),
        .O(m_tdata[28]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[29]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[29]),
        .O(m_tdata[29]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[2]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[2]),
        .O(m_tdata[2]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[30]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[30]),
        .O(m_tdata[30]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[31]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[31]),
        .O(m_tdata[31]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[32]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[32]),
        .O(m_tdata[32]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    \m_tdata[33]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(prev_data[33]),
        .O(m_tdata[33]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    \m_tdata[34]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(prev_data[34]),
        .O(m_tdata[34]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    \m_tdata[35]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(prev_data[35]),
        .O(m_tdata[35]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[36]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[36]),
        .O(m_tdata[36]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    \m_tdata[37]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(prev_data[37]),
        .O(m_tdata[37]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[38]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[38]),
        .O(m_tdata[38]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    \m_tdata[39]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(prev_data[39]),
        .O(m_tdata[39]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[3]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[3]),
        .O(m_tdata[3]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[40]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[40]),
        .O(m_tdata[40]));
  LUT2 #(
    .INIT(4'hB)) 
    \m_tdata[41]_INST_0 
       (.I0(prev_data[41]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .O(m_tdata[41]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    \m_tdata[42]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(prev_data[42]),
        .O(m_tdata[42]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    \m_tdata[43]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(prev_data[43]),
        .O(m_tdata[43]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    \m_tdata[44]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(prev_data[44]),
        .O(m_tdata[44]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    \m_tdata[45]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(prev_data[45]),
        .O(m_tdata[45]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    \m_tdata[46]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(prev_data[46]),
        .O(m_tdata[46]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hE2)) 
    \m_tdata[47]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(prev_data[47]),
        .O(m_tdata[47]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[48]_INST_0 
       (.I0(s_tdata[0]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[48]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h4D)) 
    \m_tdata[49]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(s_tdata[1]),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[49]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[4]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[4]),
        .O(m_tdata[4]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[50]_INST_0 
       (.I0(s_tdata[2]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[50]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[51]_INST_0 
       (.I0(s_tdata[3]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[51]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[52]_INST_0 
       (.I0(s_tdata[4]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[52]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[53]_INST_0 
       (.I0(s_tdata[5]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[53]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[54]_INST_0 
       (.I0(s_tdata[6]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[54]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[55]_INST_0 
       (.I0(s_tdata[7]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[55]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[56]_INST_0 
       (.I0(s_tdata[8]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[56]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[57]_INST_0 
       (.I0(s_tdata[9]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[57]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[58]_INST_0 
       (.I0(s_tdata[10]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[58]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[59]_INST_0 
       (.I0(s_tdata[11]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[59]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[5]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[5]),
        .O(m_tdata[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[60]_INST_0 
       (.I0(s_tdata[12]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[60]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[61]_INST_0 
       (.I0(s_tdata[13]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[61]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[62]_INST_0 
       (.I0(s_tdata[14]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[62]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \m_tdata[63]_INST_0 
       (.I0(s_tdata[15]),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tdata[63]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[6]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[6]),
        .O(m_tdata[6]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[7]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[7]),
        .O(m_tdata[7]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[8]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[8]),
        .O(m_tdata[8]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \m_tdata[9]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(prev_data[9]),
        .O(m_tdata[9]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \m_tkeep[6]_INST_0 
       (.I0(\FSM_sequential_state_reg_n_0_[1] ),
        .I1(\FSM_sequential_state_reg_n_0_[0] ),
        .O(m_tkeep));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    m_tlast_INST_0
       (.I0(\FSM_sequential_state_reg_n_0_[0] ),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .O(m_tlast));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    m_tvalid_INST_0
       (.I0(s_tvalid),
        .I1(\FSM_sequential_state_reg_n_0_[0] ),
        .I2(\FSM_sequential_state_reg_n_0_[1] ),
        .O(m_tvalid));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hFBF3)) 
    \next_state_inferred__0/i_ 
       (.I0(s_tvalid),
        .I1(\FSM_sequential_state_reg_n_0_[0] ),
        .I2(\FSM_sequential_state_reg_n_0_[1] ),
        .I3(m_tready),
        .O(\next_state_inferred__0/i__n_0 ));
  LUT4 #(
    .INIT(16'h2800)) 
    prev_data0
       (.I0(m_tready),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .I3(s_tvalid),
        .O(prev_data0__0));
  FDCE \prev_data_reg[0] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[16]),
        .Q(prev_data[0]));
  FDCE \prev_data_reg[10] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[26]),
        .Q(prev_data[10]));
  FDCE \prev_data_reg[11] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[27]),
        .Q(prev_data[11]));
  FDCE \prev_data_reg[12] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[28]),
        .Q(prev_data[12]));
  FDCE \prev_data_reg[13] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[29]),
        .Q(prev_data[13]));
  FDCE \prev_data_reg[14] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[30]),
        .Q(prev_data[14]));
  FDCE \prev_data_reg[15] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[31]),
        .Q(prev_data[15]));
  FDCE \prev_data_reg[16] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[32]),
        .Q(prev_data[16]));
  FDCE \prev_data_reg[17] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[33]),
        .Q(prev_data[17]));
  FDCE \prev_data_reg[18] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[34]),
        .Q(prev_data[18]));
  FDCE \prev_data_reg[19] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[35]),
        .Q(prev_data[19]));
  FDCE \prev_data_reg[1] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[17]),
        .Q(prev_data[1]));
  FDCE \prev_data_reg[20] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[36]),
        .Q(prev_data[20]));
  FDCE \prev_data_reg[21] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[37]),
        .Q(prev_data[21]));
  FDCE \prev_data_reg[22] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[38]),
        .Q(prev_data[22]));
  FDCE \prev_data_reg[23] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[39]),
        .Q(prev_data[23]));
  FDCE \prev_data_reg[24] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[40]),
        .Q(prev_data[24]));
  FDCE \prev_data_reg[25] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[41]),
        .Q(prev_data[25]));
  FDCE \prev_data_reg[26] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[42]),
        .Q(prev_data[26]));
  FDCE \prev_data_reg[27] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[43]),
        .Q(prev_data[27]));
  FDCE \prev_data_reg[28] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[44]),
        .Q(prev_data[28]));
  FDCE \prev_data_reg[29] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[45]),
        .Q(prev_data[29]));
  FDCE \prev_data_reg[2] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[18]),
        .Q(prev_data[2]));
  FDCE \prev_data_reg[30] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[46]),
        .Q(prev_data[30]));
  FDCE \prev_data_reg[31] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[47]),
        .Q(prev_data[31]));
  FDCE \prev_data_reg[32] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[48]),
        .Q(prev_data[32]));
  FDCE \prev_data_reg[33] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[49]),
        .Q(prev_data[33]));
  FDCE \prev_data_reg[34] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[50]),
        .Q(prev_data[34]));
  FDCE \prev_data_reg[35] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[51]),
        .Q(prev_data[35]));
  FDCE \prev_data_reg[36] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[52]),
        .Q(prev_data[36]));
  FDCE \prev_data_reg[37] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[53]),
        .Q(prev_data[37]));
  FDCE \prev_data_reg[38] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[54]),
        .Q(prev_data[38]));
  FDCE \prev_data_reg[39] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[55]),
        .Q(prev_data[39]));
  FDCE \prev_data_reg[3] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[19]),
        .Q(prev_data[3]));
  FDCE \prev_data_reg[40] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[56]),
        .Q(prev_data[40]));
  FDCE \prev_data_reg[41] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[57]),
        .Q(prev_data[41]));
  FDCE \prev_data_reg[42] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[58]),
        .Q(prev_data[42]));
  FDCE \prev_data_reg[43] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[59]),
        .Q(prev_data[43]));
  FDCE \prev_data_reg[44] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[60]),
        .Q(prev_data[44]));
  FDCE \prev_data_reg[45] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[61]),
        .Q(prev_data[45]));
  FDCE \prev_data_reg[46] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[62]),
        .Q(prev_data[46]));
  FDCE \prev_data_reg[47] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[63]),
        .Q(prev_data[47]));
  FDCE \prev_data_reg[4] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[20]),
        .Q(prev_data[4]));
  FDCE \prev_data_reg[5] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[21]),
        .Q(prev_data[5]));
  FDCE \prev_data_reg[6] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[22]),
        .Q(prev_data[6]));
  FDCE \prev_data_reg[7] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[23]),
        .Q(prev_data[7]));
  FDCE \prev_data_reg[8] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[24]),
        .Q(prev_data[8]));
  FDCE \prev_data_reg[9] 
       (.C(clk),
        .CE(prev_data0__0),
        .CLR(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(s_tdata[25]),
        .Q(prev_data[9]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'h28)) 
    s_tready_INST_0
       (.I0(m_tready),
        .I1(\FSM_sequential_state_reg_n_0_[1] ),
        .I2(\FSM_sequential_state_reg_n_0_[0] ),
        .O(s_tready));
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
