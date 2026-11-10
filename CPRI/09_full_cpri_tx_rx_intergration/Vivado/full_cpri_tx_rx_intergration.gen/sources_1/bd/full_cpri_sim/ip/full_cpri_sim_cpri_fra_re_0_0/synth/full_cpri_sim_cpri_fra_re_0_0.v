// (c) Copyright 1995-2026 Xilinx, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of Xilinx, Inc. and is protected under U.S. and
// international copyright and other intellectual property
// laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// Xilinx, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) Xilinx shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or Xilinx had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// Xilinx products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of Xilinx products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:module_ref:cpri_fra_re:1.0
// IP Revision: 1

(* X_CORE_INFO = "cpri_fra_re,Vivado 2022.2" *)
(* CHECK_LICENSE_TYPE = "full_cpri_sim_cpri_fra_re_0_0,cpri_fra_re,{}" *)
(* CORE_GENERATION_INFO = "full_cpri_sim_cpri_fra_re_0_0,cpri_fra_re,{x_ipProduct=Vivado 2022.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=cpri_fra_re,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module full_cpri_sim_cpri_fra_re_0_0 (
  clk,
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
  frame_error_count
);

(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 61440000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_cpri_sim_clk_wiz_0_0_clk_out1, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
input wire clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *)
input wire rst_n;
input wire rx_valid;
input wire [127 : 0] rx_word;
output wire sync_locked;
output wire [3 : 0] rx_w_index;
output wire [7 : 0] rx_x_index;
output wire [7 : 0] rx_z_index;
output wire iq_valid;
output wire [15 : 0] i0;
output wire [15 : 0] q0;
output wire [15 : 0] i1;
output wire [15 : 0] q1;
output wire [15 : 0] i2;
output wire [15 : 0] q2;
output wire [15 : 0] i3;
output wire [15 : 0] q3;
output wire [31 : 0] frame_error_count;

  cpri_fra_re inst (
    .clk(clk),
    .rst_n(rst_n),
    .rx_valid(rx_valid),
    .rx_word(rx_word),
    .sync_locked(sync_locked),
    .rx_w_index(rx_w_index),
    .rx_x_index(rx_x_index),
    .rx_z_index(rx_z_index),
    .iq_valid(iq_valid),
    .i0(i0),
    .q0(q0),
    .i1(i1),
    .q1(q1),
    .i2(i2),
    .q2(q2),
    .i3(i3),
    .q3(q3),
    .frame_error_count(frame_error_count)
  );
endmodule
