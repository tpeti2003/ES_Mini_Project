-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Thu Dec 10 12:10:41 2026
-- Host        : tpeti-Legion-5-15AHP11 running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode funcsim
--               /home/tpeti/V_ES_Mini_Project/PL_IMU_record/PL_IMU_record.gen/sources_1/bd/SPI_IMU/ip/SPI_IMU_BRAM_Writer_0_1/SPI_IMU_BRAM_Writer_0_1_sim_netlist.vhdl
-- Design      : SPI_IMU_BRAM_Writer_0_1
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity SPI_IMU_BRAM_Writer_0_1_BRAM_Writer is
  port (
    bram_addr : out STD_LOGIC_VECTOR ( 3 downto 0 );
    bram_din : out STD_LOGIC_VECTOR ( 9 downto 0 );
    bram_we : out STD_LOGIC_VECTOR ( 0 to 0 );
    rst : in STD_LOGIC;
    reg_index : in STD_LOGIC_VECTOR ( 3 downto 0 );
    clk : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 9 downto 0 );
    data_ready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of SPI_IMU_BRAM_Writer_0_1_BRAM_Writer : entity is "BRAM_Writer";
end SPI_IMU_BRAM_Writer_0_1_BRAM_Writer;

architecture STRUCTURE of SPI_IMU_BRAM_Writer_0_1_BRAM_Writer is
  signal \bram_addr[5]_i_1_n_0\ : STD_LOGIC;
  signal \bram_we[0]_i_1_n_0\ : STD_LOGIC;
  signal data_ready_prev : STD_LOGIC;
  signal data_ready_prev_i_1_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \bram_we[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of data_ready_prev_i_1 : label is "soft_lutpair0";
begin
\bram_addr[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => data_ready,
      I1 => data_ready_prev,
      O => \bram_addr[5]_i_1_n_0\
    );
\bram_addr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => reg_index(0),
      Q => bram_addr(0),
      R => rst
    );
\bram_addr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => reg_index(1),
      Q => bram_addr(1),
      R => rst
    );
\bram_addr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => reg_index(2),
      Q => bram_addr(2),
      R => rst
    );
\bram_addr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => reg_index(3),
      Q => bram_addr(3),
      R => rst
    );
\bram_din_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => D(0),
      Q => bram_din(0),
      R => rst
    );
\bram_din_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => D(8),
      Q => bram_din(8),
      R => rst
    );
\bram_din_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => D(9),
      Q => bram_din(9),
      R => rst
    );
\bram_din_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => D(1),
      Q => bram_din(1),
      R => rst
    );
\bram_din_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => D(2),
      Q => bram_din(2),
      R => rst
    );
\bram_din_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => D(3),
      Q => bram_din(3),
      R => rst
    );
\bram_din_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => D(4),
      Q => bram_din(4),
      R => rst
    );
\bram_din_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => D(5),
      Q => bram_din(5),
      R => rst
    );
\bram_din_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => D(6),
      Q => bram_din(6),
      R => rst
    );
\bram_din_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \bram_addr[5]_i_1_n_0\,
      D => D(7),
      Q => bram_din(7),
      R => rst
    );
\bram_we[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => data_ready_prev,
      I1 => data_ready,
      I2 => rst,
      O => \bram_we[0]_i_1_n_0\
    );
\bram_we_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \bram_we[0]_i_1_n_0\,
      Q => bram_we(0),
      R => '0'
    );
data_ready_prev_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => data_ready,
      I1 => rst,
      O => data_ready_prev_i_1_n_0
    );
data_ready_prev_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => data_ready_prev_i_1_n_0,
      Q => data_ready_prev,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity SPI_IMU_BRAM_Writer_0_1 is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of SPI_IMU_BRAM_Writer_0_1 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of SPI_IMU_BRAM_Writer_0_1 : entity is "SPI_IMU_BRAM_Writer_0_1,BRAM_Writer,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of SPI_IMU_BRAM_Writer_0_1 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of SPI_IMU_BRAM_Writer_0_1 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of SPI_IMU_BRAM_Writer_0_1 : entity is "BRAM_Writer,Vivado 2026.1";
end SPI_IMU_BRAM_Writer_0_1;

architecture STRUCTURE of SPI_IMU_BRAM_Writer_0_1 is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^bram_addr\ : STD_LOGIC_VECTOR ( 5 downto 2 );
  signal \^bram_din\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \^bram_we\ : STD_LOGIC_VECTOR ( 0 to 0 );
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN SPI_IMU_clk, INSERT_VIP 0";
  attribute x_interface_info of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute x_interface_mode of rst : signal is "slave rst";
  attribute x_interface_parameter of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  bram_addr(10) <= \<const0>\;
  bram_addr(9) <= \<const0>\;
  bram_addr(8) <= \<const0>\;
  bram_addr(7) <= \<const0>\;
  bram_addr(6) <= \<const0>\;
  bram_addr(5 downto 2) <= \^bram_addr\(5 downto 2);
  bram_addr(1) <= \<const0>\;
  bram_addr(0) <= \<const0>\;
  bram_din(31) <= \<const0>\;
  bram_din(30) <= \<const0>\;
  bram_din(29) <= \<const0>\;
  bram_din(28) <= \<const0>\;
  bram_din(27) <= \<const0>\;
  bram_din(26) <= \<const0>\;
  bram_din(25) <= \<const0>\;
  bram_din(24) <= \<const0>\;
  bram_din(23) <= \<const0>\;
  bram_din(22) <= \<const0>\;
  bram_din(21) <= \<const0>\;
  bram_din(20) <= \<const0>\;
  bram_din(19) <= \<const0>\;
  bram_din(18) <= \<const0>\;
  bram_din(17 downto 16) <= \^bram_din\(17 downto 16);
  bram_din(15) <= \<const0>\;
  bram_din(14) <= \<const0>\;
  bram_din(13) <= \<const0>\;
  bram_din(12) <= \<const0>\;
  bram_din(11) <= \<const0>\;
  bram_din(10) <= \<const0>\;
  bram_din(9) <= \<const0>\;
  bram_din(8) <= \<const0>\;
  bram_din(7 downto 0) <= \^bram_din\(7 downto 0);
  bram_en <= \<const1>\;
  bram_we(3) <= \^bram_we\(0);
  bram_we(2) <= \^bram_we\(0);
  bram_we(1) <= \^bram_we\(0);
  bram_we(0) <= \^bram_we\(0);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.SPI_IMU_BRAM_Writer_0_1_BRAM_Writer
     port map (
      D(9) => en_sw,
      D(8) => btn_pen_down,
      D(7 downto 0) => data_in(7 downto 0),
      bram_addr(3 downto 0) => \^bram_addr\(5 downto 2),
      bram_din(9 downto 8) => \^bram_din\(17 downto 16),
      bram_din(7 downto 0) => \^bram_din\(7 downto 0),
      bram_we(0) => \^bram_we\(0),
      clk => clk,
      data_ready => data_ready,
      reg_index(3 downto 0) => reg_index(3 downto 0),
      rst => rst
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
end STRUCTURE;
