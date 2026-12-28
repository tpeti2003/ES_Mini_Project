// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Thu Dec 10 12:10:41 2026
// Host        : tpeti-Legion-5-15AHP11 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode synth_stub
//               /home/tpeti/V_ES_Mini_Project/PL_IMU_record/PL_IMU_record.gen/sources_1/bd/SPI_IMU/ip/SPI_IMU_BRAM_Writer_0_1/SPI_IMU_BRAM_Writer_0_1_stub.v
// Design      : SPI_IMU_BRAM_Writer_0_1
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "SPI_IMU_BRAM_Writer_0_1,BRAM_Writer,{}" *) (* core_generation_info = "SPI_IMU_BRAM_Writer_0_1,BRAM_Writer,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=BRAM_Writer,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=VHDL}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "BRAM_Writer,Vivado 2026.1" *) 
module SPI_IMU_BRAM_Writer_0_1(clk, rst, data_in, data_ready, reg_index, 
  btn_pen_down, en_sw, bram_addr, bram_din, bram_we, bram_en)
/* synthesis syn_black_box black_box_pad_pin="rst,data_in[7:0],data_ready,reg_index[3:0],btn_pen_down,en_sw,bram_addr[10:0],bram_din[31:0],bram_we[3:0],bram_en" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN SPI_IMU_clk, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
  input [7:0]data_in;
  input data_ready;
  input [3:0]reg_index;
  input btn_pen_down;
  input en_sw;
  output [10:0]bram_addr;
  output [31:0]bram_din;
  output [3:0]bram_we;
  output bram_en;
endmodule
