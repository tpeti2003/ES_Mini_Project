// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Tue Dec 15 16:25:45 2026
// Host        : tpeti-Legion-5-15AHP11 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode synth_stub
//               /home/tpeti/V_ES_Mini_Project/Vivado_PL_DFX/project_1/project_1.gen/sources_1/bd/SPI_IMU/bd/rm_snn_inst_0/rm_snn_inst_0_stub.v
// Design      : rm_snn_inst_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* core_generation_info = "rm_snn_inst_0,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=rm_snn_inst_0,x_ipVersion=1.00.a,x_ipLanguage=VHDL}" *) (* hw_handoff = "rm_snn_inst_0.hwdef" *) 
module rm_snn_inst_0(S_AXI_CTRL_araddr, S_AXI_CTRL_arready, 
  S_AXI_CTRL_arvalid, S_AXI_CTRL_awaddr, S_AXI_CTRL_awready, S_AXI_CTRL_awvalid, 
  S_AXI_CTRL_bready, S_AXI_CTRL_bresp, S_AXI_CTRL_bvalid, S_AXI_CTRL_rdata, 
  S_AXI_CTRL_rready, S_AXI_CTRL_rresp, S_AXI_CTRL_rvalid, S_AXI_CTRL_wdata, 
  S_AXI_CTRL_wready, S_AXI_CTRL_wstrb, S_AXI_CTRL_wvalid, ap_clk, ap_rst_n)
/* synthesis syn_black_box black_box_pad_pin="S_AXI_CTRL_araddr[10:0],S_AXI_CTRL_arready,S_AXI_CTRL_arvalid,S_AXI_CTRL_awaddr[10:0],S_AXI_CTRL_awready,S_AXI_CTRL_awvalid,S_AXI_CTRL_bready,S_AXI_CTRL_bresp[1:0],S_AXI_CTRL_bvalid,S_AXI_CTRL_rdata[31:0],S_AXI_CTRL_rready,S_AXI_CTRL_rresp[1:0],S_AXI_CTRL_rvalid,S_AXI_CTRL_wdata[31:0],S_AXI_CTRL_wready,S_AXI_CTRL_wstrb[3:0],S_AXI_CTRL_wvalid,ap_clk,ap_rst_n" */;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL ARADDR" *) (* x_interface_mode = "Slave" *) (* x_interface_parameter = "XIL_INTERFACENAME S_AXI_CTRL, ADDR_WIDTH 31, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, DATA_WIDTH 32, FREQ_HZ 90909088, HAS_BRESP 1, HAS_BURST 0, HAS_CACHE 0, HAS_LOCK 0, HAS_PROT 0, HAS_QOS 0, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 0, INSERT_VIP 0, MAX_BURST_LENGTH 1, NUM_READ_OUTSTANDING 1, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 1, NUM_WRITE_THREADS 1, PHASE 0.0, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 0, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) input [10:0]S_AXI_CTRL_araddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL ARREADY" *) output S_AXI_CTRL_arready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL ARVALID" *) input S_AXI_CTRL_arvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL AWADDR" *) input [10:0]S_AXI_CTRL_awaddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL AWREADY" *) output S_AXI_CTRL_awready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL AWVALID" *) input S_AXI_CTRL_awvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL BREADY" *) input S_AXI_CTRL_bready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL BRESP" *) output [1:0]S_AXI_CTRL_bresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL BVALID" *) output S_AXI_CTRL_bvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL RDATA" *) output [31:0]S_AXI_CTRL_rdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL RREADY" *) input S_AXI_CTRL_rready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL RRESP" *) output [1:0]S_AXI_CTRL_rresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL RVALID" *) output S_AXI_CTRL_rvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL WDATA" *) input [31:0]S_AXI_CTRL_wdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL WREADY" *) output S_AXI_CTRL_wready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL WSTRB" *) input [3:0]S_AXI_CTRL_wstrb;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S_AXI_CTRL WVALID" *) input S_AXI_CTRL_wvalid;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 CLK.AP_CLK CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME CLK.AP_CLK, ASSOCIATED_BUSIF S_AXI_CTRL, ASSOCIATED_RESET ap_rst_n, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, FREQ_HZ 90909088, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input ap_clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 RST.AP_RST_N RST" *) (* x_interface_parameter = "XIL_INTERFACENAME RST.AP_RST_N, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input ap_rst_n;
endmodule
