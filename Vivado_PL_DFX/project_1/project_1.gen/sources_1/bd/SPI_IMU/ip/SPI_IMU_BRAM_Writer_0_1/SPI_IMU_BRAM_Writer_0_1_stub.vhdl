-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Thu Dec 10 12:10:41 2026
-- Host        : tpeti-Legion-5-15AHP11 running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode synth_stub
--               /home/tpeti/V_ES_Mini_Project/PL_IMU_record/PL_IMU_record.gen/sources_1/bd/SPI_IMU/ip/SPI_IMU_BRAM_Writer_0_1/SPI_IMU_BRAM_Writer_0_1_stub.vhdl
-- Design      : SPI_IMU_BRAM_Writer_0_1
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SPI_IMU_BRAM_Writer_0_1 is
  Port ( 
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    data_in : in STD_LOGIC_VECTOR ( 7 downto 0 );
    data_ready : in STD_LOGIC;
    reg_index : in STD_LOGIC_VECTOR ( 3 downto 0 );
    btn_pen_down : in STD_LOGIC;
    en_sw : in STD_LOGIC;
    bram_addr : out STD_LOGIC_VECTOR ( 10 downto 0 );
    bram_din : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_we : out STD_LOGIC_VECTOR ( 3 downto 0 );
    bram_en : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of SPI_IMU_BRAM_Writer_0_1 : entity is "SPI_IMU_BRAM_Writer_0_1,BRAM_Writer,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of SPI_IMU_BRAM_Writer_0_1 : entity is "SPI_IMU_BRAM_Writer_0_1,BRAM_Writer,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=BRAM_Writer,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=VHDL}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of SPI_IMU_BRAM_Writer_0_1 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of SPI_IMU_BRAM_Writer_0_1 : entity is "module_ref";
end SPI_IMU_BRAM_Writer_0_1;

architecture stub of SPI_IMU_BRAM_Writer_0_1 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk,rst,data_in[7:0],data_ready,reg_index[3:0],btn_pen_down,en_sw,bram_addr[10:0],bram_din[31:0],bram_we[3:0],bram_en";
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN SPI_IMU_clk, INSERT_VIP 0";
  attribute x_interface_info of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute x_interface_mode of rst : signal is "slave rst";
  attribute x_interface_parameter of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_core_info : string;
  attribute x_core_info of stub : architecture is "BRAM_Writer,Vivado 2026.1";
begin
end;
