-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Tue Dec 15 12:06:33 2026
-- Host        : tpeti-Legion-5-15AHP11 running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ SPI_IMU_dfx_decoupler_0_1_stub.vhdl
-- Design      : SPI_IMU_dfx_decoupler_0_1
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    s_RP_AXI_ARVALID : in STD_LOGIC;
    rp_RP_AXI_ARVALID : out STD_LOGIC;
    s_RP_AXI_ARREADY : out STD_LOGIC;
    rp_RP_AXI_ARREADY : in STD_LOGIC;
    s_RP_AXI_AWVALID : in STD_LOGIC;
    rp_RP_AXI_AWVALID : out STD_LOGIC;
    s_RP_AXI_AWREADY : out STD_LOGIC;
    rp_RP_AXI_AWREADY : in STD_LOGIC;
    s_RP_AXI_BVALID : out STD_LOGIC;
    rp_RP_AXI_BVALID : in STD_LOGIC;
    s_RP_AXI_BREADY : in STD_LOGIC;
    rp_RP_AXI_BREADY : out STD_LOGIC;
    s_RP_AXI_RVALID : out STD_LOGIC;
    rp_RP_AXI_RVALID : in STD_LOGIC;
    s_RP_AXI_RREADY : in STD_LOGIC;
    rp_RP_AXI_RREADY : out STD_LOGIC;
    s_RP_AXI_WVALID : in STD_LOGIC;
    rp_RP_AXI_WVALID : out STD_LOGIC;
    s_RP_AXI_WREADY : out STD_LOGIC;
    rp_RP_AXI_WREADY : in STD_LOGIC;
    s_RP_AXI_AWADDR : in STD_LOGIC_VECTOR ( 30 downto 0 );
    rp_RP_AXI_AWADDR : out STD_LOGIC_VECTOR ( 30 downto 0 );
    s_RP_AXI_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    rp_RP_AXI_WDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_RP_AXI_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    rp_RP_AXI_WSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    s_RP_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    rp_RP_AXI_BRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_RP_AXI_ARADDR : in STD_LOGIC_VECTOR ( 30 downto 0 );
    rp_RP_AXI_ARADDR : out STD_LOGIC_VECTOR ( 30 downto 0 );
    s_RP_AXI_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rp_RP_AXI_RDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_RP_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    rp_RP_AXI_RRESP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    RP_AXI_aclk : in STD_LOGIC;
    RP_AXI_arstn : in STD_LOGIC;
    decouple : in STD_LOGIC;
    decouple_status : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "SPI_IMU_dfx_decoupler_0_1,dfx_decoupler_SPI_IMU_dfx_decoupler_0_1,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "SPI_IMU_dfx_decoupler_0_1,dfx_decoupler_SPI_IMU_dfx_decoupler_0_1,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=dfx_decoupler,x_ipVersion=1.0,x_ipCoreRevision=15,x_ipLanguage=VHDL,x_ipSimLanguage=VHDL,C_XDEVICEFAMILY=zynq}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "s_RP_AXI_ARVALID,rp_RP_AXI_ARVALID,s_RP_AXI_ARREADY,rp_RP_AXI_ARREADY,s_RP_AXI_AWVALID,rp_RP_AXI_AWVALID,s_RP_AXI_AWREADY,rp_RP_AXI_AWREADY,s_RP_AXI_BVALID,rp_RP_AXI_BVALID,s_RP_AXI_BREADY,rp_RP_AXI_BREADY,s_RP_AXI_RVALID,rp_RP_AXI_RVALID,s_RP_AXI_RREADY,rp_RP_AXI_RREADY,s_RP_AXI_WVALID,rp_RP_AXI_WVALID,s_RP_AXI_WREADY,rp_RP_AXI_WREADY,s_RP_AXI_AWADDR[30:0],rp_RP_AXI_AWADDR[30:0],s_RP_AXI_WDATA[31:0],rp_RP_AXI_WDATA[31:0],s_RP_AXI_WSTRB[3:0],rp_RP_AXI_WSTRB[3:0],s_RP_AXI_BRESP[1:0],rp_RP_AXI_BRESP[1:0],s_RP_AXI_ARADDR[30:0],rp_RP_AXI_ARADDR[30:0],s_RP_AXI_RDATA[31:0],rp_RP_AXI_RDATA[31:0],s_RP_AXI_RRESP[1:0],rp_RP_AXI_RRESP[1:0],RP_AXI_aclk,RP_AXI_arstn,decouple,decouple_status";
  attribute x_interface_info : string;
  attribute x_interface_info of s_RP_AXI_ARVALID : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI ARVALID";
  attribute x_interface_mode : string;
  attribute x_interface_mode of s_RP_AXI_ARVALID : signal is "slave s_RP_AXI";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of s_RP_AXI_ARVALID : signal is "XIL_INTERFACENAME s_RP_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 31, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, MISC.CLK_REQUIRED FALSE";
  attribute x_interface_info of rp_RP_AXI_ARVALID : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI ARVALID";
  attribute x_interface_mode of rp_RP_AXI_ARVALID : signal is "master rp_RP_AXI";
  attribute x_interface_parameter of rp_RP_AXI_ARVALID : signal is "XIL_INTERFACENAME rp_RP_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 31, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, MISC.CLK_REQUIRED FALSE";
  attribute x_interface_info of s_RP_AXI_ARREADY : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI ARREADY";
  attribute x_interface_info of rp_RP_AXI_ARREADY : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI ARREADY";
  attribute x_interface_info of s_RP_AXI_AWVALID : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI AWVALID";
  attribute x_interface_info of rp_RP_AXI_AWVALID : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI AWVALID";
  attribute x_interface_info of s_RP_AXI_AWREADY : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI AWREADY";
  attribute x_interface_info of rp_RP_AXI_AWREADY : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI AWREADY";
  attribute x_interface_info of s_RP_AXI_BVALID : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI BVALID";
  attribute x_interface_info of rp_RP_AXI_BVALID : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI BVALID";
  attribute x_interface_info of s_RP_AXI_BREADY : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI BREADY";
  attribute x_interface_info of rp_RP_AXI_BREADY : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI BREADY";
  attribute x_interface_info of s_RP_AXI_RVALID : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI RVALID";
  attribute x_interface_info of rp_RP_AXI_RVALID : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI RVALID";
  attribute x_interface_info of s_RP_AXI_RREADY : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI RREADY";
  attribute x_interface_info of rp_RP_AXI_RREADY : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI RREADY";
  attribute x_interface_info of s_RP_AXI_WVALID : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI WVALID";
  attribute x_interface_info of rp_RP_AXI_WVALID : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI WVALID";
  attribute x_interface_info of s_RP_AXI_WREADY : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI WREADY";
  attribute x_interface_info of rp_RP_AXI_WREADY : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI WREADY";
  attribute x_interface_info of s_RP_AXI_AWADDR : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI AWADDR";
  attribute x_interface_info of rp_RP_AXI_AWADDR : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI AWADDR";
  attribute x_interface_info of s_RP_AXI_WDATA : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI WDATA";
  attribute x_interface_info of rp_RP_AXI_WDATA : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI WDATA";
  attribute x_interface_info of s_RP_AXI_WSTRB : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI WSTRB";
  attribute x_interface_info of rp_RP_AXI_WSTRB : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI WSTRB";
  attribute x_interface_info of s_RP_AXI_BRESP : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI BRESP";
  attribute x_interface_info of rp_RP_AXI_BRESP : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI BRESP";
  attribute x_interface_info of s_RP_AXI_ARADDR : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI ARADDR";
  attribute x_interface_info of rp_RP_AXI_ARADDR : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI ARADDR";
  attribute x_interface_info of s_RP_AXI_RDATA : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI RDATA";
  attribute x_interface_info of rp_RP_AXI_RDATA : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI RDATA";
  attribute x_interface_info of s_RP_AXI_RRESP : signal is "xilinx.com:interface:aximm:1.0 s_RP_AXI RRESP";
  attribute x_interface_info of rp_RP_AXI_RRESP : signal is "xilinx.com:interface:aximm:1.0 rp_RP_AXI RRESP";
  attribute x_interface_info of RP_AXI_aclk : signal is "xilinx.com:signal:clock:1.0 RP_AXI_aclk_CLOCK CLK";
  attribute x_interface_mode of RP_AXI_aclk : signal is "slave RP_AXI_aclk_CLOCK";
  attribute x_interface_parameter of RP_AXI_aclk : signal is "XIL_INTERFACENAME RP_AXI_aclk_CLOCK, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, ASSOCIATED_BUSIF s_RP_AXI:rp_RP_AXI, ASSOCIATED_RESET RP_AXI_arstn, INSERT_VIP 0";
  attribute x_interface_info of RP_AXI_arstn : signal is "xilinx.com:signal:reset:1.0 RP_AXI_arstn RST";
  attribute x_interface_mode of RP_AXI_arstn : signal is "slave RP_AXI_arstn";
  attribute x_interface_parameter of RP_AXI_arstn : signal is "XIL_INTERFACENAME RP_AXI_arstn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_core_info : string;
  attribute x_core_info of stub : architecture is "dfx_decoupler_SPI_IMU_dfx_decoupler_0_1,Vivado 2026.1";
begin
end;
