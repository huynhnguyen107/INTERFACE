
## ------------------------------------------------------------------------------
##   (c) Copyright 2020-2021 Xilinx, Inc. All rights reserved.
## 
##   This file contains confidential and proprietary information
##   of Xilinx, Inc. and is protected under U.S. and
##   international copyright and other intellectual property
##   laws.
## 
##   DISCLAIMER
##   This disclaimer is not a license and does not grant any
##   rights to the materials distributed herewith. Except as
##   otherwise provided in a valid license issued to you by
##   Xilinx, and to the maximum extent permitted by applicable
##   law: (1) THESE MATERIALS ARE MADE AVAILABLE \"AS IS\" AND
##   WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
##   AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
##   BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
##   INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
##   (2) Xilinx shall not be liable (whether in contract or tort,
##   including negligence, or under any other theory of
##   liability) for any loss or damage of any kind or nature
##   related to, arising under or in connection with these
##   materials, including for any direct, or any indirect,
##   special, incidental, or consequential loss or damage
##   (including loss of data, profits, goodwill, or any type of
##   loss or damage suffered as a result of any action brought
##   by a third party) even if such damage or loss was
##   reasonably foreseeable or Xilinx had been advised of the
##   possibility of the same.
## 
##   CRITICAL APPLICATIONS
##   Xilinx products are not designed or intended to be fail-
##   safe, or for use in any application requiring fail-safe
##   performance, such as life-support or safety devices or
##   systems, Class III medical devices, nuclear facilities,
##   applications related to the deployment of airbags, or any
##   other applications that could lead to death, personal
##   injury, or severe property or environmental damage
##   (individually and collectively, \"Critical
##   Applications\"). Customer assumes the sole risk and
##   liability of any use of Xilinx products in Critical
##   Applications, subject only to applicable laws and
##   regulations governing limitations on product liability.
## 
##   THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
##   PART OF THIS FILE AT ALL TIMES.
##
## 
##
##       Owner:          
##       Revision:       $Id: $
##                       $Author: $
##                       $DateTime: $
##                       $Change: $
##       Description:
##
##////////////////////////////////////////////////////////////////////////////
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# XXV_ETHERNET example design-level XDC file
# ----------------------------------------------------------------------------------------------------------------------
## init_clk should be lesser or equal to reference clock.
### Transceiver Reference Clock Placement
### Transceivers should be adjacent to allow timing constraints to be met easily. 
### Full details of available transceiver locations can be found
### in the appropriate transceiver User Guide, or use the Transceiver Wizard.
#==========================================================
# KR260 Board Clock - 25 MHz
#==========================================================
set_property PACKAGE_PIN C3 [get_ports clk_25mhz]
set_property IOSTANDARD LVCMOS18 [get_ports clk_25mhz]

create_clock -period 40.000 -name clk_25mhz [get_ports clk_25mhz]

#==========================================================
# GTH Reference Clock - 156.25 MHz
#==========================================================
set_property PACKAGE_PIN Y6 [get_ports gt_refclk_p]
set_property PACKAGE_PIN Y5 [get_ports gt_refclk_n]
create_clock -period 6.400 -name gt_refclk [get_ports gt_refclk_p]
#==========================================================
# SFP+ TX Disable
#==========================================================
set_property PACKAGE_PIN Y10 [get_ports sfp_tx_disable_o]
set_property IOSTANDARD LVCMOS33 [get_ports sfp_tx_disable_o]

### Any other Constraints  

set_false_path -from [get_clocks -of_objects [get_pins */inst/i_core_gtwiz_userclk_rx_inst_*/gen_gtwiz_userclk_rx_main.bufg_gt_usrclk*_inst/*]] -to [get_clocks -of_objects [get_pins */inst/i_core_gtwiz_userclk_tx_inst_*/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk*_inst/*]] -quiet
set_false_path -from [get_clocks -of_objects [get_pins */inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk*_inst/*]] -to [get_clocks -of_objects [get_pins */inst/i_core_gtwiz_userclk_rx_inst_0/gen_gtwiz_userclk_rx_main.bufg_gt_usrclk2_inst/*]] -quiet


set_max_delay  10.000 -datapath_only -from [get_pins -of [get_cells -hier -filter { name =~ */pktgen_enable_int_reg*}] -filter { name =~ *C } ]\
-to [get_pins -of [get_cells -hier -filter { name =~ */*_sync_pkt_gen_enable/s_out_d2_cdc_to_reg*}] -filter { name =~ *D } ] -quiet
set_max_delay  10.000 -datapath_only -from [get_pins -of [get_cells -hier -filter { name =~ */i_RX_WD_ALIGN/align_status_reg[*]*}] -filter { name =~ *C } ]\
-to [get_pins -of [get_cells -hier -filter { name =~ */s_out_d2_cdc_to_reg*}] -filter { name =~ *D } ] -quiet
set_max_delay -from [get_pins -of [get_cells -hier -filter { name =~ */rx_errors_int_reg*}] -filter { name =~ *C } ]\
-to [get_pins -of [get_cells -hier -filter { name =~ */s_out_d2_cdc_to_reg[*]*}] -filter { name =~ *D } ] 10.000 -datapath_only -quiet


set_max_delay -from [get_pins -of [get_cells -hier -filter { name =~ */rx_packet_count_int_reg[*]*}] -filter { name =~ *C } ]\
-to [get_pins -of [get_cells -hier -filter { name =~ */s_out_d2_cdc_to_reg[*]*}] -filter { name =~ *D } ] 10.000 -datapath_only -quiet
set_max_delay -from [get_pins -of [get_cells -hier -filter { name =~ */tx_sent_count_int_reg[*]*}] -filter { name =~ *C } ]\
-to [get_pins -of [get_cells -hier -filter { name =~ */s_out_d2_cdc_to_reg[*]*}] -filter { name =~ *D } ] 10.000 -datapath_only -quiet
set_max_delay  10.000 -datapath_only -from [get_pins -of [get_cells -hier -filter { name =~ */rx_total_bytes_int_reg*}] -filter { name =~ *C } ]\
-to [get_pins -of [get_cells -hier -filter { name =~ */s_out_d2_cdc_to_reg*}] -filter { name =~ *D } ] -quiet
set_max_delay -from [get_pins -of [get_cells -hier -filter { name =~ */tx_total_bytes_int_reg[*]*}] -filter { name =~ *C } ]\
-to [get_pins -of [get_cells -hier -filter { name =~ */s_out_d2_cdc_to_reg[*]*}] -filter { name =~ *D } ] 10.000 -datapath_only -quiet
set_max_delay -from [get_pins -of [get_cells -hier -filter { name =~ */tx_time_out_int_reg*}] -filter { name =~ *C } ]\
-to [get_pins -of [get_cells -hier -filter { name =~ */s_out_d2_cdc_to_reg[*]*}] -filter { name =~ *D } ] 10.000 -datapath_only -quiet
set_max_delay -from [get_pins -of [get_cells -hier -filter { name =~ */tx_done_int_reg*}] -filter { name =~ *C } ]\
-to [get_pins -of [get_cells -hier -filter { name =~ */s_out_d2_cdc_to_reg[*]*}] -filter { name =~ *D } ] 10.000 -datapath_only -quiet

set_max_delay -from [get_pins -of [get_cells -hier -filter { name =~ */rx_data_err_reg_reg*}] -filter { name =~ *C } ]\
-to [get_pins -of [get_cells -hier -filter { name =~ */s_out_d2_cdc_to_reg[*]*}] -filter { name =~ *D } ] 10.000 -datapath_only -quiet
set_max_delay -from [get_pins -of [get_cells -hier -filter { name =~ */mode_switch_reg*}] -filter { name =~ *C } ] 10.000 -datapath_only -quiet
set_max_delay -from [get_pins -of [get_cells -hier -filter { name =~ */pipe_reg*}] -filter { name =~ *C } ] 2.5 -datapath_only -quiet






create_waiver -quiet -type CDC -id {CDC-11} -user "xxv_ethernet" -desc "The align status signal is synced with different syncers where fan-out is expected and so can be waived" -tags "11999"\
-from [get_pins -of [get_cells -hier -filter {name =~ */i_RX_WD_ALIGN/align_status_reg*}] -filter {name =~ *C}]\
-to [get_pins -of [get_cells -hier -filter {name =~ */s_out_d2_cdc_to_reg*}] -filter {name =~ *D}]

create_waiver -quiet -type CDC -id {CDC-11} -user "xxv_ethernet" -desc "The reset signal is synced with different syncers where fan-out is expected and so can be waived" -tags "11999"\
-from [get_pins -of [get_cells -hier -filter {name =~ */rx_reset_done_async_r*}] -filter {name =~ *C}]\
-to [get_pins -of [get_cells -hier -filter {name =~ */s_out_d2_cdc_to_reg*}] -filter {name =~ *D}]

create_waiver -quiet -type CDC -id {CDC-11} -user "xxv_ethernet" -desc "The align status signal is synced with different syncers where fan-out is expected and so can be waived" -tags "11999"\
-from [get_pins -of [get_cells -hier -filter {name =~ */i_RX_WD_ALIGN/align_status_reg*}] -filter {name =~ *C}]\
-to [get_pins -of [get_cells -hier -filter {name =~ */i_*_TRAFFIC_GENERATOR/i_*_PKT_CHK/rx_block_lock_led_*d_reg*}] -filter {name =~ *D}]

create_waiver -quiet -type CDC -id {CDC-2} -user "xxv_ethernet" -desc "The align status signal is synced with different syncers where fan-out is expected and so can be waived" -tags "11999"\
-from [get_pins -of [get_cells -hier -filter {name =~ */i_RX_WD_ALIGN/align_status_reg*}] -filter {name =~ *C}]\
-to [get_pins -of [get_cells -hier -filter {name =~ */i_*_TRAFFIC_GENERATOR/i_*_PKT_CHK/rx_block_lock_led_*d_reg*}] -filter {name =~ *D}]

create_waiver -quiet -type CDC -id {CDC-1} -user "xxv_ethernet" -desc "The align status signal is synced with different syncers where fan-out is expected and so can be waived" -tags "11999"\
-from [get_pins -of [get_cells -hier -filter {name =~ */i_RX_DELETE_FCS/*_d*_reg*}] -filter {name =~ *C}]\
-to [get_pins -of [get_cells -hier -filter {name =~ */i_*_TRAFFIC_GENERATOR/*_reg*}] -filter {name =~ *}]

create_waiver -quiet -type CDC -id {CDC-11} -user "xxv_ethernet" -desc "The align status signal is synced with different syncers where fan-out is expected and so can be waived" -tags "11999"\
-from [get_pins -of [get_cells -hier -filter {name =~ */i_RX_WD_ALIGN/align_status_reg*}] -filter {name =~ *C}]\
-to [get_pins -of [get_cells -hier -filter {name =~ */i_*_TRAF_CHK*/rx_block_lock_led_*d_reg*}] -filter {name =~ *D}]

create_waiver -quiet -type CDC -id {CDC-1} -user "xxv_ethernet" -desc "The align status signal is synced with different syncers where fan-out is expected and so can be waived" -tags "11999"\
-from [get_pins -of [get_cells -hier -filter {name =~ */i_RX_WD_ALIGN/align_status_reg*}] -filter {name =~ *C}]\
-to [get_pins -of [get_cells -hier -filter {name =~ */i_*_TRAF_CHK*/rx_block_lock_led_*d_reg*}] -filter {name =~ *D}]

create_waiver -quiet -type CDC -id {CDC-2} -user "xxv_ethernet" -desc "The align status signal is synced with different syncers where fan-out is expected and so can be waived" -tags "11999"\
-from [get_pins -of [get_cells -hier -filter {name =~ */i_RX_WD_ALIGN/align_status_reg*}] -filter {name =~ *C}]\
-to [get_pins -of [get_cells -hier -filter {name =~ */i_*_TRAF_CHK*/rx_block_lock_led_*d_reg*}] -filter {name =~ *D}]

create_waiver -quiet -type CDC -id {CDC-1} -user "xxv_ethernet" -desc "The align status signal is synced with different syncers where fan-out is expected and so can be waived" -tags "11999"\
-from [get_pins -of [get_cells -hier -filter {name =~ */i_RX_DECODER/data_*_reg*}] -filter {name =~ *C}]\
-to [get_pins -of [get_cells -hier -filter {name =~ */i_*_TRAF_CHK*/*_reg*}] -filter {name =~ *}]






set_max_delay -datapath_only -from [get_pins -of [get_cells -hier -filter { name =~ */*_axi_if_top/i_pif_registers/ctl_rsfec_enable_r_reg*}] -filter { name =~ *C }] 10.000 -quiet

set_max_delay -datapath_only -from [get_pins -of [get_cells -hier -filter { name =~ */*_axi_if_top/i_pif_registers/ctl_*x_max_packet_len_out_reg*}] -filter { name =~ *C }] 10.000 -quiet

set_max_delay -from [get_pins -of [get_cells -hier -filter { name =~ */inst/*x_*bit_retiming_sync_serdes*/data_out_*d*}] -filter { name =~ *C } ] 10.000 -datapath_only -quiet
