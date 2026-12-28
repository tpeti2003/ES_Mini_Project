set_property SRC_FILE_INFO {cfile:{/home/tpeti/V_ES_Mini_Project/Vivado_PL_DFX/project_1/project_1.srcs/constrs_1/imports/1st Assignment/PYNQ-Z2 v1.0.xdc} rfile:{../../../project_1.srcs/constrs_1/imports/1st Assignment/PYNQ-Z2 v1.0.xdc} id:1} [current_design]
set_property src_info {type:XDC file:1 line:8 export:INPUT save:INPUT read:READ} [current_design]
set_property -dict {PACKAGE_PIN H16 IOSTANDARD LVCMOS33} [get_ports clk]
set_property src_info {type:XDC file:1 line:13 export:INPUT save:INPUT read:READ} [current_design]
set_property -dict {PACKAGE_PIN M20 IOSTANDARD LVCMOS33} [get_ports en]
set_property src_info {type:XDC file:1 line:34 export:INPUT save:INPUT read:READ} [current_design]
set_property -dict {PACKAGE_PIN D19 IOSTANDARD LVCMOS33} [get_ports rst]
set_property src_info {type:XDC file:1 line:36 export:INPUT save:INPUT read:READ} [current_design]
set_property -dict {PACKAGE_PIN L20 IOSTANDARD LVCMOS33} [get_ports next_reg_switch]
set_property src_info {type:XDC file:1 line:52 export:INPUT save:INPUT read:READ} [current_design]
set_property -dict {PACKAGE_PIN W14 IOSTANDARD LVCMOS33} [get_ports CS]
set_property src_info {type:XDC file:1 line:53 export:INPUT save:INPUT read:READ} [current_design]
set_property -dict {PACKAGE_PIN Y14 IOSTANDARD LVCMOS33} [get_ports MISO]
set_property src_info {type:XDC file:1 line:54 export:INPUT save:INPUT read:READ} [current_design]
set_property -dict {PACKAGE_PIN T11 IOSTANDARD LVCMOS33} [get_ports MOSI]
set_property src_info {type:XDC file:1 line:55 export:INPUT save:INPUT read:READ} [current_design]
set_property -dict {PACKAGE_PIN T10 IOSTANDARD LVCMOS33} [get_ports SCLK]
set_property src_info {type:XDC file:1 line:204 export:INPUT save:INPUT read:READ} [current_design]
create_pblock pblock_rm_cnn_0
add_cells_to_pblock [get_pblocks pblock_rm_cnn_0] [get_cells -quiet [list SPI_IMU_i/rm_cnn_0]]
resize_pblock [get_pblocks pblock_rm_cnn_0] -add {SLICE_X54Y0:SLICE_X111Y149 \
                                                  DSP48_X3Y0:DSP48_X4Y59 \
                                                  RAMB18_X4Y0:RAMB18_X5Y59 \
                                                  RAMB36_X4Y0:RAMB36_X5Y29 \
}
set_property RESET_AFTER_RECONFIG true [get_pblocks pblock_rm_cnn_0]
set_property SNAPPING_MODE ON [get_pblocks pblock_rm_cnn_0]
