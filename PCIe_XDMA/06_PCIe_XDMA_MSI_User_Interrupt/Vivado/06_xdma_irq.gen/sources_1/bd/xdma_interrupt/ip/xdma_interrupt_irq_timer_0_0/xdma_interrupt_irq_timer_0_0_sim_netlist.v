// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Fri Jan  1 14:20:17 2027
// Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {d:/FPGA/Vivaldo
//               Project/INTERFACE/PCIe_XDMA/06_PCIe_XDMA_MSI_User_Interrupt/Vivado/06_xdma_irq.gen/sources_1/bd/xdma_interrupt/ip/xdma_interrupt_irq_timer_0_0/xdma_interrupt_irq_timer_0_0_sim_netlist.v}
// Design      : xdma_interrupt_irq_timer_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcku5p-ffvb676-2-i
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "xdma_interrupt_irq_timer_0_0,irq_timer,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "irq_timer,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module xdma_interrupt_irq_timer_0_0
   (clk,
    resetn,
    control,
    status,
    usr_irq_ack,
    usr_irq_req);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET resetn, FREQ_HZ 250000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN xdma_interrupt_xdma_0_0_axi_aclk, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 resetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input resetn;
  input [31:0]control;
  output [31:0]status;
  input [0:0]usr_irq_ack;
  output [0:0]usr_irq_req;

  wire \<const0> ;
  wire clk;
  wire [31:0]control;
  wire resetn;
  wire [2:0]\^status ;
  wire [0:0]usr_irq_ack;

  assign status[31] = \<const0> ;
  assign status[30] = \<const0> ;
  assign status[29] = \<const0> ;
  assign status[28] = \<const0> ;
  assign status[27] = \<const0> ;
  assign status[26] = \<const0> ;
  assign status[25] = \<const0> ;
  assign status[24] = \<const0> ;
  assign status[23] = \<const0> ;
  assign status[22] = \<const0> ;
  assign status[21] = \<const0> ;
  assign status[20] = \<const0> ;
  assign status[19] = \<const0> ;
  assign status[18] = \<const0> ;
  assign status[17] = \<const0> ;
  assign status[16] = \<const0> ;
  assign status[15] = \<const0> ;
  assign status[14] = \<const0> ;
  assign status[13] = \<const0> ;
  assign status[12] = \<const0> ;
  assign status[11] = \<const0> ;
  assign status[10] = \<const0> ;
  assign status[9] = \<const0> ;
  assign status[8] = \<const0> ;
  assign status[7] = \<const0> ;
  assign status[6] = \<const0> ;
  assign status[5] = \<const0> ;
  assign status[4] = \<const0> ;
  assign status[3] = \<const0> ;
  assign status[2:0] = \^status [2:0];
  assign usr_irq_req[0] = \^status [1];
  GND GND
       (.G(\<const0> ));
  xdma_interrupt_irq_timer_0_0_irq_timer inst
       (.clk(clk),
        .control(control[1:0]),
        .pending_reg_0(\^status [1]),
        .resetn(resetn),
        .status({\^status [2],\^status [0]}),
        .usr_irq_ack(usr_irq_ack));
endmodule

(* ORIG_REF_NAME = "irq_timer" *) 
module xdma_interrupt_irq_timer_0_0_irq_timer
   (pending_reg_0,
    status,
    control,
    clk,
    resetn,
    usr_irq_ack);
  output pending_reg_0;
  output [1:0]status;
  input [1:0]control;
  input clk;
  input resetn;
  input [0:0]usr_irq_ack;

  wire ack_seen_i_1_n_0;
  wire clk;
  wire [1:0]control;
  wire pending_i_1_n_0;
  wire pending_i_2_n_0;
  wire pending_i_3_n_0;
  wire pending_reg_0;
  wire [31:0]remaining0;
  wire remaining0_carry__0_i_1_n_0;
  wire remaining0_carry__0_i_2_n_0;
  wire remaining0_carry__0_i_3_n_0;
  wire remaining0_carry__0_i_4_n_0;
  wire remaining0_carry__0_i_5_n_0;
  wire remaining0_carry__0_i_6_n_0;
  wire remaining0_carry__0_i_7_n_0;
  wire remaining0_carry__0_i_8_n_0;
  wire remaining0_carry__0_n_0;
  wire remaining0_carry__0_n_1;
  wire remaining0_carry__0_n_2;
  wire remaining0_carry__0_n_3;
  wire remaining0_carry__0_n_4;
  wire remaining0_carry__0_n_5;
  wire remaining0_carry__0_n_6;
  wire remaining0_carry__0_n_7;
  wire remaining0_carry__1_i_1_n_0;
  wire remaining0_carry__1_i_2_n_0;
  wire remaining0_carry__1_i_3_n_0;
  wire remaining0_carry__1_i_4_n_0;
  wire remaining0_carry__1_i_5_n_0;
  wire remaining0_carry__1_i_6_n_0;
  wire remaining0_carry__1_i_7_n_0;
  wire remaining0_carry__1_i_8_n_0;
  wire remaining0_carry__1_n_0;
  wire remaining0_carry__1_n_1;
  wire remaining0_carry__1_n_2;
  wire remaining0_carry__1_n_3;
  wire remaining0_carry__1_n_4;
  wire remaining0_carry__1_n_5;
  wire remaining0_carry__1_n_6;
  wire remaining0_carry__1_n_7;
  wire remaining0_carry__2_i_1_n_0;
  wire remaining0_carry__2_i_2_n_0;
  wire remaining0_carry__2_i_3_n_0;
  wire remaining0_carry__2_i_4_n_0;
  wire remaining0_carry__2_i_5_n_0;
  wire remaining0_carry__2_i_6_n_0;
  wire remaining0_carry__2_i_7_n_0;
  wire remaining0_carry__2_n_2;
  wire remaining0_carry__2_n_3;
  wire remaining0_carry__2_n_4;
  wire remaining0_carry__2_n_5;
  wire remaining0_carry__2_n_6;
  wire remaining0_carry__2_n_7;
  wire remaining0_carry_i_1_n_0;
  wire remaining0_carry_i_2_n_0;
  wire remaining0_carry_i_3_n_0;
  wire remaining0_carry_i_4_n_0;
  wire remaining0_carry_i_5_n_0;
  wire remaining0_carry_i_6_n_0;
  wire remaining0_carry_i_7_n_0;
  wire remaining0_carry_i_8_n_0;
  wire remaining0_carry_n_0;
  wire remaining0_carry_n_1;
  wire remaining0_carry_n_2;
  wire remaining0_carry_n_3;
  wire remaining0_carry_n_4;
  wire remaining0_carry_n_5;
  wire remaining0_carry_n_6;
  wire remaining0_carry_n_7;
  wire \remaining[14]_i_1_n_0 ;
  wire \remaining[16]_i_1_n_0 ;
  wire \remaining[17]_i_1_n_0 ;
  wire \remaining[18]_i_1_n_0 ;
  wire \remaining[19]_i_1_n_0 ;
  wire \remaining[19]_i_2_n_0 ;
  wire \remaining[31]_i_1_n_0 ;
  wire \remaining[31]_i_2_n_0 ;
  wire \remaining[31]_i_3_n_0 ;
  wire \remaining[6]_i_1_n_0 ;
  wire \remaining[9]_i_1_n_0 ;
  wire \remaining_reg_n_0_[0] ;
  wire \remaining_reg_n_0_[10] ;
  wire \remaining_reg_n_0_[11] ;
  wire \remaining_reg_n_0_[12] ;
  wire \remaining_reg_n_0_[13] ;
  wire \remaining_reg_n_0_[14] ;
  wire \remaining_reg_n_0_[15] ;
  wire \remaining_reg_n_0_[16] ;
  wire \remaining_reg_n_0_[17] ;
  wire \remaining_reg_n_0_[18] ;
  wire \remaining_reg_n_0_[19] ;
  wire \remaining_reg_n_0_[1] ;
  wire \remaining_reg_n_0_[20] ;
  wire \remaining_reg_n_0_[21] ;
  wire \remaining_reg_n_0_[22] ;
  wire \remaining_reg_n_0_[23] ;
  wire \remaining_reg_n_0_[24] ;
  wire \remaining_reg_n_0_[25] ;
  wire \remaining_reg_n_0_[26] ;
  wire \remaining_reg_n_0_[27] ;
  wire \remaining_reg_n_0_[28] ;
  wire \remaining_reg_n_0_[29] ;
  wire \remaining_reg_n_0_[2] ;
  wire \remaining_reg_n_0_[30] ;
  wire \remaining_reg_n_0_[31] ;
  wire \remaining_reg_n_0_[3] ;
  wire \remaining_reg_n_0_[4] ;
  wire \remaining_reg_n_0_[5] ;
  wire \remaining_reg_n_0_[6] ;
  wire \remaining_reg_n_0_[7] ;
  wire \remaining_reg_n_0_[8] ;
  wire \remaining_reg_n_0_[9] ;
  wire resetn;
  wire start_d;
  wire [1:0]status;
  wire \status[0]_INST_0_i_1_n_0 ;
  wire \status[0]_INST_0_i_2_n_0 ;
  wire \status[0]_INST_0_i_3_n_0 ;
  wire \status[0]_INST_0_i_4_n_0 ;
  wire \status[0]_INST_0_i_5_n_0 ;
  wire \status[0]_INST_0_i_6_n_0 ;
  wire \status[0]_INST_0_i_7_n_0 ;
  wire \status[0]_INST_0_i_8_n_0 ;
  wire [0:0]usr_irq_ack;
  wire [7:6]NLW_remaining0_carry__2_CO_UNCONNECTED;
  wire [7:7]NLW_remaining0_carry__2_O_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00A88888)) 
    ack_seen_i_1
       (.I0(resetn),
        .I1(status[1]),
        .I2(usr_irq_ack),
        .I3(control[1]),
        .I4(pending_reg_0),
        .O(ack_seen_i_1_n_0));
  FDRE ack_seen_reg
       (.C(clk),
        .CE(1'b1),
        .D(ack_seen_i_1_n_0),
        .Q(status[1]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    pending_i_1
       (.I0(resetn),
        .O(pending_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFF01000000FFFE)) 
    pending_i_2
       (.I0(\status[0]_INST_0_i_3_n_0 ),
        .I1(\status[0]_INST_0_i_2_n_0 ),
        .I2(\status[0]_INST_0_i_1_n_0 ),
        .I3(\remaining_reg_n_0_[0] ),
        .I4(pending_reg_0),
        .I5(pending_i_3_n_0),
        .O(pending_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h777F)) 
    pending_i_3
       (.I0(pending_reg_0),
        .I1(control[1]),
        .I2(usr_irq_ack),
        .I3(status[1]),
        .O(pending_i_3_n_0));
  FDRE pending_reg
       (.C(clk),
        .CE(1'b1),
        .D(pending_i_2_n_0),
        .Q(pending_reg_0),
        .R(pending_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 remaining0_carry
       (.CI(\remaining_reg_n_0_[0] ),
        .CI_TOP(1'b0),
        .CO({remaining0_carry_n_0,remaining0_carry_n_1,remaining0_carry_n_2,remaining0_carry_n_3,remaining0_carry_n_4,remaining0_carry_n_5,remaining0_carry_n_6,remaining0_carry_n_7}),
        .DI({\remaining_reg_n_0_[8] ,\remaining_reg_n_0_[7] ,\remaining_reg_n_0_[6] ,\remaining_reg_n_0_[5] ,\remaining_reg_n_0_[4] ,\remaining_reg_n_0_[3] ,\remaining_reg_n_0_[2] ,\remaining_reg_n_0_[1] }),
        .O(remaining0[8:1]),
        .S({remaining0_carry_i_1_n_0,remaining0_carry_i_2_n_0,remaining0_carry_i_3_n_0,remaining0_carry_i_4_n_0,remaining0_carry_i_5_n_0,remaining0_carry_i_6_n_0,remaining0_carry_i_7_n_0,remaining0_carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 remaining0_carry__0
       (.CI(remaining0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({remaining0_carry__0_n_0,remaining0_carry__0_n_1,remaining0_carry__0_n_2,remaining0_carry__0_n_3,remaining0_carry__0_n_4,remaining0_carry__0_n_5,remaining0_carry__0_n_6,remaining0_carry__0_n_7}),
        .DI({\remaining_reg_n_0_[16] ,\remaining_reg_n_0_[15] ,\remaining_reg_n_0_[14] ,\remaining_reg_n_0_[13] ,\remaining_reg_n_0_[12] ,\remaining_reg_n_0_[11] ,\remaining_reg_n_0_[10] ,\remaining_reg_n_0_[9] }),
        .O(remaining0[16:9]),
        .S({remaining0_carry__0_i_1_n_0,remaining0_carry__0_i_2_n_0,remaining0_carry__0_i_3_n_0,remaining0_carry__0_i_4_n_0,remaining0_carry__0_i_5_n_0,remaining0_carry__0_i_6_n_0,remaining0_carry__0_i_7_n_0,remaining0_carry__0_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__0_i_1
       (.I0(\remaining_reg_n_0_[16] ),
        .O(remaining0_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__0_i_2
       (.I0(\remaining_reg_n_0_[15] ),
        .O(remaining0_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__0_i_3
       (.I0(\remaining_reg_n_0_[14] ),
        .O(remaining0_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__0_i_4
       (.I0(\remaining_reg_n_0_[13] ),
        .O(remaining0_carry__0_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__0_i_5
       (.I0(\remaining_reg_n_0_[12] ),
        .O(remaining0_carry__0_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__0_i_6
       (.I0(\remaining_reg_n_0_[11] ),
        .O(remaining0_carry__0_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__0_i_7
       (.I0(\remaining_reg_n_0_[10] ),
        .O(remaining0_carry__0_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__0_i_8
       (.I0(\remaining_reg_n_0_[9] ),
        .O(remaining0_carry__0_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 remaining0_carry__1
       (.CI(remaining0_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({remaining0_carry__1_n_0,remaining0_carry__1_n_1,remaining0_carry__1_n_2,remaining0_carry__1_n_3,remaining0_carry__1_n_4,remaining0_carry__1_n_5,remaining0_carry__1_n_6,remaining0_carry__1_n_7}),
        .DI({\remaining_reg_n_0_[24] ,\remaining_reg_n_0_[23] ,\remaining_reg_n_0_[22] ,\remaining_reg_n_0_[21] ,\remaining_reg_n_0_[20] ,\remaining_reg_n_0_[19] ,\remaining_reg_n_0_[18] ,\remaining_reg_n_0_[17] }),
        .O(remaining0[24:17]),
        .S({remaining0_carry__1_i_1_n_0,remaining0_carry__1_i_2_n_0,remaining0_carry__1_i_3_n_0,remaining0_carry__1_i_4_n_0,remaining0_carry__1_i_5_n_0,remaining0_carry__1_i_6_n_0,remaining0_carry__1_i_7_n_0,remaining0_carry__1_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__1_i_1
       (.I0(\remaining_reg_n_0_[24] ),
        .O(remaining0_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__1_i_2
       (.I0(\remaining_reg_n_0_[23] ),
        .O(remaining0_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__1_i_3
       (.I0(\remaining_reg_n_0_[22] ),
        .O(remaining0_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__1_i_4
       (.I0(\remaining_reg_n_0_[21] ),
        .O(remaining0_carry__1_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__1_i_5
       (.I0(\remaining_reg_n_0_[20] ),
        .O(remaining0_carry__1_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__1_i_6
       (.I0(\remaining_reg_n_0_[19] ),
        .O(remaining0_carry__1_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__1_i_7
       (.I0(\remaining_reg_n_0_[18] ),
        .O(remaining0_carry__1_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__1_i_8
       (.I0(\remaining_reg_n_0_[17] ),
        .O(remaining0_carry__1_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 remaining0_carry__2
       (.CI(remaining0_carry__1_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_remaining0_carry__2_CO_UNCONNECTED[7:6],remaining0_carry__2_n_2,remaining0_carry__2_n_3,remaining0_carry__2_n_4,remaining0_carry__2_n_5,remaining0_carry__2_n_6,remaining0_carry__2_n_7}),
        .DI({1'b0,1'b0,\remaining_reg_n_0_[30] ,\remaining_reg_n_0_[29] ,\remaining_reg_n_0_[28] ,\remaining_reg_n_0_[27] ,\remaining_reg_n_0_[26] ,\remaining_reg_n_0_[25] }),
        .O({NLW_remaining0_carry__2_O_UNCONNECTED[7],remaining0[31:25]}),
        .S({1'b0,remaining0_carry__2_i_1_n_0,remaining0_carry__2_i_2_n_0,remaining0_carry__2_i_3_n_0,remaining0_carry__2_i_4_n_0,remaining0_carry__2_i_5_n_0,remaining0_carry__2_i_6_n_0,remaining0_carry__2_i_7_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__2_i_1
       (.I0(\remaining_reg_n_0_[31] ),
        .O(remaining0_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__2_i_2
       (.I0(\remaining_reg_n_0_[30] ),
        .O(remaining0_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__2_i_3
       (.I0(\remaining_reg_n_0_[29] ),
        .O(remaining0_carry__2_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__2_i_4
       (.I0(\remaining_reg_n_0_[28] ),
        .O(remaining0_carry__2_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__2_i_5
       (.I0(\remaining_reg_n_0_[27] ),
        .O(remaining0_carry__2_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__2_i_6
       (.I0(\remaining_reg_n_0_[26] ),
        .O(remaining0_carry__2_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry__2_i_7
       (.I0(\remaining_reg_n_0_[25] ),
        .O(remaining0_carry__2_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry_i_1
       (.I0(\remaining_reg_n_0_[8] ),
        .O(remaining0_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry_i_2
       (.I0(\remaining_reg_n_0_[7] ),
        .O(remaining0_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry_i_3
       (.I0(\remaining_reg_n_0_[6] ),
        .O(remaining0_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry_i_4
       (.I0(\remaining_reg_n_0_[5] ),
        .O(remaining0_carry_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry_i_5
       (.I0(\remaining_reg_n_0_[4] ),
        .O(remaining0_carry_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry_i_6
       (.I0(\remaining_reg_n_0_[3] ),
        .O(remaining0_carry_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry_i_7
       (.I0(\remaining_reg_n_0_[2] ),
        .O(remaining0_carry_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    remaining0_carry_i_8
       (.I0(\remaining_reg_n_0_[1] ),
        .O(remaining0_carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \remaining[0]_i_1 
       (.I0(\remaining_reg_n_0_[0] ),
        .O(remaining0[0]));
  LUT6 #(
    .INIT(64'hAAAAAAABAAAAAAAA)) 
    \remaining[14]_i_1 
       (.I0(remaining0[14]),
        .I1(\status[0]_INST_0_i_1_n_0 ),
        .I2(\status[0]_INST_0_i_2_n_0 ),
        .I3(\status[0]_INST_0_i_3_n_0 ),
        .I4(\remaining_reg_n_0_[0] ),
        .I5(\remaining[31]_i_3_n_0 ),
        .O(\remaining[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAABAAAAAAAA)) 
    \remaining[16]_i_1 
       (.I0(remaining0[16]),
        .I1(\status[0]_INST_0_i_1_n_0 ),
        .I2(\status[0]_INST_0_i_2_n_0 ),
        .I3(\status[0]_INST_0_i_3_n_0 ),
        .I4(\remaining_reg_n_0_[0] ),
        .I5(\remaining[31]_i_3_n_0 ),
        .O(\remaining[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAABAAAAAAAA)) 
    \remaining[17]_i_1 
       (.I0(remaining0[17]),
        .I1(\status[0]_INST_0_i_1_n_0 ),
        .I2(\status[0]_INST_0_i_2_n_0 ),
        .I3(\status[0]_INST_0_i_3_n_0 ),
        .I4(\remaining_reg_n_0_[0] ),
        .I5(\remaining[31]_i_3_n_0 ),
        .O(\remaining[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAABAAAAAAAA)) 
    \remaining[18]_i_1 
       (.I0(remaining0[18]),
        .I1(\status[0]_INST_0_i_1_n_0 ),
        .I2(\status[0]_INST_0_i_2_n_0 ),
        .I3(\status[0]_INST_0_i_3_n_0 ),
        .I4(\remaining_reg_n_0_[0] ),
        .I5(\remaining[31]_i_3_n_0 ),
        .O(\remaining[18]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h5555555755555554)) 
    \remaining[19]_i_1 
       (.I0(pending_reg_0),
        .I1(\status[0]_INST_0_i_1_n_0 ),
        .I2(\status[0]_INST_0_i_2_n_0 ),
        .I3(\status[0]_INST_0_i_3_n_0 ),
        .I4(\remaining_reg_n_0_[0] ),
        .I5(\remaining[31]_i_3_n_0 ),
        .O(\remaining[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAABAAAAAAAA)) 
    \remaining[19]_i_2 
       (.I0(remaining0[19]),
        .I1(\status[0]_INST_0_i_1_n_0 ),
        .I2(\status[0]_INST_0_i_2_n_0 ),
        .I3(\status[0]_INST_0_i_3_n_0 ),
        .I4(\remaining_reg_n_0_[0] ),
        .I5(\remaining[31]_i_3_n_0 ),
        .O(\remaining[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00010000FFFFFFFF)) 
    \remaining[31]_i_1 
       (.I0(\status[0]_INST_0_i_1_n_0 ),
        .I1(\status[0]_INST_0_i_2_n_0 ),
        .I2(\status[0]_INST_0_i_3_n_0 ),
        .I3(\remaining_reg_n_0_[0] ),
        .I4(\remaining[31]_i_3_n_0 ),
        .I5(resetn),
        .O(\remaining[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0000FFFE)) 
    \remaining[31]_i_2 
       (.I0(\remaining_reg_n_0_[0] ),
        .I1(\status[0]_INST_0_i_3_n_0 ),
        .I2(\status[0]_INST_0_i_2_n_0 ),
        .I3(\status[0]_INST_0_i_1_n_0 ),
        .I4(pending_reg_0),
        .O(\remaining[31]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0004)) 
    \remaining[31]_i_3 
       (.I0(start_d),
        .I1(control[0]),
        .I2(pending_reg_0),
        .I3(control[1]),
        .O(\remaining[31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAABAAAAAAAA)) 
    \remaining[6]_i_1 
       (.I0(remaining0[6]),
        .I1(\status[0]_INST_0_i_1_n_0 ),
        .I2(\status[0]_INST_0_i_2_n_0 ),
        .I3(\status[0]_INST_0_i_3_n_0 ),
        .I4(\remaining_reg_n_0_[0] ),
        .I5(\remaining[31]_i_3_n_0 ),
        .O(\remaining[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAABAAAAAAAA)) 
    \remaining[9]_i_1 
       (.I0(remaining0[9]),
        .I1(\status[0]_INST_0_i_1_n_0 ),
        .I2(\status[0]_INST_0_i_2_n_0 ),
        .I3(\status[0]_INST_0_i_3_n_0 ),
        .I4(\remaining_reg_n_0_[0] ),
        .I5(\remaining[31]_i_3_n_0 ),
        .O(\remaining[9]_i_1_n_0 ));
  FDRE \remaining_reg[0] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[0]),
        .Q(\remaining_reg_n_0_[0] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[10] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[10]),
        .Q(\remaining_reg_n_0_[10] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[11] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[11]),
        .Q(\remaining_reg_n_0_[11] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[12] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[12]),
        .Q(\remaining_reg_n_0_[12] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[13] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[13]),
        .Q(\remaining_reg_n_0_[13] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[14] 
       (.C(clk),
        .CE(\remaining[19]_i_1_n_0 ),
        .D(\remaining[14]_i_1_n_0 ),
        .Q(\remaining_reg_n_0_[14] ),
        .R(pending_i_1_n_0));
  FDRE \remaining_reg[15] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[15]),
        .Q(\remaining_reg_n_0_[15] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[16] 
       (.C(clk),
        .CE(\remaining[19]_i_1_n_0 ),
        .D(\remaining[16]_i_1_n_0 ),
        .Q(\remaining_reg_n_0_[16] ),
        .R(pending_i_1_n_0));
  FDRE \remaining_reg[17] 
       (.C(clk),
        .CE(\remaining[19]_i_1_n_0 ),
        .D(\remaining[17]_i_1_n_0 ),
        .Q(\remaining_reg_n_0_[17] ),
        .R(pending_i_1_n_0));
  FDRE \remaining_reg[18] 
       (.C(clk),
        .CE(\remaining[19]_i_1_n_0 ),
        .D(\remaining[18]_i_1_n_0 ),
        .Q(\remaining_reg_n_0_[18] ),
        .R(pending_i_1_n_0));
  FDRE \remaining_reg[19] 
       (.C(clk),
        .CE(\remaining[19]_i_1_n_0 ),
        .D(\remaining[19]_i_2_n_0 ),
        .Q(\remaining_reg_n_0_[19] ),
        .R(pending_i_1_n_0));
  FDRE \remaining_reg[1] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[1]),
        .Q(\remaining_reg_n_0_[1] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[20] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[20]),
        .Q(\remaining_reg_n_0_[20] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[21] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[21]),
        .Q(\remaining_reg_n_0_[21] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[22] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[22]),
        .Q(\remaining_reg_n_0_[22] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[23] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[23]),
        .Q(\remaining_reg_n_0_[23] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[24] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[24]),
        .Q(\remaining_reg_n_0_[24] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[25] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[25]),
        .Q(\remaining_reg_n_0_[25] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[26] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[26]),
        .Q(\remaining_reg_n_0_[26] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[27] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[27]),
        .Q(\remaining_reg_n_0_[27] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[28] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[28]),
        .Q(\remaining_reg_n_0_[28] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[29] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[29]),
        .Q(\remaining_reg_n_0_[29] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[2] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[2]),
        .Q(\remaining_reg_n_0_[2] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[30] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[30]),
        .Q(\remaining_reg_n_0_[30] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[31] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[31]),
        .Q(\remaining_reg_n_0_[31] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[3] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[3]),
        .Q(\remaining_reg_n_0_[3] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[4] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[4]),
        .Q(\remaining_reg_n_0_[4] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[5] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[5]),
        .Q(\remaining_reg_n_0_[5] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[6] 
       (.C(clk),
        .CE(\remaining[19]_i_1_n_0 ),
        .D(\remaining[6]_i_1_n_0 ),
        .Q(\remaining_reg_n_0_[6] ),
        .R(pending_i_1_n_0));
  FDRE \remaining_reg[7] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[7]),
        .Q(\remaining_reg_n_0_[7] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[8] 
       (.C(clk),
        .CE(\remaining[31]_i_2_n_0 ),
        .D(remaining0[8]),
        .Q(\remaining_reg_n_0_[8] ),
        .R(\remaining[31]_i_1_n_0 ));
  FDRE \remaining_reg[9] 
       (.C(clk),
        .CE(\remaining[19]_i_1_n_0 ),
        .D(\remaining[9]_i_1_n_0 ),
        .Q(\remaining_reg_n_0_[9] ),
        .R(pending_i_1_n_0));
  FDRE start_d_reg
       (.C(clk),
        .CE(1'b1),
        .D(control[0]),
        .Q(start_d),
        .R(pending_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \status[0]_INST_0 
       (.I0(\status[0]_INST_0_i_1_n_0 ),
        .I1(\status[0]_INST_0_i_2_n_0 ),
        .I2(\status[0]_INST_0_i_3_n_0 ),
        .I3(\remaining_reg_n_0_[0] ),
        .O(status[0]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \status[0]_INST_0_i_1 
       (.I0(\status[0]_INST_0_i_4_n_0 ),
        .I1(\status[0]_INST_0_i_5_n_0 ),
        .I2(\remaining_reg_n_0_[31] ),
        .I3(\remaining_reg_n_0_[30] ),
        .I4(\remaining_reg_n_0_[1] ),
        .I5(\status[0]_INST_0_i_6_n_0 ),
        .O(\status[0]_INST_0_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \status[0]_INST_0_i_2 
       (.I0(\remaining_reg_n_0_[4] ),
        .I1(\remaining_reg_n_0_[5] ),
        .I2(\remaining_reg_n_0_[2] ),
        .I3(\remaining_reg_n_0_[3] ),
        .I4(\status[0]_INST_0_i_7_n_0 ),
        .O(\status[0]_INST_0_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \status[0]_INST_0_i_3 
       (.I0(\remaining_reg_n_0_[12] ),
        .I1(\remaining_reg_n_0_[13] ),
        .I2(\remaining_reg_n_0_[10] ),
        .I3(\remaining_reg_n_0_[11] ),
        .I4(\status[0]_INST_0_i_8_n_0 ),
        .O(\status[0]_INST_0_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \status[0]_INST_0_i_4 
       (.I0(\remaining_reg_n_0_[23] ),
        .I1(\remaining_reg_n_0_[22] ),
        .I2(\remaining_reg_n_0_[25] ),
        .I3(\remaining_reg_n_0_[24] ),
        .O(\status[0]_INST_0_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \status[0]_INST_0_i_5 
       (.I0(\remaining_reg_n_0_[19] ),
        .I1(\remaining_reg_n_0_[18] ),
        .I2(\remaining_reg_n_0_[21] ),
        .I3(\remaining_reg_n_0_[20] ),
        .O(\status[0]_INST_0_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \status[0]_INST_0_i_6 
       (.I0(\remaining_reg_n_0_[27] ),
        .I1(\remaining_reg_n_0_[26] ),
        .I2(\remaining_reg_n_0_[29] ),
        .I3(\remaining_reg_n_0_[28] ),
        .O(\status[0]_INST_0_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \status[0]_INST_0_i_7 
       (.I0(\remaining_reg_n_0_[7] ),
        .I1(\remaining_reg_n_0_[6] ),
        .I2(\remaining_reg_n_0_[9] ),
        .I3(\remaining_reg_n_0_[8] ),
        .O(\status[0]_INST_0_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \status[0]_INST_0_i_8 
       (.I0(\remaining_reg_n_0_[15] ),
        .I1(\remaining_reg_n_0_[14] ),
        .I2(\remaining_reg_n_0_[17] ),
        .I3(\remaining_reg_n_0_[16] ),
        .O(\status[0]_INST_0_i_8_n_0 ));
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
