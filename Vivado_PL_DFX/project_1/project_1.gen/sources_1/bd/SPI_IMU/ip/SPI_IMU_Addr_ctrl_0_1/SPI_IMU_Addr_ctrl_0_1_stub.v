// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Wed Dec  9 15:38:33 2026
// Host        : tpeti-Legion-5-15AHP11 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode synth_stub
//               /home/tpeti/V_ES_Mini_Project/PL_IMU_record/PL_IMU_record.gen/sources_1/bd/SPI_IMU/ip/SPI_IMU_Addr_ctrl_0_1/SPI_IMU_Addr_ctrl_0_1_stub.v
// Design      : SPI_IMU_Addr_ctrl_0_1
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "SPI_IMU_Addr_ctrl_0_1,Addr_ctrl,{}" *) (* core_generation_info = "SPI_IMU_Addr_ctrl_0_1,Addr_ctrl,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=Addr_ctrl,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=VHDL}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "Addr_ctrl,Vivado 2026.1" *) 
module SPI_IMU_Addr_ctrl_0_1(clk, addr, dout)
/* synthesis syn_black_box black_box_pad_pin="addr[3:0],dout[7:0]" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  input [3:0]addr;
  output [7:0]dout;
endmodule
