# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "DMEM_DEPTH" -parent ${Page_0}
  ipgui::add_param $IPINST -name "IMEM_DEPTH" -parent ${Page_0}


}

proc update_PARAM_VALUE.DMEM_DEPTH { PARAM_VALUE.DMEM_DEPTH } {
	# Procedure called to update DMEM_DEPTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DMEM_DEPTH { PARAM_VALUE.DMEM_DEPTH } {
	# Procedure called to validate DMEM_DEPTH
	return true
}

proc update_PARAM_VALUE.IMEM_DEPTH { PARAM_VALUE.IMEM_DEPTH } {
	# Procedure called to update IMEM_DEPTH when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.IMEM_DEPTH { PARAM_VALUE.IMEM_DEPTH } {
	# Procedure called to validate IMEM_DEPTH
	return true
}


proc update_MODELPARAM_VALUE.IMEM_DEPTH { MODELPARAM_VALUE.IMEM_DEPTH PARAM_VALUE.IMEM_DEPTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.IMEM_DEPTH}] ${MODELPARAM_VALUE.IMEM_DEPTH}
}

proc update_MODELPARAM_VALUE.DMEM_DEPTH { MODELPARAM_VALUE.DMEM_DEPTH PARAM_VALUE.DMEM_DEPTH } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DMEM_DEPTH}] ${MODELPARAM_VALUE.DMEM_DEPTH}
}

