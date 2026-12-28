transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/xpm
vlib riviera/xil_defaultlib
vlib riviera/axi_bram_ctrl_v4_1_14
vlib riviera/proc_sys_reset_v5_0_17
vlib riviera/axi_lite_ipif_v3_1_0
vlib riviera/interrupt_control_v3_2_0
vlib riviera/axi_gpio_v2_0_38

vmap xilinx_vip riviera/xilinx_vip
vmap xpm riviera/xpm
vmap xil_defaultlib riviera/xil_defaultlib
vmap axi_bram_ctrl_v4_1_14 riviera/axi_bram_ctrl_v4_1_14
vmap proc_sys_reset_v5_0_17 riviera/proc_sys_reset_v5_0_17
vmap axi_lite_ipif_v3_1_0 riviera/axi_lite_ipif_v3_1_0
vmap interrupt_control_v3_2_0 riviera/interrupt_control_v3_2_0
vmap axi_gpio_v2_0_38 riviera/axi_gpio_v2_0_38

vlog -work xilinx_vip  -incr -l smartconnect_v1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 "+incdir+/tools/2026.1/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l axi_bram_ctrl_v4_1_14 -l proc_sys_reset_v5_0_17 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_gpio_v2_0_38 \
"/tools/2026.1/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/axi_vip_if.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/clk_vip_if.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr -l smartconnect_v1_0 -l axi_vip_v1_1_23 -l processing_system7_vip_v1_0_25 "+incdir+../../../../../../../../../tools/2026.1/data/rsb/busdef" "+incdir+../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/ec67/hdl" "+incdir+../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/df05/hdl" "+incdir+../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/f0b6/hdl/verilog" "+incdir+../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/00fe/hdl/verilog" "+incdir+../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/434f/hdl" "+incdir+/tools/2026.1/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l axi_bram_ctrl_v4_1_14 -l proc_sys_reset_v5_0_17 -l axi_lite_ipif_v3_1_0 -l interrupt_control_v3_2_0 -l axi_gpio_v2_0_38 \
"/tools/2026.1/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/tools/2026.1/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"/tools/2026.1/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"/tools/2026.1/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/SPI_IMU/ip/SPI_IMU_Addr_Counter_0_0/sim/SPI_IMU_Addr_Counter_0_0.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_Addr_ctrl_0_1/sim/SPI_IMU_Addr_ctrl_0_1.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_processing_system7_0_0/SPI_IMU_processing_system7_0_0_sim_netlist.vhdl" \

vcom -work axi_bram_ctrl_v4_1_14 -93  -incr \
"../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/02d4/hdl/axi_bram_ctrl_v4_1_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/SPI_IMU/ip/SPI_IMU_axi_bram_ctrl_0_0/sim/SPI_IMU_axi_bram_ctrl_0_0.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_blk_mem_gen_0_0/SPI_IMU_blk_mem_gen_0_0_sim_netlist.vhdl" \
"../../../bd/SPI_IMU/ip/SPI_IMU_axi_smc_2/SPI_IMU_axi_smc_2_sim_netlist.vhdl" \

vcom -work proc_sys_reset_v5_0_17 -93  -incr \
"../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/9438/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/SPI_IMU/ip/SPI_IMU_rst_ps7_0_100M_2/sim/SPI_IMU_rst_ps7_0_100M_2.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_CTRL_0_1/sim/SPI_IMU_CTRL_0_1.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_clk_divider_0_2/sim/SPI_IMU_clk_divider_0_2.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_BRAM_Writer_0_1/sim/SPI_IMU_BRAM_Writer_0_1.vhd" \

vcom -work axi_lite_ipif_v3_1_0 -93  -incr \
"../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/de33/hdl/axi_lite_ipif_v3_1_rfs.vhd" \

vcom -work interrupt_control_v3_2_0 -93  -incr \
"../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/e2ca/hdl/interrupt_control_v3_2_rfs.vhd" \

vcom -work axi_gpio_v2_0_38 -93  -incr \
"../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/6ccd/hdl/axi_gpio_v2_0_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/SPI_IMU/ip/SPI_IMU_axi_gpio_0_0/sim/SPI_IMU_axi_gpio_0_0.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_dfx_decoupler_0_1/SPI_IMU_dfx_decoupler_0_1_sim_netlist.vhdl" \
"../../../bd/SPI_IMU/sim/SPI_IMU.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

