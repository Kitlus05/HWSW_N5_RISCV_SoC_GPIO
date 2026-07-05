vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/axi_lite_ipif_v3_0_4
vlib modelsim_lib/msim/lib_cdc_v1_0_2
vlib modelsim_lib/msim/interrupt_control_v3_1_4
vlib modelsim_lib/msim/axi_gpio_v2_0_22
vlib modelsim_lib/msim/proc_sys_reset_v5_0_13
vlib modelsim_lib/msim/generic_baseblocks_v2_1_0
vlib modelsim_lib/msim/axi_infrastructure_v1_1_0
vlib modelsim_lib/msim/axi_register_slice_v2_1_20
vlib modelsim_lib/msim/fifo_generator_v13_2_5
vlib modelsim_lib/msim/axi_data_fifo_v2_1_19
vlib modelsim_lib/msim/axi_crossbar_v2_1_21

vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap axi_lite_ipif_v3_0_4 modelsim_lib/msim/axi_lite_ipif_v3_0_4
vmap lib_cdc_v1_0_2 modelsim_lib/msim/lib_cdc_v1_0_2
vmap interrupt_control_v3_1_4 modelsim_lib/msim/interrupt_control_v3_1_4
vmap axi_gpio_v2_0_22 modelsim_lib/msim/axi_gpio_v2_0_22
vmap proc_sys_reset_v5_0_13 modelsim_lib/msim/proc_sys_reset_v5_0_13
vmap generic_baseblocks_v2_1_0 modelsim_lib/msim/generic_baseblocks_v2_1_0
vmap axi_infrastructure_v1_1_0 modelsim_lib/msim/axi_infrastructure_v1_1_0
vmap axi_register_slice_v2_1_20 modelsim_lib/msim/axi_register_slice_v2_1_20
vmap fifo_generator_v13_2_5 modelsim_lib/msim/fifo_generator_v13_2_5
vmap axi_data_fifo_v2_1_19 modelsim_lib/msim/axi_data_fifo_v2_1_19
vmap axi_crossbar_v2_1_21 modelsim_lib/msim/axi_crossbar_v2_1_21

vlog -work xpm -64 -incr -sv "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/4fba" "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ec67/hdl" \
"D:/FCK_BLL_SHT_LIFE/VITIS/Vivado/2019.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/FCK_BLL_SHT_LIFE/VITIS/Vivado/2019.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -64 -93 \
"D:/FCK_BLL_SHT_LIFE/VITIS/Vivado/2019.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib -64 -incr "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/4fba" "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ec67/hdl" \
"../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/alu.v" \
"../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/axi_lite_master.v" \
"../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/decoder.v" \
"../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/dmem.v" \
"../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/imem.v" \
"../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/regfile.v" \
"../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/riscv_core.v" \
"../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/riscv_top.v" \
"../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_riscv_top_0_0/sim/FULL_SOC_DB_riscv_top_0_0.v" \

vcom -work axi_lite_ipif_v3_0_4 -64 -93 \
"../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/66ea/hdl/axi_lite_ipif_v3_0_vh_rfs.vhd" \

vcom -work lib_cdc_v1_0_2 -64 -93 \
"../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work interrupt_control_v3_1_4 -64 -93 \
"../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/a040/hdl/interrupt_control_v3_1_vh_rfs.vhd" \

vcom -work axi_gpio_v2_0_22 -64 -93 \
"../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/f71e/hdl/axi_gpio_v2_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -64 -93 \
"../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_axi_gpio_0_0/sim/FULL_SOC_DB_axi_gpio_0_0.vhd" \

vlog -work xil_defaultlib -64 -incr "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/4fba" "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ec67/hdl" \
"../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_clk_wiz_0/FULL_SOC_DB_clk_wiz_0_clk_wiz.v" \
"../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_clk_wiz_0/FULL_SOC_DB_clk_wiz_0.v" \

vcom -work proc_sys_reset_v5_0_13 -64 -93 \
"../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/8842/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -64 -93 \
"../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_rst_clk_wiz_100M_0/sim/FULL_SOC_DB_rst_clk_wiz_100M_0.vhd" \

vlog -work generic_baseblocks_v2_1_0 -64 -incr "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/4fba" "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ec67/hdl" \
"../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/b752/hdl/generic_baseblocks_v2_1_vl_rfs.v" \

vlog -work axi_infrastructure_v1_1_0 -64 -incr "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/4fba" "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ec67/hdl" \
"../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_register_slice_v2_1_20 -64 -incr "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/4fba" "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ec67/hdl" \
"../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/72d4/hdl/axi_register_slice_v2_1_vl_rfs.v" \

vlog -work fifo_generator_v13_2_5 -64 -incr "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/4fba" "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ec67/hdl" \
"../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/276e/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_5 -64 -93 \
"../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/276e/hdl/fifo_generator_v13_2_rfs.vhd" \

vlog -work fifo_generator_v13_2_5 -64 -incr "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/4fba" "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ec67/hdl" \
"../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/276e/hdl/fifo_generator_v13_2_rfs.v" \

vlog -work axi_data_fifo_v2_1_19 -64 -incr "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/4fba" "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ec67/hdl" \
"../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/60de/hdl/axi_data_fifo_v2_1_vl_rfs.v" \

vlog -work axi_crossbar_v2_1_21 -64 -incr "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/4fba" "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ec67/hdl" \
"../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/6b0d/hdl/axi_crossbar_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib -64 -incr "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/4fba" "+incdir+../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ec67/hdl" \
"../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_xbar_0/sim/FULL_SOC_DB_xbar_0.v" \
"../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_no_resp_slave_0_0/sim/FULL_SOC_DB_no_resp_slave_0_0.v" \
"../../../bd/FULL_SOC_DB/sim/FULL_SOC_DB.v" \

vlog -work xil_defaultlib \
"glbl.v"

