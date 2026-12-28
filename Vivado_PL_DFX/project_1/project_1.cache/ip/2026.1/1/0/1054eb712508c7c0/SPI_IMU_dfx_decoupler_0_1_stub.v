// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Tue Dec 15 12:06:33 2026
// Host        : tpeti-Legion-5-15AHP11 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ SPI_IMU_dfx_decoupler_0_1_stub.v
// Design      : SPI_IMU_dfx_decoupler_0_1
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "SPI_IMU_dfx_decoupler_0_1,dfx_decoupler_SPI_IMU_dfx_decoupler_0_1,{}" *) (* core_generation_info = "SPI_IMU_dfx_decoupler_0_1,dfx_decoupler_SPI_IMU_dfx_decoupler_0_1,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=dfx_decoupler,x_ipVersion=1.0,x_ipCoreRevision=15,x_ipLanguage=VHDL,x_ipSimLanguage=VHDL,C_XDEVICEFAMILY=zynq}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "dfx_decoupler_SPI_IMU_dfx_decoupler_0_1,Vivado 2026.1" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(s_RP_AXI_ARVALID, rp_RP_AXI_ARVALID, 
  s_RP_AXI_ARREADY, rp_RP_AXI_ARREADY, s_RP_AXI_AWVALID, rp_RP_AXI_AWVALID, 
  s_RP_AXI_AWREADY, rp_RP_AXI_AWREADY, s_RP_AXI_BVALID, rp_RP_AXI_BVALID, s_RP_AXI_BREADY, 
  rp_RP_AXI_BREADY, s_RP_AXI_RVALID, rp_RP_AXI_RVALID, s_RP_AXI_RREADY, rp_RP_AXI_RREADY, 
  s_RP_AXI_WVALID, rp_RP_AXI_WVALID, s_RP_AXI_WREADY, rp_RP_AXI_WREADY, s_RP_AXI_AWADDR, 
  rp_RP_AXI_AWADDR, s_RP_AXI_WDATA, rp_RP_AXI_WDATA, s_RP_AXI_WSTRB, rp_RP_AXI_WSTRB, 
  s_RP_AXI_BRESP, rp_RP_AXI_BRESP, s_RP_AXI_ARADDR, rp_RP_AXI_ARADDR, s_RP_AXI_RDATA, 
  rp_RP_AXI_RDATA, s_RP_AXI_RRESP, rp_RP_AXI_RRESP, RP_AXI_aclk, RP_AXI_arstn, decouple, 
  decouple_status)
/* synthesis syn_black_box black_box_pad_pin="s_RP_AXI_ARVALID,rp_RP_AXI_ARVALID,s_RP_AXI_ARREADY,rp_RP_AXI_ARREADY,s_RP_AXI_AWVALID,rp_RP_AXI_AWVALID,s_RP_AXI_AWREADY,rp_RP_AXI_AWREADY,s_RP_AXI_BVALID,rp_RP_AXI_BVALID,s_RP_AXI_BREADY,rp_RP_AXI_BREADY,s_RP_AXI_RVALID,rp_RP_AXI_RVALID,s_RP_AXI_RREADY,rp_RP_AXI_RREADY,s_RP_AXI_WVALID,rp_RP_AXI_WVALID,s_RP_AXI_WREADY,rp_RP_AXI_WREADY,s_RP_AXI_AWADDR[30:0],rp_RP_AXI_AWADDR[30:0],s_RP_AXI_WDATA[31:0],rp_RP_AXI_WDATA[31:0],s_RP_AXI_WSTRB[3:0],rp_RP_AXI_WSTRB[3:0],s_RP_AXI_BRESP[1:0],rp_RP_AXI_BRESP[1:0],s_RP_AXI_ARADDR[30:0],rp_RP_AXI_ARADDR[30:0],s_RP_AXI_RDATA[31:0],rp_RP_AXI_RDATA[31:0],s_RP_AXI_RRESP[1:0],rp_RP_AXI_RRESP[1:0],RP_AXI_aclk,RP_AXI_arstn,decouple,decouple_status" */;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI ARVALID" *) (* x_interface_mode = "slave s_RP_AXI" *) (* x_interface_parameter = "XIL_INTERFACENAME s_RP_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 31, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, MISC.CLK_REQUIRED FALSE" *) input s_RP_AXI_ARVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI ARVALID" *) (* x_interface_mode = "master rp_RP_AXI" *) (* x_interface_parameter = "XIL_INTERFACENAME rp_RP_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 31, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, MISC.CLK_REQUIRED FALSE" *) output rp_RP_AXI_ARVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI ARREADY" *) output s_RP_AXI_ARREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI ARREADY" *) input rp_RP_AXI_ARREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI AWVALID" *) input s_RP_AXI_AWVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI AWVALID" *) output rp_RP_AXI_AWVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI AWREADY" *) output s_RP_AXI_AWREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI AWREADY" *) input rp_RP_AXI_AWREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI BVALID" *) output s_RP_AXI_BVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI BVALID" *) input rp_RP_AXI_BVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI BREADY" *) input s_RP_AXI_BREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI BREADY" *) output rp_RP_AXI_BREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI RVALID" *) output s_RP_AXI_RVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI RVALID" *) input rp_RP_AXI_RVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI RREADY" *) input s_RP_AXI_RREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI RREADY" *) output rp_RP_AXI_RREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI WVALID" *) input s_RP_AXI_WVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI WVALID" *) output rp_RP_AXI_WVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI WREADY" *) output s_RP_AXI_WREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI WREADY" *) input rp_RP_AXI_WREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI AWADDR" *) input [30:0]s_RP_AXI_AWADDR;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI AWADDR" *) output [30:0]rp_RP_AXI_AWADDR;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI WDATA" *) input [31:0]s_RP_AXI_WDATA;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI WDATA" *) output [31:0]rp_RP_AXI_WDATA;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI WSTRB" *) input [3:0]s_RP_AXI_WSTRB;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI WSTRB" *) output [3:0]rp_RP_AXI_WSTRB;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI BRESP" *) output [1:0]s_RP_AXI_BRESP;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI BRESP" *) input [1:0]rp_RP_AXI_BRESP;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI ARADDR" *) input [30:0]s_RP_AXI_ARADDR;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI ARADDR" *) output [30:0]rp_RP_AXI_ARADDR;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI RDATA" *) output [31:0]s_RP_AXI_RDATA;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI RDATA" *) input [31:0]rp_RP_AXI_RDATA;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI RRESP" *) output [1:0]s_RP_AXI_RRESP;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI RRESP" *) input [1:0]rp_RP_AXI_RRESP;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 RP_AXI_aclk_CLOCK CLK" *) (* x_interface_mode = "slave RP_AXI_aclk_CLOCK" *) (* x_interface_parameter = "XIL_INTERFACENAME RP_AXI_aclk_CLOCK, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, ASSOCIATED_BUSIF s_RP_AXI:rp_RP_AXI, ASSOCIATED_RESET RP_AXI_arstn, INSERT_VIP 0" *) input RP_AXI_aclk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 RP_AXI_arstn RST" *) (* x_interface_mode = "slave RP_AXI_arstn" *) (* x_interface_parameter = "XIL_INTERFACENAME RP_AXI_arstn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input RP_AXI_arstn;
  input decouple;
  output decouple_status;
endmodule
