
################################################################
# This is a generated script based on design: full_cpri
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2022.2
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_gid_msg -ssname BD::TCL -id 2041 -severity "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source full_cpri_script.tcl


# The design that will be created by this Tcl script contains the following 
# module references:
# cpri_fra_gen, cpri_fra_re, cpri_rd_state, cpri_rd_state, cpri_rx_80to160, cpri_tx_160to80, cpri_word_8b10b_decoder, cpri_word_8b10b_encoder, fifo_read_ctrl

# Please add the sources of those modules before sourcing this Tcl script.

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xck26-sfvc784-2LV-c
   set_property BOARD_PART xilinx.com:kr260_som:part0:1.1 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name full_cpri

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

set bCheckIPsPassed 1
##################################################################
# CHECK IPs
##################################################################
set bCheckIPs 1
if { $bCheckIPs == 1 } {
   set list_check_ips "\ 
xilinx.com:ip:clk_wiz:6.0\
xilinx.com:ip:fifo_generator:13.2\
xilinx.com:ip:system_ila:1.1\
xilinx.com:ip:util_vector_logic:2.0\
"

   set list_ips_missing ""
   common::send_gid_msg -ssname BD::TCL -id 2011 -severity "INFO" "Checking if the following IPs exist in the project's IP catalog: $list_check_ips ."

   foreach ip_vlnv $list_check_ips {
      set ip_obj [get_ipdefs -all $ip_vlnv]
      if { $ip_obj eq "" } {
         lappend list_ips_missing $ip_vlnv
      }
   }

   if { $list_ips_missing ne "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2012 -severity "ERROR" "The following IPs are not found in the IP Catalog:\n  $list_ips_missing\n\nResolution: Please add the repository containing the IP(s) to the project." }
      set bCheckIPsPassed 0
   }

}

##################################################################
# CHECK Modules
##################################################################
set bCheckModules 1
if { $bCheckModules == 1 } {
   set list_check_mods "\ 
cpri_fra_gen\
cpri_fra_re\
cpri_rd_state\
cpri_rd_state\
cpri_rx_80to160\
cpri_tx_160to80\
cpri_word_8b10b_decoder\
cpri_word_8b10b_encoder\
fifo_read_ctrl\
"

   set list_mods_missing ""
   common::send_gid_msg -ssname BD::TCL -id 2020 -severity "INFO" "Checking if the following modules exist in the project's sources: $list_check_mods ."

   foreach mod_vlnv $list_check_mods {
      if { [can_resolve_reference $mod_vlnv] == 0 } {
         lappend list_mods_missing $mod_vlnv
      }
   }

   if { $list_mods_missing ne "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2021 -severity "ERROR" "The following module(s) are not found in the project: $list_mods_missing" }
      common::send_gid_msg -ssname BD::TCL -id 2022 -severity "INFO" "Please add source files for the missing module(s) above."
      set bCheckIPsPassed 0
   }
}

if { $bCheckIPsPassed != 1 } {
  common::send_gid_msg -ssname BD::TCL -id 2023 -severity "WARNING" "Will not continue with creation of design due to the error(s) above."
  return 3
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports

  # Create ports
  set clk_12288_rx [ create_bd_port -dir I -type clk -freq_hz 122880000 clk_12288_rx ]
  set clk_12288_tx [ create_bd_port -dir I -type clk -freq_hz 122880000 clk_12288_tx ]
  set data_in [ create_bd_port -dir I -from 79 -to 0 data_in ]
  set data_out [ create_bd_port -dir O -from 79 -to 0 -type data data_out ]
  set data_valid_in [ create_bd_port -dir I data_valid_in ]
  set data_valid_out [ create_bd_port -dir O data_valid_out ]
  set gtx_rx_ready [ create_bd_port -dir I gtx_rx_ready ]
  set rst_n [ create_bd_port -dir I -type rst rst_n ]

  # Create instance: clk_wiz_0, and set properties
  set clk_wiz_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz:6.0 clk_wiz_0 ]
  set_property -dict [list \
    CONFIG.CLKIN1_JITTER_PS {81.38} \
    CONFIG.CLKOUT1_JITTER {123.091} \
    CONFIG.CLKOUT1_PHASE_ERROR {85.536} \
    CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {61.44} \
    CONFIG.MMCM_CLKFBOUT_MULT_F {9.750} \
    CONFIG.MMCM_CLKIN1_PERIOD {8.138} \
    CONFIG.MMCM_CLKOUT0_DIVIDE_F {19.500} \
    CONFIG.MMCM_DIVCLK_DIVIDE {1} \
    CONFIG.PRIM_IN_FREQ {122.88} \
    CONFIG.USE_LOCKED {false} \
    CONFIG.USE_RESET {false} \
  ] $clk_wiz_0


  # Create instance: clk_wiz_1, and set properties
  set clk_wiz_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz:6.0 clk_wiz_1 ]
  set_property -dict [list \
    CONFIG.CLKIN1_JITTER_PS {81.38} \
    CONFIG.CLKOUT1_JITTER {123.091} \
    CONFIG.CLKOUT1_PHASE_ERROR {85.536} \
    CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {61.44} \
    CONFIG.MMCM_CLKFBOUT_MULT_F {9.750} \
    CONFIG.MMCM_CLKIN1_PERIOD {8.138} \
    CONFIG.MMCM_CLKOUT0_DIVIDE_F {19.500} \
    CONFIG.MMCM_DIVCLK_DIVIDE {1} \
    CONFIG.PRIM_IN_FREQ {122.88} \
    CONFIG.USE_LOCKED {false} \
    CONFIG.USE_RESET {false} \
  ] $clk_wiz_1


  # Create instance: cpri_fra_gen_0, and set properties
  set block_name cpri_fra_gen
  set block_cell_name cpri_fra_gen_0
  if { [catch {set cpri_fra_gen_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $cpri_fra_gen_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: cpri_fra_re_0, and set properties
  set block_name cpri_fra_re
  set block_cell_name cpri_fra_re_0
  if { [catch {set cpri_fra_re_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $cpri_fra_re_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: cpri_rd_state_0, and set properties
  set block_name cpri_rd_state
  set block_cell_name cpri_rd_state_0
  if { [catch {set cpri_rd_state_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $cpri_rd_state_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: cpri_rd_state_1, and set properties
  set block_name cpri_rd_state
  set block_cell_name cpri_rd_state_1
  if { [catch {set cpri_rd_state_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $cpri_rd_state_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: cpri_rx_80to160_0, and set properties
  set block_name cpri_rx_80to160
  set block_cell_name cpri_rx_80to160_0
  if { [catch {set cpri_rx_80to160_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $cpri_rx_80to160_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: cpri_tx_160to80_0, and set properties
  set block_name cpri_tx_160to80
  set block_cell_name cpri_tx_160to80_0
  if { [catch {set cpri_tx_160to80_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $cpri_tx_160to80_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: cpri_word_8b10b_deco_0, and set properties
  set block_name cpri_word_8b10b_decoder
  set block_cell_name cpri_word_8b10b_deco_0
  if { [catch {set cpri_word_8b10b_deco_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $cpri_word_8b10b_deco_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: cpri_word_8b10b_enco_0, and set properties
  set block_name cpri_word_8b10b_encoder
  set block_cell_name cpri_word_8b10b_enco_0
  if { [catch {set cpri_word_8b10b_enco_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $cpri_word_8b10b_enco_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: fifo_generator_0, and set properties
  set fifo_generator_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:fifo_generator:13.2 fifo_generator_0 ]
  set_property -dict [list \
    CONFIG.Fifo_Implementation {Independent_Clocks_Builtin_FIFO} \
    CONFIG.Input_Data_Width {160} \
    CONFIG.Performance_Options {First_Word_Fall_Through} \
  ] $fifo_generator_0


  # Create instance: fifo_generator_1, and set properties
  set fifo_generator_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:fifo_generator:13.2 fifo_generator_1 ]
  set_property -dict [list \
    CONFIG.Empty_Threshold_Assert_Value {6} \
    CONFIG.Fifo_Implementation {Independent_Clocks_Builtin_FIFO} \
    CONFIG.Input_Data_Width {160} \
    CONFIG.Performance_Options {First_Word_Fall_Through} \
    CONFIG.Programmable_Empty_Type {Single_Programmable_Empty_Threshold_Constant} \
    CONFIG.Programmable_Full_Type {No_Programmable_Full_Threshold} \
  ] $fifo_generator_1


  # Create instance: fifo_read_ctrl_0, and set properties
  set block_name fifo_read_ctrl
  set block_cell_name fifo_read_ctrl_0
  if { [catch {set fifo_read_ctrl_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $fifo_read_ctrl_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: system_ila_0, and set properties
  set system_ila_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:system_ila:1.1 system_ila_0 ]
  set_property -dict [list \
    CONFIG.C_MON_TYPE {NATIVE} \
    CONFIG.C_NUM_OF_PROBES {14} \
  ] $system_ila_0


  # Create instance: util_vector_logic_0, and set properties
  set util_vector_logic_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_vector_logic:2.0 util_vector_logic_0 ]
  set_property CONFIG.C_SIZE {1} $util_vector_logic_0


  # Create instance: util_vector_logic_1, and set properties
  set util_vector_logic_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_vector_logic:2.0 util_vector_logic_1 ]
  set_property -dict [list \
    CONFIG.C_OPERATION {not} \
    CONFIG.C_SIZE {1} \
  ] $util_vector_logic_1


  # Create instance: util_vector_logic_3, and set properties
  set util_vector_logic_3 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_vector_logic:2.0 util_vector_logic_3 ]
  set_property -dict [list \
    CONFIG.C_OPERATION {and} \
    CONFIG.C_SIZE {1} \
  ] $util_vector_logic_3


  # Create instance: util_vector_logic_4, and set properties
  set util_vector_logic_4 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_vector_logic:2.0 util_vector_logic_4 ]
  set_property -dict [list \
    CONFIG.C_OPERATION {not} \
    CONFIG.C_SIZE {1} \
  ] $util_vector_logic_4


  # Create instance: util_vector_logic_5, and set properties
  set util_vector_logic_5 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_vector_logic:2.0 util_vector_logic_5 ]
  set_property -dict [list \
    CONFIG.C_OPERATION {not} \
    CONFIG.C_SIZE {1} \
  ] $util_vector_logic_5


  # Create port connections
  connect_bd_net -net clk_12288_1 [get_bd_ports clk_12288_rx] [get_bd_pins clk_wiz_0/clk_in1] [get_bd_pins cpri_rx_80to160_0/clk] [get_bd_pins fifo_generator_1/wr_clk]
  connect_bd_net -net clk_12288_rx_1 [get_bd_ports clk_12288_tx] [get_bd_pins clk_wiz_1/clk_in1] [get_bd_pins cpri_tx_160to80_0/clk] [get_bd_pins fifo_generator_0/rd_clk]
  connect_bd_net -net clk_wiz_0_clk_out1 [get_bd_pins clk_wiz_0/clk_out1] [get_bd_pins cpri_fra_re_0/clk] [get_bd_pins cpri_rd_state_0/clk] [get_bd_pins cpri_rd_state_1/clk] [get_bd_pins fifo_generator_1/rd_clk] [get_bd_pins fifo_read_ctrl_0/clk] [get_bd_pins system_ila_0/clk]
  connect_bd_net -net clk_wiz_1_clk_out1 [get_bd_pins clk_wiz_1/clk_out1] [get_bd_pins cpri_fra_gen_0/clk] [get_bd_pins fifo_generator_0/wr_clk]
  connect_bd_net -net cpri_fra_gen_0_tx_k_char [get_bd_pins cpri_fra_gen_0/tx_k_char] [get_bd_pins cpri_word_8b10b_enco_0/k_char]
  connect_bd_net -net cpri_fra_gen_0_tx_valid [get_bd_pins cpri_fra_gen_0/tx_valid] [get_bd_pins util_vector_logic_0/Op1]
  connect_bd_net -net cpri_fra_gen_0_tx_word [get_bd_pins cpri_fra_gen_0/tx_word] [get_bd_pins cpri_word_8b10b_enco_0/data_in]
  connect_bd_net -net cpri_fra_re_0_frame_error_count [get_bd_pins cpri_fra_re_0/frame_error_count] [get_bd_pins system_ila_0/probe13]
  connect_bd_net -net cpri_fra_re_0_i0 [get_bd_pins cpri_fra_re_0/i0] [get_bd_pins system_ila_0/probe5]
  connect_bd_net -net cpri_fra_re_0_i1 [get_bd_pins cpri_fra_re_0/i1] [get_bd_pins system_ila_0/probe7]
  connect_bd_net -net cpri_fra_re_0_i2 [get_bd_pins cpri_fra_re_0/i2] [get_bd_pins system_ila_0/probe9]
  connect_bd_net -net cpri_fra_re_0_i3 [get_bd_pins cpri_fra_re_0/i3] [get_bd_pins system_ila_0/probe11]
  connect_bd_net -net cpri_fra_re_0_iq_valid [get_bd_pins cpri_fra_re_0/iq_valid] [get_bd_pins system_ila_0/probe4]
  connect_bd_net -net cpri_fra_re_0_q0 [get_bd_pins cpri_fra_re_0/q0] [get_bd_pins system_ila_0/probe6]
  connect_bd_net -net cpri_fra_re_0_q1 [get_bd_pins cpri_fra_re_0/q1] [get_bd_pins system_ila_0/probe8]
  connect_bd_net -net cpri_fra_re_0_q2 [get_bd_pins cpri_fra_re_0/q2] [get_bd_pins system_ila_0/probe10]
  connect_bd_net -net cpri_fra_re_0_q3 [get_bd_pins cpri_fra_re_0/q3] [get_bd_pins system_ila_0/probe12]
  connect_bd_net -net cpri_fra_re_0_rx_w_index [get_bd_pins cpri_fra_re_0/rx_w_index] [get_bd_pins system_ila_0/probe1]
  connect_bd_net -net cpri_fra_re_0_rx_x_index [get_bd_pins cpri_fra_re_0/rx_x_index] [get_bd_pins system_ila_0/probe2]
  connect_bd_net -net cpri_fra_re_0_rx_z_index [get_bd_pins cpri_fra_re_0/rx_z_index] [get_bd_pins system_ila_0/probe3]
  connect_bd_net -net cpri_fra_re_0_sync_locked [get_bd_pins cpri_fra_re_0/sync_locked] [get_bd_pins system_ila_0/probe0]
  connect_bd_net -net cpri_rd_state_0_rd_state [get_bd_pins cpri_rd_state_0/rd_state] [get_bd_pins cpri_word_8b10b_enco_0/rd_in]
  connect_bd_net -net cpri_rd_state_1_rd_state [get_bd_pins cpri_rd_state_1/rd_state] [get_bd_pins cpri_word_8b10b_deco_0/rd_in]
  connect_bd_net -net cpri_rx_80to160_0_data_out [get_bd_pins cpri_rx_80to160_0/data_out] [get_bd_pins fifo_generator_1/din]
  connect_bd_net -net cpri_rx_80to160_0_data_valid [get_bd_pins cpri_rx_80to160_0/data_valid] [get_bd_pins fifo_generator_1/wr_en]
  connect_bd_net -net cpri_tx_160to80_0_data_out [get_bd_ports data_out] [get_bd_pins cpri_tx_160to80_0/data_out]
  connect_bd_net -net cpri_tx_160to80_0_data_valid_out [get_bd_ports data_valid_out] [get_bd_pins cpri_tx_160to80_0/data_valid_out]
  connect_bd_net -net cpri_tx_160to80_0_fifo_rd_en [get_bd_pins cpri_tx_160to80_0/fifo_rd_en] [get_bd_pins fifo_generator_0/rd_en]
  connect_bd_net -net cpri_word_8b10b_deco_0_data_out [get_bd_pins cpri_fra_re_0/rx_word] [get_bd_pins cpri_word_8b10b_deco_0/data_out]
  connect_bd_net -net cpri_word_8b10b_deco_0_rd_out [get_bd_pins cpri_rd_state_1/rd_next] [get_bd_pins cpri_word_8b10b_deco_0/rd_out]
  connect_bd_net -net cpri_word_8b10b_enco_0_code_out [get_bd_pins cpri_word_8b10b_enco_0/code_out] [get_bd_pins fifo_generator_0/din]
  connect_bd_net -net cpri_word_8b10b_enco_0_rd_out [get_bd_pins cpri_rd_state_0/rd_next] [get_bd_pins cpri_word_8b10b_enco_0/rd_out]
  connect_bd_net -net data_in_1 [get_bd_ports data_in] [get_bd_pins cpri_rx_80to160_0/data_in]
  connect_bd_net -net data_valid_in_1 [get_bd_ports data_valid_in] [get_bd_pins cpri_rx_80to160_0/data_valid_in]
  connect_bd_net -net fifo_generator_0_dout [get_bd_pins cpri_tx_160to80_0/fifo_dout] [get_bd_pins fifo_generator_0/dout]
  connect_bd_net -net fifo_generator_0_empty [get_bd_pins cpri_tx_160to80_0/fifo_empty] [get_bd_pins fifo_generator_0/empty]
  connect_bd_net -net fifo_generator_0_full [get_bd_pins fifo_generator_0/full] [get_bd_pins util_vector_logic_5/Op1]
  connect_bd_net -net fifo_generator_0_wr_rst_busy [get_bd_pins fifo_generator_0/wr_rst_busy] [get_bd_pins util_vector_logic_4/Op1]
  connect_bd_net -net fifo_generator_1_dout [get_bd_pins cpri_word_8b10b_deco_0/code_in] [get_bd_pins fifo_generator_1/dout]
  connect_bd_net -net fifo_generator_1_empty [get_bd_pins fifo_generator_1/empty] [get_bd_pins fifo_read_ctrl_0/empty]
  connect_bd_net -net fifo_generator_1_prog_empty [get_bd_pins fifo_generator_1/prog_empty] [get_bd_pins fifo_read_ctrl_0/prog_empty]
  connect_bd_net -net fifo_read_ctrl_0_rd_en [get_bd_pins cpri_fra_re_0/rx_valid] [get_bd_pins cpri_rd_state_1/advance] [get_bd_pins fifo_generator_1/rd_en] [get_bd_pins fifo_read_ctrl_0/rd_en]
  connect_bd_net -net rst_n_1 [get_bd_ports rst_n] [get_bd_pins cpri_fra_gen_0/rst_n] [get_bd_pins cpri_fra_re_0/rst_n] [get_bd_pins cpri_rd_state_0/rst_n] [get_bd_pins cpri_rd_state_1/rst_n] [get_bd_pins cpri_rx_80to160_0/rst_n] [get_bd_pins cpri_tx_160to80_0/rst_n] [get_bd_pins fifo_read_ctrl_0/rst_n] [get_bd_pins util_vector_logic_1/Op1]
  connect_bd_net -net util_vector_logic_0_Res [get_bd_pins cpri_rd_state_0/advance] [get_bd_pins fifo_generator_0/wr_en] [get_bd_pins util_vector_logic_0/Res]
  connect_bd_net -net util_vector_logic_1_Res [get_bd_pins fifo_generator_0/srst] [get_bd_pins fifo_generator_1/srst] [get_bd_pins util_vector_logic_1/Res]
  connect_bd_net -net util_vector_logic_3_Res [get_bd_pins cpri_fra_gen_0/tx_ready] [get_bd_pins util_vector_logic_0/Op2] [get_bd_pins util_vector_logic_3/Res]
  connect_bd_net -net util_vector_logic_4_Res [get_bd_pins util_vector_logic_3/Op1] [get_bd_pins util_vector_logic_4/Res]
  connect_bd_net -net util_vector_logic_5_Res [get_bd_pins util_vector_logic_3/Op2] [get_bd_pins util_vector_logic_5/Res]

  # Create address segments


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


