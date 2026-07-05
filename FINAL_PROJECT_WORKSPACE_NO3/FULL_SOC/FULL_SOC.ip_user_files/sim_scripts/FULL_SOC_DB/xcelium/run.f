-makelib xcelium_lib/xpm -sv \
  "D:/FCK_BLL_SHT_LIFE/VITIS/Vivado/2019.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
  "D:/FCK_BLL_SHT_LIFE/VITIS/Vivado/2019.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \
-endlib
-makelib xcelium_lib/xpm \
  "D:/FCK_BLL_SHT_LIFE/VITIS/Vivado/2019.2/data/ip/xpm/xpm_VCOMP.vhd" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/alu.v" \
  "../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/axi_lite_master.v" \
  "../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/decoder.v" \
  "../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/dmem.v" \
  "../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/imem.v" \
  "../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/regfile.v" \
  "../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/riscv_core.v" \
  "../../../bd/FULL_SOC_DB/ipshared/a57a/rtl/riscv_top.v" \
  "../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_riscv_top_0_0/sim/FULL_SOC_DB_riscv_top_0_0.v" \
-endlib
-makelib xcelium_lib/axi_lite_ipif_v3_0_4 \
  "../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/66ea/hdl/axi_lite_ipif_v3_0_vh_rfs.vhd" \
-endlib
-makelib xcelium_lib/lib_cdc_v1_0_2 \
  "../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \
-endlib
-makelib xcelium_lib/interrupt_control_v3_1_4 \
  "../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/a040/hdl/interrupt_control_v3_1_vh_rfs.vhd" \
-endlib
-makelib xcelium_lib/axi_gpio_v2_0_22 \
  "../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/f71e/hdl/axi_gpio_v2_0_vh_rfs.vhd" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_axi_gpio_0_0/sim/FULL_SOC_DB_axi_gpio_0_0.vhd" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_clk_wiz_0/FULL_SOC_DB_clk_wiz_0_clk_wiz.v" \
  "../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_clk_wiz_0/FULL_SOC_DB_clk_wiz_0.v" \
-endlib
-makelib xcelium_lib/proc_sys_reset_v5_0_13 \
  "../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/8842/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_rst_clk_wiz_100M_0/sim/FULL_SOC_DB_rst_clk_wiz_100M_0.vhd" \
-endlib
-makelib xcelium_lib/generic_baseblocks_v2_1_0 \
  "../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/b752/hdl/generic_baseblocks_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/axi_infrastructure_v1_1_0 \
  "../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/axi_register_slice_v2_1_20 \
  "../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/72d4/hdl/axi_register_slice_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/fifo_generator_v13_2_5 \
  "../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/276e/simulation/fifo_generator_vlog_beh.v" \
-endlib
-makelib xcelium_lib/fifo_generator_v13_2_5 \
  "../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/276e/hdl/fifo_generator_v13_2_rfs.vhd" \
-endlib
-makelib xcelium_lib/fifo_generator_v13_2_5 \
  "../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/276e/hdl/fifo_generator_v13_2_rfs.v" \
-endlib
-makelib xcelium_lib/axi_data_fifo_v2_1_19 \
  "../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/60de/hdl/axi_data_fifo_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/axi_crossbar_v2_1_21 \
  "../../../../FULL_SOC.srcs/sources_1/bd/FULL_SOC_DB/ipshared/6b0d/hdl/axi_crossbar_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_xbar_0/sim/FULL_SOC_DB_xbar_0.v" \
  "../../../bd/FULL_SOC_DB/ip/FULL_SOC_DB_no_resp_slave_0_0/sim/FULL_SOC_DB_no_resp_slave_0_0.v" \
  "../../../bd/FULL_SOC_DB/sim/FULL_SOC_DB.v" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  glbl.v
-endlib

