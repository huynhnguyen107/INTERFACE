// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Thu Dec 17 09:33:32 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {d:/FPGA/Vivaldo
//               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_ecpri_packet_parser_0_0/full_ecpri_ecpri_packet_parser_0_0_sim_netlist.v}
// Design      : full_ecpri_ecpri_packet_parser_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "full_ecpri_ecpri_packet_parser_0_0,ecpri_packet_parser,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "ecpri_packet_parser,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module full_ecpri_ecpri_packet_parser_0_0
   (clk,
    rst_n,
    tdata,
    tkeep,
    tvalid,
    tlast,
    tready,
    iq_ready,
    iq_valid,
    pc_id,
    seq_id,
    i0,
    q0,
    i1,
    q1,
    packet_done,
    packet_count,
    packet_error_count);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF interface_axis, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_ecpri_clk_rx, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TDATA" *) input [63:0]tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TKEEP" *) input [7:0]tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TVALID" *) input tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TLAST" *) input tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME interface_axis, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 156250000, PHASE 0.0, CLK_DOMAIN full_ecpri_clk_rx, LAYERED_METADATA undef, INSERT_VIP 0" *) output tready;
  input iq_ready;
  output iq_valid;
  output [15:0]pc_id;
  output [15:0]seq_id;
  output [15:0]i0;
  output [15:0]q0;
  output [15:0]i1;
  output [15:0]q1;
  output packet_done;
  output [31:0]packet_count;
  output [31:0]packet_error_count;

  wire clk;
  wire iq_ready;
  wire iq_valid;
  wire [31:0]packet_count;
  wire packet_done;
  wire [31:0]packet_error_count;
  wire [15:0]pc_id;
  wire rst_n;
  wire [15:0]seq_id;
  wire [63:0]tdata;
  wire [7:0]tkeep;
  wire tlast;
  wire tready;
  wire tvalid;

  assign i0[15:8] = tdata[7:0];
  assign i0[7:0] = tdata[15:8];
  assign i1[15:8] = tdata[39:32];
  assign i1[7:0] = tdata[47:40];
  assign q0[15:8] = tdata[23:16];
  assign q0[7:0] = tdata[31:24];
  assign q1[15:8] = tdata[55:48];
  assign q1[7:0] = tdata[63:56];
  full_ecpri_ecpri_packet_parser_0_0_ecpri_packet_parser inst
       (.clk(clk),
        .iq_ready(iq_ready),
        .iq_valid(iq_valid),
        .packet_count(packet_count),
        .packet_done(packet_done),
        .packet_error_count(packet_error_count),
        .pc_id(pc_id),
        .rst_n(rst_n),
        .seq_id(seq_id),
        .tdata(tdata),
        .tkeep(tkeep),
        .tlast(tlast),
        .tready(tready),
        .tvalid(tvalid));
endmodule

(* ORIG_REF_NAME = "ecpri_packet_parser" *) 
module full_ecpri_ecpri_packet_parser_0_0_ecpri_packet_parser
   (pc_id,
    seq_id,
    packet_done,
    packet_count,
    packet_error_count,
    iq_valid,
    tready,
    iq_ready,
    tlast,
    tvalid,
    clk,
    tdata,
    tkeep,
    rst_n);
  output [15:0]pc_id;
  output [15:0]seq_id;
  output packet_done;
  output [31:0]packet_count;
  output [31:0]packet_error_count;
  output iq_valid;
  output tready;
  input iq_ready;
  input tlast;
  input tvalid;
  input clk;
  input [63:0]tdata;
  input [7:0]tkeep;
  input rst_n;

  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_3_n_0 ;
  wire [3:0]beat_index;
  wire \beat_index[3]_i_1_n_0 ;
  wire \beat_index[3]_i_3_n_0 ;
  wire [3:0]beat_index_0;
  wire clk;
  wire iq_ready;
  wire iq_valid;
  wire iq_valid_INST_0_i_1_n_0;
  wire [31:0]packet_count;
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
  wire \packet_count_reg[31]_i_1_n_1 ;
  wire \packet_count_reg[31]_i_1_n_10 ;
  wire \packet_count_reg[31]_i_1_n_11 ;
  wire \packet_count_reg[31]_i_1_n_12 ;
  wire \packet_count_reg[31]_i_1_n_13 ;
  wire \packet_count_reg[31]_i_1_n_14 ;
  wire \packet_count_reg[31]_i_1_n_15 ;
  wire \packet_count_reg[31]_i_1_n_2 ;
  wire \packet_count_reg[31]_i_1_n_3 ;
  wire \packet_count_reg[31]_i_1_n_4 ;
  wire \packet_count_reg[31]_i_1_n_5 ;
  wire \packet_count_reg[31]_i_1_n_6 ;
  wire \packet_count_reg[31]_i_1_n_7 ;
  wire \packet_count_reg[31]_i_1_n_8 ;
  wire \packet_count_reg[31]_i_1_n_9 ;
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
  wire packet_done;
  wire packet_done1_out;
  wire [31:0]packet_error_count;
  wire \packet_error_count[31]_i_1_n_0 ;
  wire \packet_error_count[7]_i_2_n_0 ;
  wire \packet_error_count_reg[15]_i_1_n_0 ;
  wire \packet_error_count_reg[15]_i_1_n_1 ;
  wire \packet_error_count_reg[15]_i_1_n_10 ;
  wire \packet_error_count_reg[15]_i_1_n_11 ;
  wire \packet_error_count_reg[15]_i_1_n_12 ;
  wire \packet_error_count_reg[15]_i_1_n_13 ;
  wire \packet_error_count_reg[15]_i_1_n_14 ;
  wire \packet_error_count_reg[15]_i_1_n_15 ;
  wire \packet_error_count_reg[15]_i_1_n_2 ;
  wire \packet_error_count_reg[15]_i_1_n_3 ;
  wire \packet_error_count_reg[15]_i_1_n_4 ;
  wire \packet_error_count_reg[15]_i_1_n_5 ;
  wire \packet_error_count_reg[15]_i_1_n_6 ;
  wire \packet_error_count_reg[15]_i_1_n_7 ;
  wire \packet_error_count_reg[15]_i_1_n_8 ;
  wire \packet_error_count_reg[15]_i_1_n_9 ;
  wire \packet_error_count_reg[23]_i_1_n_0 ;
  wire \packet_error_count_reg[23]_i_1_n_1 ;
  wire \packet_error_count_reg[23]_i_1_n_10 ;
  wire \packet_error_count_reg[23]_i_1_n_11 ;
  wire \packet_error_count_reg[23]_i_1_n_12 ;
  wire \packet_error_count_reg[23]_i_1_n_13 ;
  wire \packet_error_count_reg[23]_i_1_n_14 ;
  wire \packet_error_count_reg[23]_i_1_n_15 ;
  wire \packet_error_count_reg[23]_i_1_n_2 ;
  wire \packet_error_count_reg[23]_i_1_n_3 ;
  wire \packet_error_count_reg[23]_i_1_n_4 ;
  wire \packet_error_count_reg[23]_i_1_n_5 ;
  wire \packet_error_count_reg[23]_i_1_n_6 ;
  wire \packet_error_count_reg[23]_i_1_n_7 ;
  wire \packet_error_count_reg[23]_i_1_n_8 ;
  wire \packet_error_count_reg[23]_i_1_n_9 ;
  wire \packet_error_count_reg[31]_i_2_n_1 ;
  wire \packet_error_count_reg[31]_i_2_n_10 ;
  wire \packet_error_count_reg[31]_i_2_n_11 ;
  wire \packet_error_count_reg[31]_i_2_n_12 ;
  wire \packet_error_count_reg[31]_i_2_n_13 ;
  wire \packet_error_count_reg[31]_i_2_n_14 ;
  wire \packet_error_count_reg[31]_i_2_n_15 ;
  wire \packet_error_count_reg[31]_i_2_n_2 ;
  wire \packet_error_count_reg[31]_i_2_n_3 ;
  wire \packet_error_count_reg[31]_i_2_n_4 ;
  wire \packet_error_count_reg[31]_i_2_n_5 ;
  wire \packet_error_count_reg[31]_i_2_n_6 ;
  wire \packet_error_count_reg[31]_i_2_n_7 ;
  wire \packet_error_count_reg[31]_i_2_n_8 ;
  wire \packet_error_count_reg[31]_i_2_n_9 ;
  wire \packet_error_count_reg[7]_i_1_n_0 ;
  wire \packet_error_count_reg[7]_i_1_n_1 ;
  wire \packet_error_count_reg[7]_i_1_n_10 ;
  wire \packet_error_count_reg[7]_i_1_n_11 ;
  wire \packet_error_count_reg[7]_i_1_n_12 ;
  wire \packet_error_count_reg[7]_i_1_n_13 ;
  wire \packet_error_count_reg[7]_i_1_n_14 ;
  wire \packet_error_count_reg[7]_i_1_n_15 ;
  wire \packet_error_count_reg[7]_i_1_n_2 ;
  wire \packet_error_count_reg[7]_i_1_n_3 ;
  wire \packet_error_count_reg[7]_i_1_n_4 ;
  wire \packet_error_count_reg[7]_i_1_n_5 ;
  wire \packet_error_count_reg[7]_i_1_n_6 ;
  wire \packet_error_count_reg[7]_i_1_n_7 ;
  wire \packet_error_count_reg[7]_i_1_n_8 ;
  wire \packet_error_count_reg[7]_i_1_n_9 ;
  wire [15:0]pc_id;
  wire \pc_id[15]_i_10_n_0 ;
  wire \pc_id[15]_i_11_n_0 ;
  wire \pc_id[15]_i_12_n_0 ;
  wire \pc_id[15]_i_13_n_0 ;
  wire \pc_id[15]_i_14_n_0 ;
  wire \pc_id[15]_i_15_n_0 ;
  wire \pc_id[15]_i_16_n_0 ;
  wire \pc_id[15]_i_1_n_0 ;
  wire \pc_id[15]_i_2_n_0 ;
  wire \pc_id[15]_i_3_n_0 ;
  wire \pc_id[15]_i_4_n_0 ;
  wire \pc_id[15]_i_5_n_0 ;
  wire \pc_id[15]_i_6_n_0 ;
  wire \pc_id[15]_i_7_n_0 ;
  wire \pc_id[15]_i_8_n_0 ;
  wire \pc_id[15]_i_9_n_0 ;
  wire rst_n;
  wire [15:0]seq_id;
  wire [1:0]state__0;
  wire [1:0]state__1;
  wire [63:0]tdata;
  wire [7:0]tkeep;
  wire tlast;
  wire tready;
  wire tready_INST_0_i_1_n_0;
  wire tready_INST_0_i_2_n_0;
  wire tready_INST_0_i_3_n_0;
  wire tvalid;
  wire [7:7]\NLW_packet_count_reg[31]_i_1_CO_UNCONNECTED ;
  wire [7:7]\NLW_packet_error_count_reg[31]_i_2_CO_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(state__0[1]),
        .I1(state__0[0]),
        .I2(\pc_id[15]_i_3_n_0 ),
        .O(state__1[0]));
  LUT6 #(
    .INIT(64'h50505000D0D0D0D0)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(state__0[1]),
        .I1(tlast),
        .I2(\FSM_sequential_state[1]_i_3_n_0 ),
        .I3(tready_INST_0_i_1_n_0),
        .I4(iq_valid_INST_0_i_1_n_0),
        .I5(state__0[0]),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00400045)) 
    \FSM_sequential_state[1]_i_2 
       (.I0(tlast),
        .I1(iq_valid_INST_0_i_1_n_0),
        .I2(state__0[0]),
        .I3(state__0[1]),
        .I4(\pc_id[15]_i_3_n_0 ),
        .O(state__1[1]));
  LUT6 #(
    .INIT(64'hFEFFFFFE00000000)) 
    \FSM_sequential_state[1]_i_3 
       (.I0(iq_ready),
        .I1(\beat_index[3]_i_3_n_0 ),
        .I2(tready_INST_0_i_2_n_0),
        .I3(tready_INST_0_i_1_n_0),
        .I4(tlast),
        .I5(tvalid),
        .O(\FSM_sequential_state[1]_i_3_n_0 ));
  (* FSM_ENCODED_STATES = "PAYLOAD:01,DROP:10,HEADER:00" *) 
  FDCE \FSM_sequential_state_reg[0] 
       (.C(clk),
        .CE(\FSM_sequential_state[1]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(state__1[0]),
        .Q(state__0[0]));
  (* FSM_ENCODED_STATES = "PAYLOAD:01,DROP:10,HEADER:00" *) 
  FDCE \FSM_sequential_state_reg[1] 
       (.C(clk),
        .CE(\FSM_sequential_state[1]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(state__1[1]),
        .Q(state__0[1]));
  LUT5 #(
    .INIT(32'h05050507)) 
    \beat_index[0]_i_1 
       (.I0(state__0[0]),
        .I1(beat_index[0]),
        .I2(state__0[1]),
        .I3(tready_INST_0_i_1_n_0),
        .I4(iq_valid_INST_0_i_1_n_0),
        .O(beat_index_0[0]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00000440)) 
    \beat_index[1]_i_1 
       (.I0(state__0[1]),
        .I1(state__0[0]),
        .I2(beat_index[0]),
        .I3(beat_index[1]),
        .I4(iq_valid_INST_0_i_1_n_0),
        .O(beat_index_0[1]));
  LUT6 #(
    .INIT(64'h00000000006A0000)) 
    \beat_index[2]_i_1 
       (.I0(beat_index[2]),
        .I1(beat_index[1]),
        .I2(beat_index[0]),
        .I3(state__0[1]),
        .I4(state__0[0]),
        .I5(iq_valid_INST_0_i_1_n_0),
        .O(beat_index_0[2]));
  LUT5 #(
    .INIT(32'h08CC08C0)) 
    \beat_index[3]_i_1 
       (.I0(tlast),
        .I1(\FSM_sequential_state[1]_i_3_n_0 ),
        .I2(state__0[0]),
        .I3(state__0[1]),
        .I4(\pc_id[15]_i_3_n_0 ),
        .O(\beat_index[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000014444440)) 
    \beat_index[3]_i_2 
       (.I0(iq_valid_INST_0_i_1_n_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(\beat_index[3]_i_3_n_0 ),
        .O(beat_index_0[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \beat_index[3]_i_3 
       (.I0(state__0[1]),
        .I1(state__0[0]),
        .O(\beat_index[3]_i_3_n_0 ));
  FDCE \beat_index_reg[0] 
       (.C(clk),
        .CE(\beat_index[3]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(beat_index_0[0]),
        .Q(beat_index[0]));
  FDCE \beat_index_reg[1] 
       (.C(clk),
        .CE(\beat_index[3]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(beat_index_0[1]),
        .Q(beat_index[1]));
  FDCE \beat_index_reg[2] 
       (.C(clk),
        .CE(\beat_index[3]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(beat_index_0[2]),
        .Q(beat_index[2]));
  FDCE \beat_index_reg[3] 
       (.C(clk),
        .CE(\beat_index[3]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(beat_index_0[3]),
        .Q(beat_index[3]));
  LUT4 #(
    .INIT(16'h0040)) 
    iq_valid_INST_0
       (.I0(state__0[1]),
        .I1(state__0[0]),
        .I2(tvalid),
        .I3(iq_valid_INST_0_i_1_n_0),
        .O(iq_valid));
  LUT6 #(
    .INIT(64'hFFFFFEFFAAAAABAA)) 
    iq_valid_INST_0_i_1
       (.I0(tready_INST_0_i_2_n_0),
        .I1(beat_index[1]),
        .I2(beat_index[0]),
        .I3(beat_index[3]),
        .I4(beat_index[2]),
        .I5(tlast),
        .O(iq_valid_INST_0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \packet_count[7]_i_2 
       (.I0(packet_count[0]),
        .O(\packet_count[7]_i_2_n_0 ));
  FDCE \packet_count_reg[0] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_15 ),
        .Q(packet_count[0]));
  FDCE \packet_count_reg[10] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_13 ),
        .Q(packet_count[10]));
  FDCE \packet_count_reg[11] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_12 ),
        .Q(packet_count[11]));
  FDCE \packet_count_reg[12] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_11 ),
        .Q(packet_count[12]));
  FDCE \packet_count_reg[13] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_10 ),
        .Q(packet_count[13]));
  FDCE \packet_count_reg[14] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_9 ),
        .Q(packet_count[14]));
  FDCE \packet_count_reg[15] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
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
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_15 ),
        .Q(packet_count[16]));
  FDCE \packet_count_reg[17] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_14 ),
        .Q(packet_count[17]));
  FDCE \packet_count_reg[18] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_13 ),
        .Q(packet_count[18]));
  FDCE \packet_count_reg[19] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_12 ),
        .Q(packet_count[19]));
  FDCE \packet_count_reg[1] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_14 ),
        .Q(packet_count[1]));
  FDCE \packet_count_reg[20] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_11 ),
        .Q(packet_count[20]));
  FDCE \packet_count_reg[21] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_10 ),
        .Q(packet_count[21]));
  FDCE \packet_count_reg[22] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[23]_i_1_n_9 ),
        .Q(packet_count[22]));
  FDCE \packet_count_reg[23] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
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
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_1_n_15 ),
        .Q(packet_count[24]));
  FDCE \packet_count_reg[25] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_1_n_14 ),
        .Q(packet_count[25]));
  FDCE \packet_count_reg[26] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_1_n_13 ),
        .Q(packet_count[26]));
  FDCE \packet_count_reg[27] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_1_n_12 ),
        .Q(packet_count[27]));
  FDCE \packet_count_reg[28] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_1_n_11 ),
        .Q(packet_count[28]));
  FDCE \packet_count_reg[29] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_1_n_10 ),
        .Q(packet_count[29]));
  FDCE \packet_count_reg[2] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_13 ),
        .Q(packet_count[2]));
  FDCE \packet_count_reg[30] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_1_n_9 ),
        .Q(packet_count[30]));
  FDCE \packet_count_reg[31] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[31]_i_1_n_8 ),
        .Q(packet_count[31]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \packet_count_reg[31]_i_1 
       (.CI(\packet_count_reg[23]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_packet_count_reg[31]_i_1_CO_UNCONNECTED [7],\packet_count_reg[31]_i_1_n_1 ,\packet_count_reg[31]_i_1_n_2 ,\packet_count_reg[31]_i_1_n_3 ,\packet_count_reg[31]_i_1_n_4 ,\packet_count_reg[31]_i_1_n_5 ,\packet_count_reg[31]_i_1_n_6 ,\packet_count_reg[31]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\packet_count_reg[31]_i_1_n_8 ,\packet_count_reg[31]_i_1_n_9 ,\packet_count_reg[31]_i_1_n_10 ,\packet_count_reg[31]_i_1_n_11 ,\packet_count_reg[31]_i_1_n_12 ,\packet_count_reg[31]_i_1_n_13 ,\packet_count_reg[31]_i_1_n_14 ,\packet_count_reg[31]_i_1_n_15 }),
        .S(packet_count[31:24]));
  FDCE \packet_count_reg[3] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_12 ),
        .Q(packet_count[3]));
  FDCE \packet_count_reg[4] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_11 ),
        .Q(packet_count[4]));
  FDCE \packet_count_reg[5] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_10 ),
        .Q(packet_count[5]));
  FDCE \packet_count_reg[6] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[7]_i_1_n_9 ),
        .Q(packet_count[6]));
  FDCE \packet_count_reg[7] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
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
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_15 ),
        .Q(packet_count[8]));
  FDCE \packet_count_reg[9] 
       (.C(clk),
        .CE(packet_done1_out),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_count_reg[15]_i_1_n_14 ),
        .Q(packet_count[9]));
  LUT6 #(
    .INIT(64'h0000400000000000)) 
    packet_done_i_1
       (.I0(iq_valid_INST_0_i_1_n_0),
        .I1(tvalid),
        .I2(iq_ready),
        .I3(state__0[0]),
        .I4(state__0[1]),
        .I5(tready_INST_0_i_1_n_0),
        .O(packet_done1_out));
  FDCE packet_done_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(packet_done1_out),
        .Q(packet_done));
  LUT5 #(
    .INIT(32'h0080008A)) 
    \packet_error_count[31]_i_1 
       (.I0(tvalid),
        .I1(iq_valid_INST_0_i_1_n_0),
        .I2(state__0[0]),
        .I3(state__0[1]),
        .I4(\pc_id[15]_i_3_n_0 ),
        .O(\packet_error_count[31]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \packet_error_count[7]_i_2 
       (.I0(packet_error_count[0]),
        .O(\packet_error_count[7]_i_2_n_0 ));
  FDCE \packet_error_count_reg[0] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[7]_i_1_n_15 ),
        .Q(packet_error_count[0]));
  FDCE \packet_error_count_reg[10] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[15]_i_1_n_13 ),
        .Q(packet_error_count[10]));
  FDCE \packet_error_count_reg[11] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[15]_i_1_n_12 ),
        .Q(packet_error_count[11]));
  FDCE \packet_error_count_reg[12] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[15]_i_1_n_11 ),
        .Q(packet_error_count[12]));
  FDCE \packet_error_count_reg[13] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[15]_i_1_n_10 ),
        .Q(packet_error_count[13]));
  FDCE \packet_error_count_reg[14] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[15]_i_1_n_9 ),
        .Q(packet_error_count[14]));
  FDCE \packet_error_count_reg[15] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[15]_i_1_n_8 ),
        .Q(packet_error_count[15]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \packet_error_count_reg[15]_i_1 
       (.CI(\packet_error_count_reg[7]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\packet_error_count_reg[15]_i_1_n_0 ,\packet_error_count_reg[15]_i_1_n_1 ,\packet_error_count_reg[15]_i_1_n_2 ,\packet_error_count_reg[15]_i_1_n_3 ,\packet_error_count_reg[15]_i_1_n_4 ,\packet_error_count_reg[15]_i_1_n_5 ,\packet_error_count_reg[15]_i_1_n_6 ,\packet_error_count_reg[15]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\packet_error_count_reg[15]_i_1_n_8 ,\packet_error_count_reg[15]_i_1_n_9 ,\packet_error_count_reg[15]_i_1_n_10 ,\packet_error_count_reg[15]_i_1_n_11 ,\packet_error_count_reg[15]_i_1_n_12 ,\packet_error_count_reg[15]_i_1_n_13 ,\packet_error_count_reg[15]_i_1_n_14 ,\packet_error_count_reg[15]_i_1_n_15 }),
        .S(packet_error_count[15:8]));
  FDCE \packet_error_count_reg[16] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[23]_i_1_n_15 ),
        .Q(packet_error_count[16]));
  FDCE \packet_error_count_reg[17] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[23]_i_1_n_14 ),
        .Q(packet_error_count[17]));
  FDCE \packet_error_count_reg[18] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[23]_i_1_n_13 ),
        .Q(packet_error_count[18]));
  FDCE \packet_error_count_reg[19] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[23]_i_1_n_12 ),
        .Q(packet_error_count[19]));
  FDCE \packet_error_count_reg[1] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[7]_i_1_n_14 ),
        .Q(packet_error_count[1]));
  FDCE \packet_error_count_reg[20] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[23]_i_1_n_11 ),
        .Q(packet_error_count[20]));
  FDCE \packet_error_count_reg[21] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[23]_i_1_n_10 ),
        .Q(packet_error_count[21]));
  FDCE \packet_error_count_reg[22] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[23]_i_1_n_9 ),
        .Q(packet_error_count[22]));
  FDCE \packet_error_count_reg[23] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[23]_i_1_n_8 ),
        .Q(packet_error_count[23]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \packet_error_count_reg[23]_i_1 
       (.CI(\packet_error_count_reg[15]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\packet_error_count_reg[23]_i_1_n_0 ,\packet_error_count_reg[23]_i_1_n_1 ,\packet_error_count_reg[23]_i_1_n_2 ,\packet_error_count_reg[23]_i_1_n_3 ,\packet_error_count_reg[23]_i_1_n_4 ,\packet_error_count_reg[23]_i_1_n_5 ,\packet_error_count_reg[23]_i_1_n_6 ,\packet_error_count_reg[23]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\packet_error_count_reg[23]_i_1_n_8 ,\packet_error_count_reg[23]_i_1_n_9 ,\packet_error_count_reg[23]_i_1_n_10 ,\packet_error_count_reg[23]_i_1_n_11 ,\packet_error_count_reg[23]_i_1_n_12 ,\packet_error_count_reg[23]_i_1_n_13 ,\packet_error_count_reg[23]_i_1_n_14 ,\packet_error_count_reg[23]_i_1_n_15 }),
        .S(packet_error_count[23:16]));
  FDCE \packet_error_count_reg[24] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[31]_i_2_n_15 ),
        .Q(packet_error_count[24]));
  FDCE \packet_error_count_reg[25] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[31]_i_2_n_14 ),
        .Q(packet_error_count[25]));
  FDCE \packet_error_count_reg[26] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[31]_i_2_n_13 ),
        .Q(packet_error_count[26]));
  FDCE \packet_error_count_reg[27] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[31]_i_2_n_12 ),
        .Q(packet_error_count[27]));
  FDCE \packet_error_count_reg[28] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[31]_i_2_n_11 ),
        .Q(packet_error_count[28]));
  FDCE \packet_error_count_reg[29] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[31]_i_2_n_10 ),
        .Q(packet_error_count[29]));
  FDCE \packet_error_count_reg[2] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[7]_i_1_n_13 ),
        .Q(packet_error_count[2]));
  FDCE \packet_error_count_reg[30] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[31]_i_2_n_9 ),
        .Q(packet_error_count[30]));
  FDCE \packet_error_count_reg[31] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[31]_i_2_n_8 ),
        .Q(packet_error_count[31]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \packet_error_count_reg[31]_i_2 
       (.CI(\packet_error_count_reg[23]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_packet_error_count_reg[31]_i_2_CO_UNCONNECTED [7],\packet_error_count_reg[31]_i_2_n_1 ,\packet_error_count_reg[31]_i_2_n_2 ,\packet_error_count_reg[31]_i_2_n_3 ,\packet_error_count_reg[31]_i_2_n_4 ,\packet_error_count_reg[31]_i_2_n_5 ,\packet_error_count_reg[31]_i_2_n_6 ,\packet_error_count_reg[31]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\packet_error_count_reg[31]_i_2_n_8 ,\packet_error_count_reg[31]_i_2_n_9 ,\packet_error_count_reg[31]_i_2_n_10 ,\packet_error_count_reg[31]_i_2_n_11 ,\packet_error_count_reg[31]_i_2_n_12 ,\packet_error_count_reg[31]_i_2_n_13 ,\packet_error_count_reg[31]_i_2_n_14 ,\packet_error_count_reg[31]_i_2_n_15 }),
        .S(packet_error_count[31:24]));
  FDCE \packet_error_count_reg[3] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[7]_i_1_n_12 ),
        .Q(packet_error_count[3]));
  FDCE \packet_error_count_reg[4] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[7]_i_1_n_11 ),
        .Q(packet_error_count[4]));
  FDCE \packet_error_count_reg[5] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[7]_i_1_n_10 ),
        .Q(packet_error_count[5]));
  FDCE \packet_error_count_reg[6] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[7]_i_1_n_9 ),
        .Q(packet_error_count[6]));
  FDCE \packet_error_count_reg[7] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[7]_i_1_n_8 ),
        .Q(packet_error_count[7]));
  (* ADDER_THRESHOLD = "16" *) 
  CARRY8 \packet_error_count_reg[7]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\packet_error_count_reg[7]_i_1_n_0 ,\packet_error_count_reg[7]_i_1_n_1 ,\packet_error_count_reg[7]_i_1_n_2 ,\packet_error_count_reg[7]_i_1_n_3 ,\packet_error_count_reg[7]_i_1_n_4 ,\packet_error_count_reg[7]_i_1_n_5 ,\packet_error_count_reg[7]_i_1_n_6 ,\packet_error_count_reg[7]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .O({\packet_error_count_reg[7]_i_1_n_8 ,\packet_error_count_reg[7]_i_1_n_9 ,\packet_error_count_reg[7]_i_1_n_10 ,\packet_error_count_reg[7]_i_1_n_11 ,\packet_error_count_reg[7]_i_1_n_12 ,\packet_error_count_reg[7]_i_1_n_13 ,\packet_error_count_reg[7]_i_1_n_14 ,\packet_error_count_reg[7]_i_1_n_15 }),
        .S({packet_error_count[7:1],\packet_error_count[7]_i_2_n_0 }));
  FDCE \packet_error_count_reg[8] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[15]_i_1_n_15 ),
        .Q(packet_error_count[8]));
  FDCE \packet_error_count_reg[9] 
       (.C(clk),
        .CE(\packet_error_count[31]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(\packet_error_count_reg[15]_i_1_n_14 ),
        .Q(packet_error_count[9]));
  LUT4 #(
    .INIT(16'h0008)) 
    \pc_id[15]_i_1 
       (.I0(tvalid),
        .I1(\pc_id[15]_i_3_n_0 ),
        .I2(state__0[0]),
        .I3(state__0[1]),
        .O(\pc_id[15]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pc_id[15]_i_10 
       (.I0(tdata[20]),
        .I1(tdata[31]),
        .I2(tdata[7]),
        .I3(tdata[42]),
        .O(\pc_id[15]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pc_id[15]_i_11 
       (.I0(tdata[36]),
        .I1(tdata[34]),
        .I2(tdata[24]),
        .I3(tdata[12]),
        .O(\pc_id[15]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pc_id[15]_i_12 
       (.I0(tdata[17]),
        .I1(tdata[10]),
        .I2(tdata[47]),
        .I3(tdata[29]),
        .O(\pc_id[15]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hFFEF)) 
    \pc_id[15]_i_13 
       (.I0(tdata[41]),
        .I1(tdata[1]),
        .I2(tdata[4]),
        .I3(tdata[15]),
        .O(\pc_id[15]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pc_id[15]_i_14 
       (.I0(tdata[18]),
        .I1(tdata[14]),
        .I2(tdata[6]),
        .I3(tdata[8]),
        .O(\pc_id[15]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pc_id[15]_i_15 
       (.I0(tdata[32]),
        .I1(tdata[19]),
        .I2(tdata[21]),
        .I3(tdata[28]),
        .O(\pc_id[15]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pc_id[15]_i_16 
       (.I0(tdata[38]),
        .I1(tdata[27]),
        .I2(tdata[45]),
        .I3(tdata[43]),
        .O(\pc_id[15]_i_16_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pc_id[15]_i_2 
       (.I0(rst_n),
        .O(\pc_id[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000010)) 
    \pc_id[15]_i_3 
       (.I0(tready_INST_0_i_2_n_0),
        .I1(\pc_id[15]_i_4_n_0 ),
        .I2(\pc_id[15]_i_5_n_0 ),
        .I3(\pc_id[15]_i_6_n_0 ),
        .I4(\pc_id[15]_i_7_n_0 ),
        .I5(\pc_id[15]_i_8_n_0 ),
        .O(\pc_id[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFD)) 
    \pc_id[15]_i_4 
       (.I0(tdata[30]),
        .I1(tdata[37]),
        .I2(tdata[16]),
        .I3(tdata[0]),
        .I4(tdata[3]),
        .I5(tdata[39]),
        .O(\pc_id[15]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \pc_id[15]_i_5 
       (.I0(tlast),
        .I1(tdata[46]),
        .I2(tdata[13]),
        .I3(tdata[33]),
        .I4(\pc_id[15]_i_9_n_0 ),
        .O(\pc_id[15]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFEFF)) 
    \pc_id[15]_i_6 
       (.I0(tdata[23]),
        .I1(tdata[44]),
        .I2(tdata[2]),
        .I3(tdata[26]),
        .I4(\pc_id[15]_i_10_n_0 ),
        .O(\pc_id[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pc_id[15]_i_7 
       (.I0(\pc_id[15]_i_11_n_0 ),
        .I1(\pc_id[15]_i_12_n_0 ),
        .I2(\pc_id[15]_i_13_n_0 ),
        .I3(\pc_id[15]_i_14_n_0 ),
        .O(\pc_id[15]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFB)) 
    \pc_id[15]_i_8 
       (.I0(tdata[25]),
        .I1(tdata[40]),
        .I2(tdata[11]),
        .I3(\pc_id[15]_i_15_n_0 ),
        .I4(\pc_id[15]_i_16_n_0 ),
        .O(\pc_id[15]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pc_id[15]_i_9 
       (.I0(tdata[22]),
        .I1(tdata[9]),
        .I2(tdata[5]),
        .I3(tdata[35]),
        .O(\pc_id[15]_i_9_n_0 ));
  FDCE \pc_id_reg[0] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[40]),
        .Q(pc_id[0]));
  FDCE \pc_id_reg[10] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[34]),
        .Q(pc_id[10]));
  FDCE \pc_id_reg[11] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[35]),
        .Q(pc_id[11]));
  FDCE \pc_id_reg[12] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[36]),
        .Q(pc_id[12]));
  FDCE \pc_id_reg[13] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[37]),
        .Q(pc_id[13]));
  FDCE \pc_id_reg[14] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[38]),
        .Q(pc_id[14]));
  FDCE \pc_id_reg[15] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[39]),
        .Q(pc_id[15]));
  FDCE \pc_id_reg[1] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[41]),
        .Q(pc_id[1]));
  FDCE \pc_id_reg[2] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[42]),
        .Q(pc_id[2]));
  FDCE \pc_id_reg[3] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[43]),
        .Q(pc_id[3]));
  FDCE \pc_id_reg[4] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[44]),
        .Q(pc_id[4]));
  FDCE \pc_id_reg[5] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[45]),
        .Q(pc_id[5]));
  FDCE \pc_id_reg[6] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[46]),
        .Q(pc_id[6]));
  FDCE \pc_id_reg[7] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[47]),
        .Q(pc_id[7]));
  FDCE \pc_id_reg[8] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[32]),
        .Q(pc_id[8]));
  FDCE \pc_id_reg[9] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[33]),
        .Q(pc_id[9]));
  FDCE \seq_id_reg[0] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[56]),
        .Q(seq_id[0]));
  FDCE \seq_id_reg[10] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[50]),
        .Q(seq_id[10]));
  FDCE \seq_id_reg[11] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[51]),
        .Q(seq_id[11]));
  FDCE \seq_id_reg[12] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[52]),
        .Q(seq_id[12]));
  FDCE \seq_id_reg[13] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[53]),
        .Q(seq_id[13]));
  FDCE \seq_id_reg[14] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[54]),
        .Q(seq_id[14]));
  FDCE \seq_id_reg[15] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[55]),
        .Q(seq_id[15]));
  FDCE \seq_id_reg[1] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[57]),
        .Q(seq_id[1]));
  FDCE \seq_id_reg[2] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[58]),
        .Q(seq_id[2]));
  FDCE \seq_id_reg[3] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[59]),
        .Q(seq_id[3]));
  FDCE \seq_id_reg[4] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[60]),
        .Q(seq_id[4]));
  FDCE \seq_id_reg[5] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[61]),
        .Q(seq_id[5]));
  FDCE \seq_id_reg[6] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[62]),
        .Q(seq_id[6]));
  FDCE \seq_id_reg[7] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[63]),
        .Q(seq_id[7]));
  FDCE \seq_id_reg[8] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[48]),
        .Q(seq_id[8]));
  FDCE \seq_id_reg[9] 
       (.C(clk),
        .CE(\pc_id[15]_i_1_n_0 ),
        .CLR(\pc_id[15]_i_2_n_0 ),
        .D(tdata[49]),
        .Q(seq_id[9]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFF6FFFF)) 
    tready_INST_0
       (.I0(tlast),
        .I1(tready_INST_0_i_1_n_0),
        .I2(tready_INST_0_i_2_n_0),
        .I3(state__0[1]),
        .I4(state__0[0]),
        .I5(iq_ready),
        .O(tready));
  LUT4 #(
    .INIT(16'h0010)) 
    tready_INST_0_i_1
       (.I0(beat_index[1]),
        .I1(beat_index[0]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .O(tready_INST_0_i_1_n_0));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    tready_INST_0_i_2
       (.I0(tkeep[3]),
        .I1(tkeep[1]),
        .I2(tkeep[7]),
        .I3(tkeep[4]),
        .I4(tready_INST_0_i_3_n_0),
        .O(tready_INST_0_i_2_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    tready_INST_0_i_3
       (.I0(tkeep[0]),
        .I1(tkeep[2]),
        .I2(tkeep[5]),
        .I3(tkeep[6]),
        .O(tready_INST_0_i_3_n_0));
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
