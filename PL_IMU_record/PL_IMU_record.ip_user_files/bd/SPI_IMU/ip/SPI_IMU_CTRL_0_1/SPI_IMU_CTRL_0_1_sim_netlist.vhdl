-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Thu Dec 10 11:46:55 2026
-- Host        : tpeti-Legion-5-15AHP11 running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode funcsim
--               /home/tpeti/V_ES_Mini_Project/PL_IMU_record/PL_IMU_record.gen/sources_1/bd/SPI_IMU/ip/SPI_IMU_CTRL_0_1/SPI_IMU_CTRL_0_1_sim_netlist.vhdl
-- Design      : SPI_IMU_CTRL_0_1
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity SPI_IMU_CTRL_0_1_CTRL is
  port (
    data_ready : out STD_LOGIC;
    cs : out STD_LOGIC;
    SCLK : out STD_LOGIC;
    MOSI : out STD_LOGIC;
    data1 : out STD_LOGIC_VECTOR ( 7 downto 0 );
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    addr1 : in STD_LOGIC_VECTOR ( 6 downto 0 );
    MISO : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of SPI_IMU_CTRL_0_1_CTRL : entity is "CTRL";
end SPI_IMU_CTRL_0_1_CTRL;

architecture STRUCTURE of SPI_IMU_CTRL_0_1_CTRL is
  signal \FSM_onehot_current_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[10]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[11]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[12]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[3]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[4]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[5]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[6]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[7]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[8]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state[9]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[0]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[10]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[11]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[13]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[2]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[3]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[4]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[5]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[6]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[7]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[8]\ : STD_LOGIC;
  signal \FSM_onehot_current_state_reg_n_0_[9]\ : STD_LOGIC;
  signal SCLK_INST_0_i_1_n_0 : STD_LOGIC;
  signal addr_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \addr_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[2]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[6]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal addr_reg_conf0 : STD_LOGIC;
  signal \addr_reg_conf[15]_i_1_n_0\ : STD_LOGIC;
  signal \addr_reg_conf__0\ : STD_LOGIC_VECTOR ( 12 downto 6 );
  signal conf_flag : STD_LOGIC;
  signal conf_flag_i_1_n_0 : STD_LOGIC;
  signal \count[0]_i_1_n_0\ : STD_LOGIC;
  signal \count[1]_i_1_n_0\ : STD_LOGIC;
  signal \count[2]_i_1_n_0\ : STD_LOGIC;
  signal \count[2]_i_2_n_0\ : STD_LOGIC;
  signal count_conf : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \count_conf[0]_i_1_n_0\ : STD_LOGIC;
  signal \count_conf[1]_i_1_n_0\ : STD_LOGIC;
  signal \count_conf[1]_i_2_n_0\ : STD_LOGIC;
  signal \count_conf[2]_i_1_n_0\ : STD_LOGIC;
  signal \count_conf[3]_i_2_n_0\ : STD_LOGIC;
  signal \count_conf[3]_i_3_n_0\ : STD_LOGIC;
  signal \count_conf_reg_n_0_[0]\ : STD_LOGIC;
  signal \count_conf_reg_n_0_[1]\ : STD_LOGIC;
  signal \count_conf_reg_n_0_[2]\ : STD_LOGIC;
  signal \count_conf_reg_n_0_[3]\ : STD_LOGIC;
  signal \count_reg_n_0_[0]\ : STD_LOGIC;
  signal \count_reg_n_0_[1]\ : STD_LOGIC;
  signal \count_reg_n_0_[2]\ : STD_LOGIC;
  signal \^data_ready\ : STD_LOGIC;
  signal data_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \data_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \data_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \data_reg[2]_i_1_n_0\ : STD_LOGIC;
  signal \data_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \data_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \data_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \data_reg[6]_i_1_n_0\ : STD_LOGIC;
  signal \data_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal \data_reg_reg_n_0_[7]\ : STD_LOGIC;
  signal in10 : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal in11 : STD_LOGIC_VECTOR ( 15 downto 3 );
  signal in13 : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal p_0_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_onehot_current_state[11]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \FSM_onehot_current_state[12]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \FSM_onehot_current_state[8]_i_1\ : label is "soft_lutpair9";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[0]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[10]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[11]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[12]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[13]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[1]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[2]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[3]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[4]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[5]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[6]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[7]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[8]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_current_state_reg[9]\ : label is "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000";
  attribute SOFT_HLUTNM of \addr_reg[0]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \addr_reg[7]_i_2\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \addr_reg_conf[6]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \count[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \count[2]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \count_conf[1]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \count_conf[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \count_conf[3]_i_2\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of cs_INST_0 : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \data1[0]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \data1[1]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \data1[2]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \data1[3]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \data1[4]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \data1[5]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \data1[6]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \data1[7]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \data_reg[0]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \data_reg[1]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \data_reg[2]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \data_reg[3]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \data_reg[4]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \data_reg[5]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \data_reg[6]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \data_reg[7]_i_2\ : label is "soft_lutpair10";
begin
  data_ready <= \^data_ready\;
\FSM_onehot_current_state[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[13]\,
      I1 => \count_conf_reg_n_0_[3]\,
      I2 => \count_conf_reg_n_0_[0]\,
      I3 => \count_conf_reg_n_0_[2]\,
      I4 => \count_conf_reg_n_0_[1]\,
      I5 => \FSM_onehot_current_state_reg_n_0_[7]\,
      O => \FSM_onehot_current_state[0]_i_1_n_0\
    );
\FSM_onehot_current_state[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EAAA2AAA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[10]\,
      I1 => \count_reg_n_0_[1]\,
      I2 => \count_reg_n_0_[0]\,
      I3 => \count_reg_n_0_[2]\,
      I4 => \FSM_onehot_current_state_reg_n_0_[9]\,
      O => \FSM_onehot_current_state[10]_i_1_n_0\
    );
\FSM_onehot_current_state[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EAAA2AAA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[11]\,
      I1 => \count_reg_n_0_[1]\,
      I2 => \count_reg_n_0_[0]\,
      I3 => \count_reg_n_0_[2]\,
      I4 => \FSM_onehot_current_state_reg_n_0_[10]\,
      O => \FSM_onehot_current_state[11]_i_1_n_0\
    );
\FSM_onehot_current_state[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[11]\,
      I1 => \count_reg_n_0_[2]\,
      I2 => \count_reg_n_0_[0]\,
      I3 => \count_reg_n_0_[1]\,
      O => \FSM_onehot_current_state[12]_i_1_n_0\
    );
\FSM_onehot_current_state[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I1 => conf_flag,
      O => \FSM_onehot_current_state[1]_i_1_n_0\
    );
\FSM_onehot_current_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFFFFFAAAAAAAA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => \count_conf_reg_n_0_[3]\,
      I2 => \count_conf_reg_n_0_[2]\,
      I3 => \count_conf_reg_n_0_[1]\,
      I4 => \count_conf_reg_n_0_[0]\,
      I5 => \FSM_onehot_current_state_reg_n_0_[2]\,
      O => \FSM_onehot_current_state[2]_i_1_n_0\
    );
\FSM_onehot_current_state[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAAAAAAA8AAAAAAA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I1 => \count_conf_reg_n_0_[0]\,
      I2 => \count_conf_reg_n_0_[1]\,
      I3 => \count_conf_reg_n_0_[2]\,
      I4 => \count_conf_reg_n_0_[3]\,
      I5 => \FSM_onehot_current_state_reg_n_0_[2]\,
      O => \FSM_onehot_current_state[3]_i_1_n_0\
    );
\FSM_onehot_current_state[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAAAAAAA2AAAAAA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I1 => \count_conf_reg_n_0_[3]\,
      I2 => \count_conf_reg_n_0_[0]\,
      I3 => \count_conf_reg_n_0_[2]\,
      I4 => \count_conf_reg_n_0_[1]\,
      I5 => \FSM_onehot_current_state_reg_n_0_[3]\,
      O => \FSM_onehot_current_state[4]_i_1_n_0\
    );
\FSM_onehot_current_state[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I1 => \count_conf_reg_n_0_[1]\,
      I2 => \count_conf_reg_n_0_[2]\,
      I3 => \count_conf_reg_n_0_[0]\,
      I4 => \count_conf_reg_n_0_[3]\,
      O => \FSM_onehot_current_state[5]_i_1_n_0\
    );
\FSM_onehot_current_state[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFFFFFAAAAAAAA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[5]\,
      I1 => \count_conf_reg_n_0_[3]\,
      I2 => \count_conf_reg_n_0_[2]\,
      I3 => \count_conf_reg_n_0_[1]\,
      I4 => \count_conf_reg_n_0_[0]\,
      I5 => \FSM_onehot_current_state_reg_n_0_[6]\,
      O => \FSM_onehot_current_state[6]_i_1_n_0\
    );
\FSM_onehot_current_state[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CAAAAAAA8AAAAAAA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[7]\,
      I1 => \count_conf_reg_n_0_[0]\,
      I2 => \count_conf_reg_n_0_[1]\,
      I3 => \count_conf_reg_n_0_[2]\,
      I4 => \count_conf_reg_n_0_[3]\,
      I5 => \FSM_onehot_current_state_reg_n_0_[6]\,
      O => \FSM_onehot_current_state[7]_i_1_n_0\
    );
\FSM_onehot_current_state[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I1 => conf_flag,
      O => \FSM_onehot_current_state[8]_i_1_n_0\
    );
\FSM_onehot_current_state[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFFAAAA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[8]\,
      I1 => \count_reg_n_0_[1]\,
      I2 => \count_reg_n_0_[0]\,
      I3 => \count_reg_n_0_[2]\,
      I4 => \FSM_onehot_current_state_reg_n_0_[9]\,
      O => \FSM_onehot_current_state[9]_i_1_n_0\
    );
\FSM_onehot_current_state_reg[0]\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => '1',
      D => \FSM_onehot_current_state[0]_i_1_n_0\,
      PRE => rst,
      Q => \FSM_onehot_current_state_reg_n_0_[0]\
    );
\FSM_onehot_current_state_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[10]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[10]\
    );
\FSM_onehot_current_state_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[11]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[11]\
    );
\FSM_onehot_current_state_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[12]_i_1_n_0\,
      Q => \^data_ready\
    );
\FSM_onehot_current_state_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \^data_ready\,
      Q => \FSM_onehot_current_state_reg_n_0_[13]\
    );
\FSM_onehot_current_state_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[1]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[1]\
    );
\FSM_onehot_current_state_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[2]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[2]\
    );
\FSM_onehot_current_state_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[3]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[3]\
    );
\FSM_onehot_current_state_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[4]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[4]\
    );
\FSM_onehot_current_state_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[5]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[5]\
    );
\FSM_onehot_current_state_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[6]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[6]\
    );
\FSM_onehot_current_state_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[7]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[7]\
    );
\FSM_onehot_current_state_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[8]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[8]\
    );
\FSM_onehot_current_state_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \FSM_onehot_current_state[9]_i_1_n_0\,
      Q => \FSM_onehot_current_state_reg_n_0_[9]\
    );
MOSI_INST_0: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFF88888"
    )
        port map (
      I0 => p_1_in,
      I1 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I4 => p_0_in,
      O => MOSI
    );
SCLK_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF55555554"
    )
        port map (
      I0 => clk,
      I1 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[11]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I4 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I5 => SCLK_INST_0_i_1_n_0,
      O => SCLK
    );
SCLK_INST_0_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[7]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I2 => \^data_ready\,
      I3 => \FSM_onehot_current_state_reg_n_0_[13]\,
      I4 => \FSM_onehot_current_state_reg_n_0_[10]\,
      O => SCLK_INST_0_i_1_n_0
    );
\addr_reg[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I1 => addr1(0),
      I2 => \FSM_onehot_current_state_reg_n_0_[8]\,
      O => \addr_reg[0]_i_1_n_0\
    );
\addr_reg[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF888"
    )
        port map (
      I0 => in13(1),
      I1 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[8]\,
      I3 => addr1(1),
      I4 => \FSM_onehot_current_state_reg_n_0_[0]\,
      O => \addr_reg[1]_i_1_n_0\
    );
\addr_reg[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF888"
    )
        port map (
      I0 => in13(2),
      I1 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[8]\,
      I3 => addr1(2),
      I4 => \FSM_onehot_current_state_reg_n_0_[0]\,
      O => \addr_reg[2]_i_1_n_0\
    );
\addr_reg[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF888"
    )
        port map (
      I0 => in13(3),
      I1 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[8]\,
      I3 => addr1(3),
      I4 => \FSM_onehot_current_state_reg_n_0_[0]\,
      O => \addr_reg[3]_i_1_n_0\
    );
\addr_reg[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF888"
    )
        port map (
      I0 => in13(4),
      I1 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[8]\,
      I3 => addr1(4),
      I4 => \FSM_onehot_current_state_reg_n_0_[0]\,
      O => \addr_reg[4]_i_1_n_0\
    );
\addr_reg[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF888"
    )
        port map (
      I0 => in13(5),
      I1 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[8]\,
      I3 => addr1(5),
      I4 => \FSM_onehot_current_state_reg_n_0_[0]\,
      O => \addr_reg[5]_i_1_n_0\
    );
\addr_reg[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFF888"
    )
        port map (
      I0 => in13(6),
      I1 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[8]\,
      I3 => addr1(6),
      I4 => \FSM_onehot_current_state_reg_n_0_[0]\,
      O => \addr_reg[6]_i_1_n_0\
    );
\addr_reg[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[8]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[0]\,
      O => addr_reg(0)
    );
\addr_reg[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => in13(7),
      I1 => \FSM_onehot_current_state_reg_n_0_[8]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[0]\,
      O => \addr_reg[7]_i_2_n_0\
    );
\addr_reg_conf[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFFFFFFE"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[5]\,
      I4 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I5 => rst,
      O => addr_reg_conf0
    );
\addr_reg_conf[12]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFEEEEE"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[5]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I4 => in11(12),
      O => \addr_reg_conf__0\(12)
    );
\addr_reg_conf[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000005554"
    )
        port map (
      I0 => rst,
      I1 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[5]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I4 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I5 => \FSM_onehot_current_state_reg_n_0_[2]\,
      O => \addr_reg_conf[15]_i_1_n_0\
    );
\addr_reg_conf[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFEEEEE"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[5]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I4 => in11(6),
      O => \addr_reg_conf__0\(6)
    );
\addr_reg_conf[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEAA"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[5]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I3 => in11(8),
      O => \addr_reg_conf__0\(8)
    );
\addr_reg_conf_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => in11(10),
      Q => in11(11),
      R => \addr_reg_conf[15]_i_1_n_0\
    );
\addr_reg_conf_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => in11(11),
      Q => in11(12),
      R => \addr_reg_conf[15]_i_1_n_0\
    );
\addr_reg_conf_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => \addr_reg_conf__0\(12),
      Q => in11(13),
      R => '0'
    );
\addr_reg_conf_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => in11(13),
      Q => in11(14),
      R => \addr_reg_conf[15]_i_1_n_0\
    );
\addr_reg_conf_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => in11(14),
      Q => in11(15),
      R => \addr_reg_conf[15]_i_1_n_0\
    );
\addr_reg_conf_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => in11(15),
      Q => p_0_in,
      R => \addr_reg_conf[15]_i_1_n_0\
    );
\addr_reg_conf_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => \FSM_onehot_current_state_reg_n_0_[5]\,
      Q => in11(3),
      R => '0'
    );
\addr_reg_conf_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => in11(3),
      Q => in11(4),
      R => \addr_reg_conf[15]_i_1_n_0\
    );
\addr_reg_conf_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => in11(4),
      Q => in11(5),
      R => \addr_reg_conf[15]_i_1_n_0\
    );
\addr_reg_conf_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => in11(5),
      Q => in11(6),
      R => \addr_reg_conf[15]_i_1_n_0\
    );
\addr_reg_conf_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => \addr_reg_conf__0\(6),
      Q => in11(7),
      R => '0'
    );
\addr_reg_conf_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => in11(7),
      Q => in11(8),
      R => \addr_reg_conf[15]_i_1_n_0\
    );
\addr_reg_conf_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => \addr_reg_conf__0\(8),
      Q => in11(9),
      R => '0'
    );
\addr_reg_conf_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_reg_conf0,
      D => in11(9),
      Q => in11(10),
      R => \addr_reg_conf[15]_i_1_n_0\
    );
\addr_reg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[0]_i_1_n_0\,
      Q => in13(1)
    );
\addr_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[1]_i_1_n_0\,
      Q => in13(2)
    );
\addr_reg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[2]_i_1_n_0\,
      Q => in13(3)
    );
\addr_reg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[3]_i_1_n_0\,
      Q => in13(4)
    );
\addr_reg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[4]_i_1_n_0\,
      Q => in13(5)
    );
\addr_reg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[5]_i_1_n_0\,
      Q => in13(6)
    );
\addr_reg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[6]_i_1_n_0\,
      Q => in13(7)
    );
\addr_reg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => addr_reg(0),
      CLR => rst,
      D => \addr_reg[7]_i_2_n_0\,
      Q => p_1_in
    );
conf_flag_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF00800000"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[7]\,
      I1 => \count_conf_reg_n_0_[1]\,
      I2 => \count_conf_reg_n_0_[2]\,
      I3 => \count_conf_reg_n_0_[0]\,
      I4 => \count_conf_reg_n_0_[3]\,
      I5 => conf_flag,
      O => conf_flag_i_1_n_0
    );
conf_flag_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => conf_flag_i_1_n_0,
      Q => conf_flag
    );
\count[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0001FFFC"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[11]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[10]\,
      I4 => \count_reg_n_0_[0]\,
      O => \count[0]_i_1_n_0\
    );
\count[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55555553AAAAAAA0"
    )
        port map (
      I0 => \count_reg_n_0_[0]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[11]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I4 => \FSM_onehot_current_state_reg_n_0_[10]\,
      I5 => \count_reg_n_0_[1]\,
      O => \count[1]_i_1_n_0\
    );
\count[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"770F8800"
    )
        port map (
      I0 => \count_reg_n_0_[0]\,
      I1 => \count_reg_n_0_[1]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I3 => \count[2]_i_2_n_0\,
      I4 => \count_reg_n_0_[2]\,
      O => \count[2]_i_1_n_0\
    );
\count[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[10]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[9]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[11]\,
      O => \count[2]_i_2_n_0\
    );
\count_conf[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFFFFFFE"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I4 => \FSM_onehot_current_state_reg_n_0_[7]\,
      I5 => \count_conf_reg_n_0_[0]\,
      O => \count_conf[0]_i_1_n_0\
    );
\count_conf[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFBFFFB0000"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I1 => \count_conf[1]_i_2_n_0\,
      I2 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[7]\,
      I4 => \count_conf_reg_n_0_[0]\,
      I5 => \count_conf_reg_n_0_[1]\,
      O => \count_conf[1]_i_1_n_0\
    );
\count_conf[1]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[6]\,
      O => \count_conf[1]_i_2_n_0\
    );
\count_conf[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2A80"
    )
        port map (
      I0 => \count_conf[3]_i_3_n_0\,
      I1 => \count_conf_reg_n_0_[1]\,
      I2 => \count_conf_reg_n_0_[0]\,
      I3 => \count_conf_reg_n_0_[2]\,
      O => \count_conf[2]_i_1_n_0\
    );
\count_conf[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[5]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I3 => \count_conf[3]_i_3_n_0\,
      O => count_conf(0)
    );
\count_conf[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2AAA8000"
    )
        port map (
      I0 => \count_conf[3]_i_3_n_0\,
      I1 => \count_conf_reg_n_0_[0]\,
      I2 => \count_conf_reg_n_0_[1]\,
      I3 => \count_conf_reg_n_0_[2]\,
      I4 => \count_conf_reg_n_0_[3]\,
      O => \count_conf[3]_i_2_n_0\
    );
\count_conf[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[7]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[3]\,
      I2 => \FSM_onehot_current_state_reg_n_0_[2]\,
      I3 => \FSM_onehot_current_state_reg_n_0_[6]\,
      I4 => \FSM_onehot_current_state_reg_n_0_[4]\,
      O => \count_conf[3]_i_3_n_0\
    );
\count_conf_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => count_conf(0),
      CLR => rst,
      D => \count_conf[0]_i_1_n_0\,
      Q => \count_conf_reg_n_0_[0]\
    );
\count_conf_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => count_conf(0),
      CLR => rst,
      D => \count_conf[1]_i_1_n_0\,
      Q => \count_conf_reg_n_0_[1]\
    );
\count_conf_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => count_conf(0),
      CLR => rst,
      D => \count_conf[2]_i_1_n_0\,
      Q => \count_conf_reg_n_0_[2]\
    );
\count_conf_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => count_conf(0),
      CLR => rst,
      D => \count_conf[3]_i_2_n_0\,
      Q => \count_conf_reg_n_0_[3]\
    );
\count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \count[0]_i_1_n_0\,
      Q => \count_reg_n_0_[0]\
    );
\count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \count[1]_i_1_n_0\,
      Q => \count_reg_n_0_[1]\
    );
\count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => \count[2]_i_1_n_0\,
      Q => \count_reg_n_0_[2]\
    );
cs_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[4]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[0]\,
      O => cs
    );
\data1[0]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => in10(1),
      I1 => \FSM_onehot_current_state_reg_n_0_[13]\,
      I2 => \^data_ready\,
      O => data1(0)
    );
\data1[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => in10(2),
      I1 => \FSM_onehot_current_state_reg_n_0_[13]\,
      I2 => \^data_ready\,
      O => data1(1)
    );
\data1[2]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => in10(3),
      I1 => \FSM_onehot_current_state_reg_n_0_[13]\,
      I2 => \^data_ready\,
      O => data1(2)
    );
\data1[3]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => in10(4),
      I1 => \FSM_onehot_current_state_reg_n_0_[13]\,
      I2 => \^data_ready\,
      O => data1(3)
    );
\data1[4]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => in10(5),
      I1 => \FSM_onehot_current_state_reg_n_0_[13]\,
      I2 => \^data_ready\,
      O => data1(4)
    );
\data1[5]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => in10(6),
      I1 => \FSM_onehot_current_state_reg_n_0_[13]\,
      I2 => \^data_ready\,
      O => data1(5)
    );
\data1[6]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => in10(7),
      I1 => \FSM_onehot_current_state_reg_n_0_[13]\,
      I2 => \^data_ready\,
      O => data1(6)
    );
\data1[7]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => \data_reg_reg_n_0_[7]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[13]\,
      I2 => \^data_ready\,
      O => data1(7)
    );
\data_reg[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[11]\,
      I1 => MISO,
      O => \data_reg[0]_i_1_n_0\
    );
\data_reg[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[11]\,
      I1 => in10(1),
      O => \data_reg[1]_i_1_n_0\
    );
\data_reg[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[11]\,
      I1 => in10(2),
      O => \data_reg[2]_i_1_n_0\
    );
\data_reg[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[11]\,
      I1 => in10(3),
      O => \data_reg[3]_i_1_n_0\
    );
\data_reg[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[11]\,
      I1 => in10(4),
      O => \data_reg[4]_i_1_n_0\
    );
\data_reg[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[11]\,
      I1 => in10(5),
      O => \data_reg[5]_i_1_n_0\
    );
\data_reg[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[11]\,
      I1 => in10(6),
      O => \data_reg[6]_i_1_n_0\
    );
\data_reg[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[0]\,
      I1 => \FSM_onehot_current_state_reg_n_0_[11]\,
      O => data_reg(0)
    );
\data_reg[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_current_state_reg_n_0_[11]\,
      I1 => in10(7),
      O => \data_reg[7]_i_2_n_0\
    );
\data_reg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \data_reg[0]_i_1_n_0\,
      Q => in10(1)
    );
\data_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \data_reg[1]_i_1_n_0\,
      Q => in10(2)
    );
\data_reg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \data_reg[2]_i_1_n_0\,
      Q => in10(3)
    );
\data_reg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \data_reg[3]_i_1_n_0\,
      Q => in10(4)
    );
\data_reg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \data_reg[4]_i_1_n_0\,
      Q => in10(5)
    );
\data_reg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \data_reg[5]_i_1_n_0\,
      Q => in10(6)
    );
\data_reg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \data_reg[6]_i_1_n_0\,
      Q => in10(7)
    );
\data_reg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => data_reg(0),
      CLR => rst,
      D => \data_reg[7]_i_2_n_0\,
      Q => \data_reg_reg_n_0_[7]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity SPI_IMU_CTRL_0_1 is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    en : in STD_LOGIC;
    addr1 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    data1 : out STD_LOGIC_VECTOR ( 7 downto 0 );
    data_ready : out STD_LOGIC;
    cs : out STD_LOGIC;
    SCLK : out STD_LOGIC;
    MOSI : out STD_LOGIC;
    MISO : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of SPI_IMU_CTRL_0_1 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of SPI_IMU_CTRL_0_1 : entity is "SPI_IMU_CTRL_0_1,CTRL,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of SPI_IMU_CTRL_0_1 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of SPI_IMU_CTRL_0_1 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of SPI_IMU_CTRL_0_1 : entity is "CTRL,Vivado 2026.1";
end SPI_IMU_CTRL_0_1;

architecture STRUCTURE of SPI_IMU_CTRL_0_1 is
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0";
  attribute x_interface_info of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute x_interface_mode of rst : signal is "slave rst";
  attribute x_interface_parameter of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
U0: entity work.SPI_IMU_CTRL_0_1_CTRL
     port map (
      MISO => MISO,
      MOSI => MOSI,
      SCLK => SCLK,
      addr1(6 downto 0) => addr1(6 downto 0),
      clk => clk,
      cs => cs,
      data1(7 downto 0) => data1(7 downto 0),
      data_ready => data_ready,
      rst => rst
    );
end STRUCTURE;
