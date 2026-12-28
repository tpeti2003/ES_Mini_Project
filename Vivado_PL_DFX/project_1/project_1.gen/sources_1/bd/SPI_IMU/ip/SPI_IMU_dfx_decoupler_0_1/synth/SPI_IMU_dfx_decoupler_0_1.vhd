-- (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
-- 
-- This file contains confidential and proprietary information
-- of AMD and is protected under U.S. and international copyright
-- and other intellectual property laws.
-- 
-- DISCLAIMER
-- This disclaimer is not a license and does not grant any
-- rights to the materials distributed herewith. Except as
-- otherwise provided in a valid license issued to you by
-- AMD, and to the maximum extent permitted by applicable
-- law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
-- WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
-- AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
-- BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
-- INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
-- (2) AMD shall not be liable (whether in contract or tort,
-- including negligence, or under any other theory of
-- liability) for any loss or damage of any kind or nature
-- related to, arising under or in connection with these
-- materials, including for any direct, or any indirect,
-- special, incidental, or consequential loss or damage
-- (including loss of data, profits, goodwill, or any type of
-- loss or damage suffered as a result of any action brought
-- by a third party) even if such damage or loss was
-- reasonably foreseeable or AMD had been advised of the
-- possibility of the same.
-- 
-- CRITICAL APPLICATIONS
-- AMD products are not designed or intended to be fail-
-- safe, or for use in any application requiring fail-safe
-- performance, such as life-support or safety devices or
-- systems, Class III medical devices, nuclear facilities,
-- applications related to the deployment of airbags, or any
-- other applications that could lead to death, personal
-- injury, or severe property or environmental damage
-- (individually and collectively, "Critical
-- Applications"). Customer assumes the sole risk and
-- liability of any use of AMD products in Critical
-- Applications, subject only to applicable laws and
-- regulations governing limitations on product liability.
-- 
-- THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
-- PART OF THIS FILE AT ALL TIMES.
-- 
-- DO NOT MODIFY THIS FILE.

-- IP VLNV: xilinx.com:ip:dfx_decoupler:1.0
-- IP Revision: 15

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY SPI_IMU_dfx_decoupler_0_1 IS
  PORT (
    s_RP_AXI_ARVALID : IN STD_LOGIC;
    rp_RP_AXI_ARVALID : OUT STD_LOGIC;
    s_RP_AXI_ARREADY : OUT STD_LOGIC;
    rp_RP_AXI_ARREADY : IN STD_LOGIC;
    s_RP_AXI_AWVALID : IN STD_LOGIC;
    rp_RP_AXI_AWVALID : OUT STD_LOGIC;
    s_RP_AXI_AWREADY : OUT STD_LOGIC;
    rp_RP_AXI_AWREADY : IN STD_LOGIC;
    s_RP_AXI_BVALID : OUT STD_LOGIC;
    rp_RP_AXI_BVALID : IN STD_LOGIC;
    s_RP_AXI_BREADY : IN STD_LOGIC;
    rp_RP_AXI_BREADY : OUT STD_LOGIC;
    s_RP_AXI_RVALID : OUT STD_LOGIC;
    rp_RP_AXI_RVALID : IN STD_LOGIC;
    s_RP_AXI_RREADY : IN STD_LOGIC;
    rp_RP_AXI_RREADY : OUT STD_LOGIC;
    s_RP_AXI_WVALID : IN STD_LOGIC;
    rp_RP_AXI_WVALID : OUT STD_LOGIC;
    s_RP_AXI_WREADY : OUT STD_LOGIC;
    rp_RP_AXI_WREADY : IN STD_LOGIC;
    s_RP_AXI_AWADDR : IN STD_LOGIC_VECTOR(30 DOWNTO 0);
    rp_RP_AXI_AWADDR : OUT STD_LOGIC_VECTOR(30 DOWNTO 0);
    s_RP_AXI_WDATA : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    rp_RP_AXI_WDATA : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    s_RP_AXI_WSTRB : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    rp_RP_AXI_WSTRB : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    s_RP_AXI_BRESP : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    rp_RP_AXI_BRESP : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    s_RP_AXI_ARADDR : IN STD_LOGIC_VECTOR(30 DOWNTO 0);
    rp_RP_AXI_ARADDR : OUT STD_LOGIC_VECTOR(30 DOWNTO 0);
    s_RP_AXI_RDATA : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    rp_RP_AXI_RDATA : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    s_RP_AXI_RRESP : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    rp_RP_AXI_RRESP : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    RP_AXI_aclk : IN STD_LOGIC;
    RP_AXI_arstn : IN STD_LOGIC;
    decouple : IN STD_LOGIC;
    decouple_status : OUT STD_LOGIC
  );
END SPI_IMU_dfx_decoupler_0_1;

ARCHITECTURE SPI_IMU_dfx_decoupler_0_1_arch OF SPI_IMU_dfx_decoupler_0_1 IS
  ATTRIBUTE DowngradeIPIdentifiedWarnings : STRING;
  ATTRIBUTE DowngradeIPIdentifiedWarnings OF SPI_IMU_dfx_decoupler_0_1_arch: ARCHITECTURE IS "yes";
  COMPONENT dfx_decoupler_SPI_IMU_dfx_decoupler_0_1 IS
    GENERIC (
      C_XDEVICEFAMILY : STRING
    );
    PORT (
      s_RP_AXI_ARVALID : IN STD_LOGIC;
      rp_RP_AXI_ARVALID : OUT STD_LOGIC;
      s_RP_AXI_ARREADY : OUT STD_LOGIC;
      rp_RP_AXI_ARREADY : IN STD_LOGIC;
      s_RP_AXI_AWVALID : IN STD_LOGIC;
      rp_RP_AXI_AWVALID : OUT STD_LOGIC;
      s_RP_AXI_AWREADY : OUT STD_LOGIC;
      rp_RP_AXI_AWREADY : IN STD_LOGIC;
      s_RP_AXI_BVALID : OUT STD_LOGIC;
      rp_RP_AXI_BVALID : IN STD_LOGIC;
      s_RP_AXI_BREADY : IN STD_LOGIC;
      rp_RP_AXI_BREADY : OUT STD_LOGIC;
      s_RP_AXI_RVALID : OUT STD_LOGIC;
      rp_RP_AXI_RVALID : IN STD_LOGIC;
      s_RP_AXI_RREADY : IN STD_LOGIC;
      rp_RP_AXI_RREADY : OUT STD_LOGIC;
      s_RP_AXI_WVALID : IN STD_LOGIC;
      rp_RP_AXI_WVALID : OUT STD_LOGIC;
      s_RP_AXI_WREADY : OUT STD_LOGIC;
      rp_RP_AXI_WREADY : IN STD_LOGIC;
      s_RP_AXI_AWADDR : IN STD_LOGIC_VECTOR(30 DOWNTO 0);
      rp_RP_AXI_AWADDR : OUT STD_LOGIC_VECTOR(30 DOWNTO 0);
      s_RP_AXI_WDATA : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
      rp_RP_AXI_WDATA : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
      s_RP_AXI_WSTRB : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
      rp_RP_AXI_WSTRB : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
      s_RP_AXI_BRESP : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
      rp_RP_AXI_BRESP : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
      s_RP_AXI_ARADDR : IN STD_LOGIC_VECTOR(30 DOWNTO 0);
      rp_RP_AXI_ARADDR : OUT STD_LOGIC_VECTOR(30 DOWNTO 0);
      s_RP_AXI_RDATA : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
      rp_RP_AXI_RDATA : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
      s_RP_AXI_RRESP : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
      rp_RP_AXI_RRESP : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
      RP_AXI_aclk : IN STD_LOGIC;
      RP_AXI_arstn : IN STD_LOGIC;
      decouple : IN STD_LOGIC;
      decouple_status : OUT STD_LOGIC
    );
  END COMPONENT dfx_decoupler_SPI_IMU_dfx_decoupler_0_1;
  ATTRIBUTE X_CORE_INFO : STRING;
  ATTRIBUTE X_CORE_INFO OF SPI_IMU_dfx_decoupler_0_1_arch: ARCHITECTURE IS "dfx_decoupler_SPI_IMU_dfx_decoupler_0_1,Vivado 2026.1";
  ATTRIBUTE CHECK_LICENSE_TYPE : STRING;
  ATTRIBUTE CHECK_LICENSE_TYPE OF SPI_IMU_dfx_decoupler_0_1_arch : ARCHITECTURE IS "SPI_IMU_dfx_decoupler_0_1,dfx_decoupler_SPI_IMU_dfx_decoupler_0_1,{}";
  ATTRIBUTE CORE_GENERATION_INFO : STRING;
  ATTRIBUTE CORE_GENERATION_INFO OF SPI_IMU_dfx_decoupler_0_1_arch: ARCHITECTURE IS "SPI_IMU_dfx_decoupler_0_1,dfx_decoupler_SPI_IMU_dfx_decoupler_0_1,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=dfx_decoupler,x_ipVersion=1.0,x_ipCoreRevision=15,x_ipLanguage=VHDL,x_ipSimLanguage=VHDL,C_XDEVICEFAMILY=zynq}";
  ATTRIBUTE X_INTERFACE_INFO : STRING;
  ATTRIBUTE X_INTERFACE_MODE : STRING;
  ATTRIBUTE X_INTERFACE_PARAMETER : STRING;
  ATTRIBUTE X_INTERFACE_INFO OF RP_AXI_aclk: SIGNAL IS "xilinx.com:signal:clock:1.0 RP_AXI_aclk_CLOCK CLK";
  ATTRIBUTE X_INTERFACE_MODE OF RP_AXI_aclk: SIGNAL IS "slave RP_AXI_aclk_CLOCK";
  ATTRIBUTE X_INTERFACE_PARAMETER OF RP_AXI_aclk: SIGNAL IS "XIL_INTERFACENAME RP_AXI_aclk_CLOCK, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, ASSOCIATED_BUSIF s_RP_AXI:rp_RP_AXI, ASSOCIATED_RESET RP_AXI_arstn, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF RP_AXI_arstn: SIGNAL IS "xilinx.com:signal:reset:1.0 RP_AXI_arstn RST";
  ATTRIBUTE X_INTERFACE_MODE OF RP_AXI_arstn: SIGNAL IS "slave RP_AXI_arstn";
  ATTRIBUTE X_INTERFACE_PARAMETER OF RP_AXI_arstn: SIGNAL IS "XIL_INTERFACENAME RP_AXI_arstn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_ARADDR: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI ARADDR";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_ARREADY: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI ARREADY";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_ARVALID: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI ARVALID";
  ATTRIBUTE X_INTERFACE_MODE OF rp_RP_AXI_ARVALID: SIGNAL IS "master rp_RP_AXI";
  ATTRIBUTE X_INTERFACE_PARAMETER OF rp_RP_AXI_ARVALID: SIGNAL IS "XIL_INTERFACENAME rp_RP_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 31, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREA" & 
"DS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, MISC.CLK_REQUIRED FALSE";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_AWADDR: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI AWADDR";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_AWREADY: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI AWREADY";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_AWVALID: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI AWVALID";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_BREADY: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI BREADY";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_BRESP: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI BRESP";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_BVALID: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI BVALID";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_RDATA: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI RDATA";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_RREADY: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI RREADY";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_RRESP: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI RRESP";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_RVALID: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI RVALID";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_WDATA: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI WDATA";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_WREADY: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI WREADY";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_WSTRB: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI WSTRB";
  ATTRIBUTE X_INTERFACE_INFO OF rp_RP_AXI_WVALID: SIGNAL IS "xilinx.com:interface:aximm:1.0 rp_RP_AXI WVALID";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_ARADDR: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI ARADDR";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_ARREADY: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI ARREADY";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_ARVALID: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI ARVALID";
  ATTRIBUTE X_INTERFACE_MODE OF s_RP_AXI_ARVALID: SIGNAL IS "slave s_RP_AXI";
  ATTRIBUTE X_INTERFACE_PARAMETER OF s_RP_AXI_ARVALID: SIGNAL IS "XIL_INTERFACENAME s_RP_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 31, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREAD" & 
"S 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, MISC.CLK_REQUIRED FALSE";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_AWADDR: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI AWADDR";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_AWREADY: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI AWREADY";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_AWVALID: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI AWVALID";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_BREADY: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI BREADY";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_BRESP: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI BRESP";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_BVALID: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI BVALID";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_RDATA: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI RDATA";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_RREADY: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI RREADY";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_RRESP: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI RRESP";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_RVALID: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI RVALID";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_WDATA: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI WDATA";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_WREADY: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI WREADY";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_WSTRB: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI WSTRB";
  ATTRIBUTE X_INTERFACE_INFO OF s_RP_AXI_WVALID: SIGNAL IS "xilinx.com:interface:aximm:1.0 s_RP_AXI WVALID";
BEGIN
  U0 : dfx_decoupler_SPI_IMU_dfx_decoupler_0_1
    GENERIC MAP (
      C_XDEVICEFAMILY => "zynq"
    )
    PORT MAP (
      s_RP_AXI_ARVALID => s_RP_AXI_ARVALID,
      rp_RP_AXI_ARVALID => rp_RP_AXI_ARVALID,
      s_RP_AXI_ARREADY => s_RP_AXI_ARREADY,
      rp_RP_AXI_ARREADY => rp_RP_AXI_ARREADY,
      s_RP_AXI_AWVALID => s_RP_AXI_AWVALID,
      rp_RP_AXI_AWVALID => rp_RP_AXI_AWVALID,
      s_RP_AXI_AWREADY => s_RP_AXI_AWREADY,
      rp_RP_AXI_AWREADY => rp_RP_AXI_AWREADY,
      s_RP_AXI_BVALID => s_RP_AXI_BVALID,
      rp_RP_AXI_BVALID => rp_RP_AXI_BVALID,
      s_RP_AXI_BREADY => s_RP_AXI_BREADY,
      rp_RP_AXI_BREADY => rp_RP_AXI_BREADY,
      s_RP_AXI_RVALID => s_RP_AXI_RVALID,
      rp_RP_AXI_RVALID => rp_RP_AXI_RVALID,
      s_RP_AXI_RREADY => s_RP_AXI_RREADY,
      rp_RP_AXI_RREADY => rp_RP_AXI_RREADY,
      s_RP_AXI_WVALID => s_RP_AXI_WVALID,
      rp_RP_AXI_WVALID => rp_RP_AXI_WVALID,
      s_RP_AXI_WREADY => s_RP_AXI_WREADY,
      rp_RP_AXI_WREADY => rp_RP_AXI_WREADY,
      s_RP_AXI_AWADDR => s_RP_AXI_AWADDR,
      rp_RP_AXI_AWADDR => rp_RP_AXI_AWADDR,
      s_RP_AXI_WDATA => s_RP_AXI_WDATA,
      rp_RP_AXI_WDATA => rp_RP_AXI_WDATA,
      s_RP_AXI_WSTRB => s_RP_AXI_WSTRB,
      rp_RP_AXI_WSTRB => rp_RP_AXI_WSTRB,
      s_RP_AXI_BRESP => s_RP_AXI_BRESP,
      rp_RP_AXI_BRESP => rp_RP_AXI_BRESP,
      s_RP_AXI_ARADDR => s_RP_AXI_ARADDR,
      rp_RP_AXI_ARADDR => rp_RP_AXI_ARADDR,
      s_RP_AXI_RDATA => s_RP_AXI_RDATA,
      rp_RP_AXI_RDATA => rp_RP_AXI_RDATA,
      s_RP_AXI_RRESP => s_RP_AXI_RRESP,
      rp_RP_AXI_RRESP => rp_RP_AXI_RRESP,
      RP_AXI_aclk => RP_AXI_aclk,
      RP_AXI_arstn => RP_AXI_arstn,
      decouple => decouple,
      decouple_status => decouple_status
    );
END SPI_IMU_dfx_decoupler_0_1_arch;
