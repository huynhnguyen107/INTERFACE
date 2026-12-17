// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Thu Dec 17 09:33:32 2026
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {d:/FPGA/Vivaldo
//               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_ecpri_packet_generat_0_0/full_ecpri_ecpri_packet_generat_0_0_sim_netlist.v}
// Design      : full_ecpri_ecpri_packet_generat_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "full_ecpri_ecpri_packet_generat_0_0,ecpri_packet_generator,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "ecpri_packet_generator,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module full_ecpri_ecpri_packet_generat_0_0
   (clk,
    rst_n,
    start,
    tready,
    tdata,
    tkeep,
    tvalid,
    tlast,
    busy);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF interface_axis, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_ecpri_clk, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  input start;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TREADY" *) input tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TDATA" *) output [63:0]tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TKEEP" *) output [7:0]tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TVALID" *) output tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TLAST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME interface_axis, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 156250000, PHASE 0.0, CLK_DOMAIN full_ecpri_clk, LAYERED_METADATA undef, INSERT_VIP 0" *) output tlast;
  output busy;

  wire \<const0> ;
  wire clk;
  wire rst_n;
  wire start;
  wire [63:4]\^tdata ;
  wire [7:7]\^tkeep ;
  wire tlast;
  wire tready;

  assign busy = \^tkeep [7];
  assign tdata[63:41] = \^tdata [63:41];
  assign tdata[40] = \^tkeep [7];
  assign tdata[39:16] = \^tdata [39:16];
  assign tdata[15:9] = \^tdata [47:41];
  assign tdata[8] = \<const0> ;
  assign tdata[7:5] = \^tdata [39:37];
  assign tdata[4] = \^tdata [4];
  assign tdata[3:0] = \^tdata [35:32];
  assign tkeep[7] = \^tkeep [7];
  assign tkeep[6] = \^tkeep [7];
  assign tkeep[5] = \^tkeep [7];
  assign tkeep[4] = \^tkeep [7];
  assign tkeep[3] = \^tkeep [7];
  assign tkeep[2] = \^tkeep [7];
  assign tkeep[1] = \^tkeep [7];
  assign tkeep[0] = \^tkeep [7];
  assign tvalid = \^tkeep [7];
  GND GND
       (.G(\<const0> ));
  full_ecpri_ecpri_packet_generat_0_0_ecpri_packet_generator inst
       (.busy_reg_0(\^tkeep ),
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .tdata({\^tdata [63:41],\^tdata [39:16],\^tdata [4]}),
        .tlast(tlast),
        .tready(tready));
endmodule

(* ORIG_REF_NAME = "ecpri_packet_generator" *) 
module full_ecpri_ecpri_packet_generat_0_0_ecpri_packet_generator
   (busy_reg_0,
    tdata,
    tlast,
    clk,
    tready,
    start,
    rst_n);
  output busy_reg_0;
  output [47:0]tdata;
  output tlast;
  input clk;
  input tready;
  input start;
  input rst_n;

  wire [3:0]beat_index;
  wire \beat_index[3]_i_1_n_0 ;
  wire busy_i_1_n_0;
  wire busy_i_2_n_0;
  wire busy_i_3_n_0;
  wire busy_reg_0;
  wire clk;
  wire [15:1]p_0_in;
  wire [15:0]p_0_in__0;
  wire [3:0]p_1_in;
  wire [1:1]q1;
  wire rst_n;
  wire sample_counter;
  wire sample_counter0_carry__0_n_1;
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
  wire [15:1]sample_counter_reg;
  wire seq_id;
  wire seq_id0_carry__0_n_2;
  wire seq_id0_carry__0_n_3;
  wire seq_id0_carry__0_n_4;
  wire seq_id0_carry__0_n_5;
  wire seq_id0_carry__0_n_6;
  wire seq_id0_carry__0_n_7;
  wire seq_id0_carry_n_0;
  wire seq_id0_carry_n_1;
  wire seq_id0_carry_n_2;
  wire seq_id0_carry_n_3;
  wire seq_id0_carry_n_4;
  wire seq_id0_carry_n_5;
  wire seq_id0_carry_n_6;
  wire seq_id0_carry_n_7;
  wire [15:0]seq_id_reg;
  wire start;
  wire [47:0]tdata;
  wire \tdata[63]_INST_0_i_1_n_0 ;
  wire tlast;
  wire tready;
  wire [0:0]NLW_sample_counter0_carry_O_UNCONNECTED;
  wire [7:7]NLW_sample_counter0_carry__0_CO_UNCONNECTED;
  wire [7:6]NLW_seq_id0_carry__0_CO_UNCONNECTED;
  wire [7:7]NLW_seq_id0_carry__0_O_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h22222022)) 
    \beat_index[0]_i_1 
       (.I0(busy_reg_0),
        .I1(beat_index[0]),
        .I2(beat_index[2]),
        .I3(beat_index[3]),
        .I4(beat_index[1]),
        .O(p_1_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \beat_index[1]_i_1 
       (.I0(busy_reg_0),
        .I1(beat_index[0]),
        .I2(beat_index[1]),
        .O(p_1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \beat_index[2]_i_1 
       (.I0(busy_reg_0),
        .I1(beat_index[2]),
        .I2(beat_index[0]),
        .I3(beat_index[1]),
        .O(p_1_in[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    \beat_index[3]_i_1 
       (.I0(tready),
        .I1(busy_reg_0),
        .I2(start),
        .O(\beat_index[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h2A80A800)) 
    \beat_index[3]_i_2 
       (.I0(busy_reg_0),
        .I1(beat_index[2]),
        .I2(beat_index[0]),
        .I3(beat_index[3]),
        .I4(beat_index[1]),
        .O(p_1_in[3]));
  FDCE \beat_index_reg[0] 
       (.C(clk),
        .CE(\beat_index[3]_i_1_n_0 ),
        .CLR(busy_i_2_n_0),
        .D(p_1_in[0]),
        .Q(beat_index[0]));
  FDCE \beat_index_reg[1] 
       (.C(clk),
        .CE(\beat_index[3]_i_1_n_0 ),
        .CLR(busy_i_2_n_0),
        .D(p_1_in[1]),
        .Q(beat_index[1]));
  FDCE \beat_index_reg[2] 
       (.C(clk),
        .CE(\beat_index[3]_i_1_n_0 ),
        .CLR(busy_i_2_n_0),
        .D(p_1_in[2]),
        .Q(beat_index[2]));
  FDCE \beat_index_reg[3] 
       (.C(clk),
        .CE(\beat_index[3]_i_1_n_0 ),
        .CLR(busy_i_2_n_0),
        .D(p_1_in[3]),
        .Q(beat_index[3]));
  LUT3 #(
    .INIT(8'h74)) 
    busy_i_1
       (.I0(busy_i_3_n_0),
        .I1(busy_reg_0),
        .I2(start),
        .O(busy_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    busy_i_2
       (.I0(rst_n),
        .O(busy_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h00000020)) 
    busy_i_3
       (.I0(tready),
        .I1(beat_index[0]),
        .I2(beat_index[3]),
        .I3(beat_index[1]),
        .I4(beat_index[2]),
        .O(busy_i_3_n_0));
  FDCE busy_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(busy_i_2_n_0),
        .D(busy_i_1_n_0),
        .Q(busy_reg_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 sample_counter0_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({sample_counter0_carry_n_0,sample_counter0_carry_n_1,sample_counter0_carry_n_2,sample_counter0_carry_n_3,sample_counter0_carry_n_4,sample_counter0_carry_n_5,sample_counter0_carry_n_6,sample_counter0_carry_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,sample_counter_reg[1],1'b0}),
        .O({p_0_in[7:1],NLW_sample_counter0_carry_O_UNCONNECTED[0]}),
        .S({sample_counter_reg[7:2],q1,1'b0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 sample_counter0_carry__0
       (.CI(sample_counter0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_sample_counter0_carry__0_CO_UNCONNECTED[7],sample_counter0_carry__0_n_1,sample_counter0_carry__0_n_2,sample_counter0_carry__0_n_3,sample_counter0_carry__0_n_4,sample_counter0_carry__0_n_5,sample_counter0_carry__0_n_6,sample_counter0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(p_0_in[15:8]),
        .S(sample_counter_reg[15:8]));
  LUT1 #(
    .INIT(2'h1)) 
    sample_counter0_carry_i_1
       (.I0(sample_counter_reg[1]),
        .O(q1));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \sample_counter[15]_i_1 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(tready),
        .O(sample_counter));
  FDCE \sample_counter_reg[10] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[10]),
        .Q(sample_counter_reg[10]));
  FDCE \sample_counter_reg[11] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[11]),
        .Q(sample_counter_reg[11]));
  FDCE \sample_counter_reg[12] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[12]),
        .Q(sample_counter_reg[12]));
  FDCE \sample_counter_reg[13] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[13]),
        .Q(sample_counter_reg[13]));
  FDCE \sample_counter_reg[14] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[14]),
        .Q(sample_counter_reg[14]));
  FDCE \sample_counter_reg[15] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[15]),
        .Q(sample_counter_reg[15]));
  FDCE \sample_counter_reg[1] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[1]),
        .Q(sample_counter_reg[1]));
  FDCE \sample_counter_reg[2] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[2]),
        .Q(sample_counter_reg[2]));
  FDCE \sample_counter_reg[3] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[3]),
        .Q(sample_counter_reg[3]));
  FDCE \sample_counter_reg[4] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[4]),
        .Q(sample_counter_reg[4]));
  FDCE \sample_counter_reg[5] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[5]),
        .Q(sample_counter_reg[5]));
  FDCE \sample_counter_reg[6] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[6]),
        .Q(sample_counter_reg[6]));
  FDCE \sample_counter_reg[7] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[7]),
        .Q(sample_counter_reg[7]));
  FDCE \sample_counter_reg[8] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[8]),
        .Q(sample_counter_reg[8]));
  FDCE \sample_counter_reg[9] 
       (.C(clk),
        .CE(sample_counter),
        .CLR(busy_i_2_n_0),
        .D(p_0_in[9]),
        .Q(sample_counter_reg[9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 seq_id0_carry
       (.CI(seq_id_reg[0]),
        .CI_TOP(1'b0),
        .CO({seq_id0_carry_n_0,seq_id0_carry_n_1,seq_id0_carry_n_2,seq_id0_carry_n_3,seq_id0_carry_n_4,seq_id0_carry_n_5,seq_id0_carry_n_6,seq_id0_carry_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(p_0_in__0[8:1]),
        .S(seq_id_reg[8:1]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 seq_id0_carry__0
       (.CI(seq_id0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_seq_id0_carry__0_CO_UNCONNECTED[7:6],seq_id0_carry__0_n_2,seq_id0_carry__0_n_3,seq_id0_carry__0_n_4,seq_id0_carry__0_n_5,seq_id0_carry__0_n_6,seq_id0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_seq_id0_carry__0_O_UNCONNECTED[7],p_0_in__0[15:9]}),
        .S({1'b0,seq_id_reg[15:9]}));
  LUT1 #(
    .INIT(2'h1)) 
    \seq_id[0]_i_1 
       (.I0(seq_id_reg[0]),
        .O(p_0_in__0[0]));
  LUT6 #(
    .INIT(64'h0000020000000000)) 
    \seq_id[15]_i_1 
       (.I0(busy_reg_0),
        .I1(beat_index[2]),
        .I2(beat_index[1]),
        .I3(beat_index[3]),
        .I4(beat_index[0]),
        .I5(tready),
        .O(seq_id));
  FDCE \seq_id_reg[0] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[0]),
        .Q(seq_id_reg[0]));
  FDCE \seq_id_reg[10] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[10]),
        .Q(seq_id_reg[10]));
  FDCE \seq_id_reg[11] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[11]),
        .Q(seq_id_reg[11]));
  FDCE \seq_id_reg[12] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[12]),
        .Q(seq_id_reg[12]));
  FDCE \seq_id_reg[13] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[13]),
        .Q(seq_id_reg[13]));
  FDCE \seq_id_reg[14] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[14]),
        .Q(seq_id_reg[14]));
  FDCE \seq_id_reg[15] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[15]),
        .Q(seq_id_reg[15]));
  FDCE \seq_id_reg[1] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[1]),
        .Q(seq_id_reg[1]));
  FDCE \seq_id_reg[2] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[2]),
        .Q(seq_id_reg[2]));
  FDCE \seq_id_reg[3] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[3]),
        .Q(seq_id_reg[3]));
  FDCE \seq_id_reg[4] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[4]),
        .Q(seq_id_reg[4]));
  FDCE \seq_id_reg[5] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[5]),
        .Q(seq_id_reg[5]));
  FDCE \seq_id_reg[6] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[6]),
        .Q(seq_id_reg[6]));
  FDCE \seq_id_reg[7] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[7]),
        .Q(seq_id_reg[7]));
  FDCE \seq_id_reg[8] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[8]),
        .Q(seq_id_reg[8]));
  FDCE \seq_id_reg[9] 
       (.C(clk),
        .CE(seq_id),
        .CLR(busy_i_2_n_0),
        .D(p_0_in__0[9]),
        .Q(seq_id_reg[9]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[0]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[8]),
        .O(tdata[17]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[10]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[2]),
        .O(tdata[26]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[11]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[3]),
        .O(tdata[27]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[12]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[4]),
        .O(tdata[28]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[13]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[5]),
        .O(tdata[29]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[14]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[6]),
        .O(tdata[30]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[15]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[7]),
        .O(tdata[31]));
  LUT6 #(
    .INIT(64'h2222222222222220)) 
    \tdata[16]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[8]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .I5(beat_index[1]),
        .O(tdata[1]));
  LUT6 #(
    .INIT(64'h2222222222222220)) 
    \tdata[17]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[9]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .I5(beat_index[1]),
        .O(tdata[2]));
  LUT6 #(
    .INIT(64'h2222222222222220)) 
    \tdata[18]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[10]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .I5(beat_index[1]),
        .O(tdata[3]));
  LUT6 #(
    .INIT(64'h2222222222222220)) 
    \tdata[19]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[11]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .I5(beat_index[1]),
        .O(tdata[4]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[1]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[9]),
        .O(tdata[18]));
  LUT6 #(
    .INIT(64'h2222222222222220)) 
    \tdata[20]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[12]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .I5(beat_index[1]),
        .O(tdata[5]));
  LUT6 #(
    .INIT(64'h2222222222222220)) 
    \tdata[21]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[13]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .I5(beat_index[1]),
        .O(tdata[6]));
  LUT6 #(
    .INIT(64'h2222222222222220)) 
    \tdata[22]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[14]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .I5(beat_index[1]),
        .O(tdata[7]));
  LUT6 #(
    .INIT(64'h2222222222222220)) 
    \tdata[23]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[15]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .I5(beat_index[1]),
        .O(tdata[8]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \tdata[24]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[1]),
        .I2(beat_index[0]),
        .I3(beat_index[2]),
        .I4(beat_index[3]),
        .O(tdata[9]));
  LUT6 #(
    .INIT(64'h2222222222222220)) 
    \tdata[25]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[1]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .I5(beat_index[1]),
        .O(tdata[10]));
  LUT6 #(
    .INIT(64'h222222222222222A)) 
    \tdata[26]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[2]),
        .I2(beat_index[1]),
        .I3(beat_index[0]),
        .I4(beat_index[2]),
        .I5(beat_index[3]),
        .O(tdata[11]));
  LUT6 #(
    .INIT(64'h2222222222222220)) 
    \tdata[27]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[3]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .I5(beat_index[1]),
        .O(tdata[12]));
  LUT6 #(
    .INIT(64'h2222222222222220)) 
    \tdata[28]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[4]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .I5(beat_index[1]),
        .O(tdata[13]));
  LUT6 #(
    .INIT(64'h2222222222222220)) 
    \tdata[29]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[5]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .I5(beat_index[1]),
        .O(tdata[14]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[2]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[10]),
        .O(tdata[19]));
  LUT6 #(
    .INIT(64'h222222222222222A)) 
    \tdata[30]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[6]),
        .I2(beat_index[1]),
        .I3(beat_index[0]),
        .I4(beat_index[2]),
        .I5(beat_index[3]),
        .O(tdata[15]));
  LUT6 #(
    .INIT(64'h2222222222222220)) 
    \tdata[31]_INST_0 
       (.I0(busy_reg_0),
        .I1(sample_counter_reg[7]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .I5(beat_index[1]),
        .O(tdata[16]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[36]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[12]),
        .O(tdata[21]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[3]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[11]),
        .O(tdata[20]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[48]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[8]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[8]),
        .O(tdata[32]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[49]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[9]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[9]),
        .O(tdata[33]));
  LUT6 #(
    .INIT(64'hAAAAAAAA00000002)) 
    \tdata[4]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[1]),
        .I2(beat_index[0]),
        .I3(beat_index[2]),
        .I4(beat_index[3]),
        .I5(sample_counter_reg[12]),
        .O(tdata[0]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[50]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[10]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[10]),
        .O(tdata[34]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[51]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[11]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[11]),
        .O(tdata[35]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[52]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[12]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[12]),
        .O(tdata[36]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[53]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[13]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[13]),
        .O(tdata[37]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[54]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[14]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[14]),
        .O(tdata[38]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[55]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[15]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[15]),
        .O(tdata[39]));
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \tdata[56]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(seq_id_reg[0]),
        .O(tdata[40]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[57]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[1]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[1]),
        .O(tdata[41]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[58]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[2]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[2]),
        .O(tdata[42]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[59]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[3]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[3]),
        .O(tdata[43]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[5]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[13]),
        .O(tdata[22]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[60]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[4]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[4]),
        .O(tdata[44]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[61]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[5]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[5]),
        .O(tdata[45]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[62]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[6]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[6]),
        .O(tdata[46]));
  LUT4 #(
    .INIT(16'h08A8)) 
    \tdata[63]_INST_0 
       (.I0(busy_reg_0),
        .I1(seq_id_reg[7]),
        .I2(\tdata[63]_INST_0_i_1_n_0 ),
        .I3(sample_counter_reg[7]),
        .O(tdata[47]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \tdata[63]_INST_0_i_1 
       (.I0(beat_index[3]),
        .I1(beat_index[2]),
        .I2(beat_index[0]),
        .I3(beat_index[1]),
        .O(\tdata[63]_INST_0_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[6]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[14]),
        .O(tdata[23]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[7]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[15]),
        .O(tdata[24]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \tdata[9]_INST_0 
       (.I0(busy_reg_0),
        .I1(beat_index[3]),
        .I2(beat_index[2]),
        .I3(beat_index[0]),
        .I4(beat_index[1]),
        .I5(sample_counter_reg[1]),
        .O(tdata[25]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00000020)) 
    tlast_INST_0
       (.I0(busy_reg_0),
        .I1(beat_index[1]),
        .I2(beat_index[3]),
        .I3(beat_index[2]),
        .I4(beat_index[0]),
        .O(tlast));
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
