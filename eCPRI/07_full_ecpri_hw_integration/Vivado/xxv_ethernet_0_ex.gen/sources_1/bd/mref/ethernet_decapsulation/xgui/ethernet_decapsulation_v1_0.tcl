# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "DEST_MAC" -parent ${Page_0}
  ipgui::add_param $IPINST -name "ETHERTYPE" -parent ${Page_0}


}

proc update_PARAM_VALUE.DEST_MAC { PARAM_VALUE.DEST_MAC } {
	# Procedure called to update DEST_MAC when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DEST_MAC { PARAM_VALUE.DEST_MAC } {
	# Procedure called to validate DEST_MAC
	return true
}

proc update_PARAM_VALUE.ETHERTYPE { PARAM_VALUE.ETHERTYPE } {
	# Procedure called to update ETHERTYPE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.ETHERTYPE { PARAM_VALUE.ETHERTYPE } {
	# Procedure called to validate ETHERTYPE
	return true
}


proc update_MODELPARAM_VALUE.DEST_MAC { MODELPARAM_VALUE.DEST_MAC PARAM_VALUE.DEST_MAC } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DEST_MAC}] ${MODELPARAM_VALUE.DEST_MAC}
}

proc update_MODELPARAM_VALUE.ETHERTYPE { MODELPARAM_VALUE.ETHERTYPE PARAM_VALUE.ETHERTYPE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.ETHERTYPE}] ${MODELPARAM_VALUE.ETHERTYPE}
}

