vlib questa_lib/work
vlib questa_lib/msim

vlib questa_lib/msim/xilinx_vip
vlib questa_lib/msim/xpm
vlib questa_lib/msim/xil_defaultlib
vlib questa_lib/msim/axi_bram_ctrl_v4_1_14
vlib questa_lib/msim/proc_sys_reset_v5_0_17
vlib questa_lib/msim/axi_lite_ipif_v3_1_0
vlib questa_lib/msim/interrupt_control_v3_2_0
vlib questa_lib/msim/axi_gpio_v2_0_38

vmap xilinx_vip questa_lib/msim/xilinx_vip
vmap xpm questa_lib/msim/xpm
vmap xil_defaultlib questa_lib/msim/xil_defaultlib
vmap axi_bram_ctrl_v4_1_14 questa_lib/msim/axi_bram_ctrl_v4_1_14
vmap proc_sys_reset_v5_0_17 questa_lib/msim/proc_sys_reset_v5_0_17
vmap axi_lite_ipif_v3_1_0 questa_lib/msim/axi_lite_ipif_v3_1_0
vmap interrupt_control_v3_2_0 questa_lib/msim/interrupt_control_v3_2_0
vmap axi_gpio_v2_0_38 questa_lib/msim/axi_gpio_v2_0_38

vlog -work xilinx_vip -64 -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L xilinx_vip "+incdir+/tools/2026.1/data/xilinx_vip/include" \
"/tools/2026.1/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/axi_vip_if.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/clk_vip_if.sv" \
"/tools/2026.1/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm -64 -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L xilinx_vip "+incdir+../../../../../../../../../tools/2026.1/data/rsb/busdef" "+incdir+../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/ec67/hdl" "+incdir+../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/df05/hdl" "+incdir+../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/f0b6/hdl/verilog" "+incdir+../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/00fe/hdl/verilog" "+incdir+../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/434f/hdl" "+incdir+/tools/2026.1/data/xilinx_vip/include" \
"/tools/2026.1/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/tools/2026.1/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"/tools/2026.1/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -64 -93  \
"/tools/2026.1/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../../bd/SPI_IMU/ip/SPI_IMU_Addr_Counter_0_0/sim/SPI_IMU_Addr_Counter_0_0.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_Addr_ctrl_0_1/sim/SPI_IMU_Addr_ctrl_0_1.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_processing_system7_0_0/SPI_IMU_processing_system7_0_0_sim_netlist.vhdl" \

vcom -work axi_bram_ctrl_v4_1_14 -64 -93  \
"../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/02d4/hdl/axi_bram_ctrl_v4_1_rfs.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../../bd/SPI_IMU/ip/SPI_IMU_axi_bram_ctrl_0_0/sim/SPI_IMU_axi_bram_ctrl_0_0.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_blk_mem_gen_0_0/SPI_IMU_blk_mem_gen_0_0_sim_netlist.vhdl" \
"../../../bd/SPI_IMU/ip/SPI_IMU_axi_smc_2/SPI_IMU_axi_smc_2_sim_netlist.vhdl" \

vcom -work proc_sys_reset_v5_0_17 -64 -93  \
"../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/9438/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../../bd/SPI_IMU/ip/SPI_IMU_rst_ps7_0_100M_2/sim/SPI_IMU_rst_ps7_0_100M_2.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_CTRL_0_1/sim/SPI_IMU_CTRL_0_1.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_clk_divider_0_2/sim/SPI_IMU_clk_divider_0_2.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_BRAM_Writer_0_1/sim/SPI_IMU_BRAM_Writer_0_1.vhd" \

vcom -work axi_lite_ipif_v3_1_0 -64 -93  \
"../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/de33/hdl/axi_lite_ipif_v3_1_rfs.vhd" \

vcom -work interrupt_control_v3_2_0 -64 -93  \
"../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/e2ca/hdl/interrupt_control_v3_2_rfs.vhd" \

vcom -work axi_gpio_v2_0_38 -64 -93  \
"../../../../project_1.gen/sources_1/bd/SPI_IMU/ipshared/6ccd/hdl/axi_gpio_v2_0_rfs.vhd" \

vcom -work xil_defaultlib -64 -93  \
"../../../bd/SPI_IMU/ip/SPI_IMU_axi_gpio_0_0/sim/SPI_IMU_axi_gpio_0_0.vhd" \
"../../../bd/SPI_IMU/ip/SPI_IMU_dfx_decoupler_0_1/SPI_IMU_dfx_decoupler_0_1_sim_netlist.vhdl" \
"../../../bd/SPI_IMU/sim/SPI_IMU.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

