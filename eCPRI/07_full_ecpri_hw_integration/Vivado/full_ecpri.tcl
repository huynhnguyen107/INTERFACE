
################################################################
# This is a generated script based on design: full_ecpri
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
# source full_ecpri_script.tcl


# The design that will be created by this Tcl script contains the following 
# module references:
# ecpri_packet_generator, ecpri_packet_parser, ethernet_decapsulation, ethernet_encapsulation, iq_data_checker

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
set design_name full_ecpri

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
# CHECK Modules
##################################################################
set bCheckModules 1
if { $bCheckModules == 1 } {
   set list_check_mods "\ 
ecpri_packet_generator\
ecpri_packet_parser\
ethernet_decapsulation\
ethernet_encapsulation\
iq_data_checker\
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
  set clk [ create_bd_port -dir I -type clk -freq_hz 100000000 clk ]
  set error_count [ create_bd_port -dir O -from 31 -to 0 error_count ]
  set rst_n [ create_bd_port -dir I -type rst rst_n ]
  set sample_count [ create_bd_port -dir O -from 31 -to 0 sample_count ]
  set start [ create_bd_port -dir I start ]

  # Create instance: ecpri_packet_generat_0, and set properties
  set block_name ecpri_packet_generator
  set block_cell_name ecpri_packet_generat_0
  if { [catch {set ecpri_packet_generat_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $ecpri_packet_generat_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: ecpri_packet_parser_0, and set properties
  set block_name ecpri_packet_parser
  set block_cell_name ecpri_packet_parser_0
  if { [catch {set ecpri_packet_parser_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $ecpri_packet_parser_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: ethernet_decapsulati_0, and set properties
  set block_name ethernet_decapsulation
  set block_cell_name ethernet_decapsulati_0
  if { [catch {set ethernet_decapsulati_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $ethernet_decapsulati_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: ethernet_encapsulati_0, and set properties
  set block_name ethernet_encapsulation
  set block_cell_name ethernet_encapsulati_0
  if { [catch {set ethernet_encapsulati_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $ethernet_encapsulati_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: iq_data_checker_0, and set properties
  set block_name iq_data_checker
  set block_cell_name iq_data_checker_0
  if { [catch {set iq_data_checker_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $iq_data_checker_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create interface connections
  connect_bd_intf_net -intf_net ecpri_packet_generat_0_interface_axis [get_bd_intf_pins ecpri_packet_generat_0/interface_axis] [get_bd_intf_pins ethernet_encapsulati_0/s]
  connect_bd_intf_net -intf_net ethernet_decapsulati_0_m [get_bd_intf_pins ecpri_packet_parser_0/interface_axis] [get_bd_intf_pins ethernet_decapsulati_0/m]
  connect_bd_intf_net -intf_net ethernet_encapsulati_0_m [get_bd_intf_pins ethernet_decapsulati_0/s] [get_bd_intf_pins ethernet_encapsulati_0/m]

  # Create port connections
  connect_bd_net -net clk_1 [get_bd_ports clk] [get_bd_pins ecpri_packet_generat_0/clk] [get_bd_pins ecpri_packet_parser_0/clk] [get_bd_pins ethernet_decapsulati_0/clk] [get_bd_pins ethernet_encapsulati_0/clk] [get_bd_pins iq_data_checker_0/clk]
  connect_bd_net -net ecpri_packet_parser_0_i0 [get_bd_pins ecpri_packet_parser_0/i0] [get_bd_pins iq_data_checker_0/i0]
  connect_bd_net -net ecpri_packet_parser_0_i1 [get_bd_pins ecpri_packet_parser_0/i1] [get_bd_pins iq_data_checker_0/i1]
  connect_bd_net -net ecpri_packet_parser_0_iq_valid [get_bd_pins ecpri_packet_parser_0/iq_valid] [get_bd_pins iq_data_checker_0/iq_valid]
  connect_bd_net -net ecpri_packet_parser_0_q0 [get_bd_pins ecpri_packet_parser_0/q0] [get_bd_pins iq_data_checker_0/q0]
  connect_bd_net -net ecpri_packet_parser_0_q1 [get_bd_pins ecpri_packet_parser_0/q1] [get_bd_pins iq_data_checker_0/q1]
  connect_bd_net -net iq_data_checker_0_error_count [get_bd_ports error_count] [get_bd_pins iq_data_checker_0/error_count]
  connect_bd_net -net iq_data_checker_0_iq_ready [get_bd_pins ecpri_packet_parser_0/iq_ready] [get_bd_pins iq_data_checker_0/iq_ready]
  connect_bd_net -net iq_data_checker_0_sample_count [get_bd_ports sample_count] [get_bd_pins iq_data_checker_0/sample_count]
  connect_bd_net -net rst_n_1 [get_bd_ports rst_n] [get_bd_pins ecpri_packet_generat_0/rst_n] [get_bd_pins ecpri_packet_parser_0/rst_n] [get_bd_pins ethernet_decapsulati_0/rst_n] [get_bd_pins ethernet_encapsulati_0/rst_n] [get_bd_pins iq_data_checker_0/rst_n]
  connect_bd_net -net start_1 [get_bd_ports start] [get_bd_pins ecpri_packet_generat_0/start]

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


