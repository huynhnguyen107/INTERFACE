-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Wed Nov 11 11:07:18 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ full_cpri_cpri_fra_re_0_0_sim_netlist.vhdl
-- Design      : full_cpri_cpri_fra_re_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_cpri_fra_re is
  port (
    sync_locked_reg_0 : out STD_LOGIC;
    rx_w_index : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_x_index : out STD_LOGIC_VECTOR ( 7 downto 0 );
    rx_z_index : out STD_LOGIC_VECTOR ( 7 downto 0 );
    iq_valid : out STD_LOGIC;
    i0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    i1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    i2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    i3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    frame_error_count : out STD_LOGIC_VECTOR ( 31 downto 0 );
    clk : in STD_LOGIC;
    rx_word : in STD_LOGIC_VECTOR ( 127 downto 0 );
    rx_valid : in STD_LOGIC;
    rst_n : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_cpri_fra_re;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_cpri_fra_re is
  signal \expected_w[0]_i_1_n_0\ : STD_LOGIC;
  signal \expected_w[1]_i_1_n_0\ : STD_LOGIC;
  signal \expected_w[2]_i_1_n_0\ : STD_LOGIC;
  signal \expected_w[3]_i_1_n_0\ : STD_LOGIC;
  signal \expected_w_reg_n_0_[0]\ : STD_LOGIC;
  signal \expected_w_reg_n_0_[1]\ : STD_LOGIC;
  signal \expected_w_reg_n_0_[2]\ : STD_LOGIC;
  signal \expected_w_reg_n_0_[3]\ : STD_LOGIC;
  signal expected_x : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \expected_x[1]_i_1_n_0\ : STD_LOGIC;
  signal \expected_x[5]_i_2_n_0\ : STD_LOGIC;
  signal \expected_x[7]_i_3_n_0\ : STD_LOGIC;
  signal \expected_x[7]_i_4_n_0\ : STD_LOGIC;
  signal expected_x_0 : STD_LOGIC;
  signal expected_z : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \expected_z[0]_i_1_n_0\ : STD_LOGIC;
  signal \expected_z[1]_i_1_n_0\ : STD_LOGIC;
  signal \expected_z[2]_i_1_n_0\ : STD_LOGIC;
  signal \expected_z[3]_i_1_n_0\ : STD_LOGIC;
  signal \expected_z[4]_i_1_n_0\ : STD_LOGIC;
  signal \expected_z[5]_i_1_n_0\ : STD_LOGIC;
  signal \expected_z[6]_i_1_n_0\ : STD_LOGIC;
  signal \expected_z[6]_i_2_n_0\ : STD_LOGIC;
  signal \expected_z[7]_i_1_n_0\ : STD_LOGIC;
  signal \expected_z[7]_i_2_n_0\ : STD_LOGIC;
  signal \expected_z[7]_i_3_n_0\ : STD_LOGIC;
  signal \expected_z[7]_i_4_n_0\ : STD_LOGIC;
  signal \expected_z[7]_i_5_n_0\ : STD_LOGIC;
  signal \^frame_error_count\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \frame_error_count[31]_i_1_n_0\ : STD_LOGIC;
  signal \frame_error_count[31]_i_3_n_0\ : STD_LOGIC;
  signal \frame_error_count[31]_i_4_n_0\ : STD_LOGIC;
  signal \frame_error_count[7]_i_2_n_0\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_10\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_11\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_12\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_13\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_14\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_15\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_8\ : STD_LOGIC;
  signal \frame_error_count_reg[15]_i_1_n_9\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_1\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_10\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_11\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_12\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_13\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_14\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_15\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_2\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_3\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_4\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_5\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_6\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_7\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_8\ : STD_LOGIC;
  signal \frame_error_count_reg[23]_i_1_n_9\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_1\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_10\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_11\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_12\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_13\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_14\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_15\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_2\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_3\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_4\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_5\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_6\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_7\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_8\ : STD_LOGIC;
  signal \frame_error_count_reg[31]_i_2_n_9\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_10\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_11\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_12\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_13\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_14\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_15\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_8\ : STD_LOGIC;
  signal \frame_error_count_reg[7]_i_1_n_9\ : STD_LOGIC;
  signal iq_valid_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \rx_w_index[0]_i_1_n_0\ : STD_LOGIC;
  signal \rx_w_index[1]_i_1_n_0\ : STD_LOGIC;
  signal \rx_w_index[2]_i_1_n_0\ : STD_LOGIC;
  signal \rx_w_index[3]_i_1_n_0\ : STD_LOGIC;
  signal \rx_w_index[3]_i_2_n_0\ : STD_LOGIC;
  signal \rx_w_index[3]_i_3_n_0\ : STD_LOGIC;
  signal \rx_w_index[3]_i_4_n_0\ : STD_LOGIC;
  signal \rx_x_index[0]_i_1_n_0\ : STD_LOGIC;
  signal \rx_x_index[1]_i_1_n_0\ : STD_LOGIC;
  signal \rx_x_index[2]_i_1_n_0\ : STD_LOGIC;
  signal \rx_x_index[3]_i_1_n_0\ : STD_LOGIC;
  signal \rx_x_index[4]_i_1_n_0\ : STD_LOGIC;
  signal \rx_x_index[5]_i_1_n_0\ : STD_LOGIC;
  signal \rx_x_index[6]_i_1_n_0\ : STD_LOGIC;
  signal \rx_x_index[7]_i_1_n_0\ : STD_LOGIC;
  signal \rx_z_index[0]_i_1_n_0\ : STD_LOGIC;
  signal \rx_z_index[1]_i_1_n_0\ : STD_LOGIC;
  signal \rx_z_index[2]_i_1_n_0\ : STD_LOGIC;
  signal \rx_z_index[3]_i_1_n_0\ : STD_LOGIC;
  signal \rx_z_index[4]_i_1_n_0\ : STD_LOGIC;
  signal \rx_z_index[5]_i_1_n_0\ : STD_LOGIC;
  signal \rx_z_index[6]_i_1_n_0\ : STD_LOGIC;
  signal \rx_z_index[7]_i_1_n_0\ : STD_LOGIC;
  signal sync_locked_i_1_n_0 : STD_LOGIC;
  signal sync_locked_i_2_n_0 : STD_LOGIC;
  signal sync_locked_i_3_n_0 : STD_LOGIC;
  signal sync_locked_i_4_n_0 : STD_LOGIC;
  signal sync_locked_i_5_n_0 : STD_LOGIC;
  signal sync_locked_i_6_n_0 : STD_LOGIC;
  signal sync_locked_i_7_n_0 : STD_LOGIC;
  signal sync_locked_i_8_n_0 : STD_LOGIC;
  signal sync_locked_i_9_n_0 : STD_LOGIC;
  signal \^sync_locked_reg_0\ : STD_LOGIC;
  signal \NLW_frame_error_count_reg[31]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \expected_w[0]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \expected_w[1]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \expected_w[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \expected_w[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \expected_x[0]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \expected_x[1]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \expected_x[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \expected_x[3]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \expected_x[5]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \expected_x[6]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \expected_x[7]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \expected_x[7]_i_3\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \expected_z[0]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \expected_z[1]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \expected_z[4]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \expected_z[5]_i_1\ : label is "soft_lutpair4";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \frame_error_count_reg[15]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \frame_error_count_reg[23]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \frame_error_count_reg[31]_i_2\ : label is 16;
  attribute ADDER_THRESHOLD of \frame_error_count_reg[7]_i_1\ : label is 16;
  attribute SOFT_HLUTNM of \rx_w_index[0]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \rx_w_index[1]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \rx_w_index[2]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \rx_w_index[3]_i_2\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \rx_w_index[3]_i_3\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \rx_x_index[0]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \rx_x_index[1]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \rx_x_index[2]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \rx_x_index[3]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \rx_x_index[4]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \rx_x_index[5]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \rx_x_index[6]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \rx_x_index[7]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \rx_z_index[0]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \rx_z_index[1]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \rx_z_index[2]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \rx_z_index[3]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \rx_z_index[4]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \rx_z_index[5]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \rx_z_index[6]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \rx_z_index[7]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of sync_locked_i_6 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of sync_locked_i_8 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of sync_locked_i_9 : label is "soft_lutpair8";
begin
  frame_error_count(31 downto 0) <= \^frame_error_count\(31 downto 0);
  sync_locked_reg_0 <= \^sync_locked_reg_0\;
\expected_w[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \expected_w_reg_n_0_[0]\,
      I1 => \^sync_locked_reg_0\,
      O => \expected_w[0]_i_1_n_0\
    );
\expected_w[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"60"
    )
        port map (
      I0 => \expected_w_reg_n_0_[1]\,
      I1 => \expected_w_reg_n_0_[0]\,
      I2 => \^sync_locked_reg_0\,
      O => \expected_w[1]_i_1_n_0\
    );
\expected_w[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2A80"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => \expected_w_reg_n_0_[0]\,
      I2 => \expected_w_reg_n_0_[1]\,
      I3 => \expected_w_reg_n_0_[2]\,
      O => \expected_w[2]_i_1_n_0\
    );
\expected_w[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2AAA8000"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => \expected_w_reg_n_0_[1]\,
      I2 => \expected_w_reg_n_0_[0]\,
      I3 => \expected_w_reg_n_0_[2]\,
      I4 => \expected_w_reg_n_0_[3]\,
      O => \expected_w[3]_i_1_n_0\
    );
\expected_w_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \expected_w[0]_i_1_n_0\,
      Q => \expected_w_reg_n_0_[0]\
    );
\expected_w_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \expected_w[1]_i_1_n_0\,
      Q => \expected_w_reg_n_0_[1]\
    );
\expected_w_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \expected_w[2]_i_1_n_0\,
      Q => \expected_w_reg_n_0_[2]\
    );
\expected_w_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \expected_w[3]_i_1_n_0\,
      Q => \expected_w_reg_n_0_[3]\
    );
\expected_x[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => expected_x(0),
      O => p_0_in(0)
    );
\expected_x[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"60"
    )
        port map (
      I0 => expected_x(1),
      I1 => expected_x(0),
      I2 => \^sync_locked_reg_0\,
      O => \expected_x[1]_i_1_n_0\
    );
\expected_x[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2A80"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => expected_x(0),
      I2 => expected_x(1),
      I3 => expected_x(2),
      O => p_0_in(2)
    );
\expected_x[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2AAA8000"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => expected_x(1),
      I2 => expected_x(0),
      I3 => expected_x(2),
      I4 => expected_x(3),
      O => p_0_in(3)
    );
\expected_x[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAA80000000"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => expected_x(2),
      I2 => expected_x(0),
      I3 => expected_x(1),
      I4 => expected_x(3),
      I5 => expected_x(4),
      O => p_0_in(4)
    );
\expected_x[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"82"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => \expected_x[5]_i_2_n_0\,
      I2 => expected_x(5),
      O => p_0_in(5)
    );
\expected_x[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => expected_x(3),
      I1 => expected_x(1),
      I2 => expected_x(0),
      I3 => expected_x(2),
      I4 => expected_x(4),
      O => \expected_x[5]_i_2_n_0\
    );
\expected_x[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"82"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => \expected_x[7]_i_4_n_0\,
      I2 => expected_x(6),
      O => p_0_in(6)
    );
\expected_x[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0010F01000100010"
    )
        port map (
      I0 => \rx_w_index[3]_i_4_n_0\,
      I1 => \rx_w_index[3]_i_3_n_0\,
      I2 => rx_valid,
      I3 => \^sync_locked_reg_0\,
      I4 => \expected_x[7]_i_3_n_0\,
      I5 => \expected_w_reg_n_0_[3]\,
      O => expected_x_0
    );
\expected_x[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A208"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => expected_x(6),
      I2 => \expected_x[7]_i_4_n_0\,
      I3 => expected_x(7),
      O => p_0_in(7)
    );
\expected_x[7]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \expected_w_reg_n_0_[1]\,
      I1 => \expected_w_reg_n_0_[0]\,
      I2 => \expected_w_reg_n_0_[2]\,
      O => \expected_x[7]_i_3_n_0\
    );
\expected_x[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => expected_x(4),
      I1 => expected_x(2),
      I2 => expected_x(0),
      I3 => expected_x(1),
      I4 => expected_x(3),
      I5 => expected_x(5),
      O => \expected_x[7]_i_4_n_0\
    );
\expected_x_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => expected_x_0,
      CLR => sync_locked_i_2_n_0,
      D => p_0_in(0),
      Q => expected_x(0)
    );
\expected_x_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => expected_x_0,
      CLR => sync_locked_i_2_n_0,
      D => \expected_x[1]_i_1_n_0\,
      Q => expected_x(1)
    );
\expected_x_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => expected_x_0,
      CLR => sync_locked_i_2_n_0,
      D => p_0_in(2),
      Q => expected_x(2)
    );
\expected_x_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => expected_x_0,
      CLR => sync_locked_i_2_n_0,
      D => p_0_in(3),
      Q => expected_x(3)
    );
\expected_x_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => expected_x_0,
      CLR => sync_locked_i_2_n_0,
      D => p_0_in(4),
      Q => expected_x(4)
    );
\expected_x_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => expected_x_0,
      CLR => sync_locked_i_2_n_0,
      D => p_0_in(5),
      Q => expected_x(5)
    );
\expected_x_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => expected_x_0,
      CLR => sync_locked_i_2_n_0,
      D => p_0_in(6),
      Q => expected_x(6)
    );
\expected_x_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => expected_x_0,
      CLR => sync_locked_i_2_n_0,
      D => p_0_in(7),
      Q => expected_x(7)
    );
\expected_z[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"5C"
    )
        port map (
      I0 => expected_z(0),
      I1 => rx_word(112),
      I2 => \^sync_locked_reg_0\,
      O => \expected_z[0]_i_1_n_0\
    );
\expected_z[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"28FF2800"
    )
        port map (
      I0 => \expected_z[7]_i_3_n_0\,
      I1 => expected_z(0),
      I2 => expected_z(1),
      I3 => \^sync_locked_reg_0\,
      I4 => rx_word(113),
      O => \expected_z[1]_i_1_n_0\
    );
\expected_z[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2A80FFFF2A800000"
    )
        port map (
      I0 => \expected_z[7]_i_3_n_0\,
      I1 => expected_z(1),
      I2 => expected_z(0),
      I3 => expected_z(2),
      I4 => \^sync_locked_reg_0\,
      I5 => rx_word(114),
      O => \expected_z[2]_i_1_n_0\
    );
\expected_z[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAFFFF6AAA0000"
    )
        port map (
      I0 => expected_z(3),
      I1 => expected_z(0),
      I2 => expected_z(1),
      I3 => expected_z(2),
      I4 => \^sync_locked_reg_0\,
      I5 => rx_word(115),
      O => \expected_z[3]_i_1_n_0\
    );
\expected_z[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"82FF8200"
    )
        port map (
      I0 => \expected_z[7]_i_3_n_0\,
      I1 => \expected_z[6]_i_2_n_0\,
      I2 => expected_z(4),
      I3 => \^sync_locked_reg_0\,
      I4 => rx_word(116),
      O => \expected_z[4]_i_1_n_0\
    );
\expected_z[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"9AFF9A00"
    )
        port map (
      I0 => expected_z(5),
      I1 => \expected_z[6]_i_2_n_0\,
      I2 => expected_z(4),
      I3 => \^sync_locked_reg_0\,
      I4 => rx_word(117),
      O => \expected_z[5]_i_1_n_0\
    );
\expected_z[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A6AAFFFFA6AA0000"
    )
        port map (
      I0 => expected_z(6),
      I1 => expected_z(4),
      I2 => \expected_z[6]_i_2_n_0\,
      I3 => expected_z(5),
      I4 => \^sync_locked_reg_0\,
      I5 => rx_word(118),
      O => \expected_z[6]_i_1_n_0\
    );
\expected_z[6]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => expected_z(2),
      I1 => expected_z(1),
      I2 => expected_z(0),
      I3 => expected_z(3),
      O => \expected_z[6]_i_2_n_0\
    );
\expected_z[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2000AAAA"
    )
        port map (
      I0 => expected_x_0,
      I1 => \expected_x[7]_i_4_n_0\,
      I2 => expected_x(6),
      I3 => expected_x(7),
      I4 => \^sync_locked_reg_0\,
      O => \expected_z[7]_i_1_n_0\
    );
\expected_z[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2A80FFFF2A800000"
    )
        port map (
      I0 => \expected_z[7]_i_3_n_0\,
      I1 => expected_z(6),
      I2 => \expected_z[7]_i_4_n_0\,
      I3 => expected_z(7),
      I4 => \^sync_locked_reg_0\,
      I5 => rx_word(119),
      O => \expected_z[7]_i_2_n_0\
    );
\expected_z[7]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFFFFFF"
    )
        port map (
      I0 => expected_z(6),
      I1 => expected_z(2),
      I2 => expected_z(0),
      I3 => expected_z(7),
      I4 => \expected_z[7]_i_5_n_0\,
      O => \expected_z[7]_i_3_n_0\
    );
\expected_z[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => expected_z(5),
      I1 => expected_z(2),
      I2 => expected_z(1),
      I3 => expected_z(0),
      I4 => expected_z(3),
      I5 => expected_z(4),
      O => \expected_z[7]_i_4_n_0\
    );
\expected_z[7]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0010"
    )
        port map (
      I0 => expected_z(3),
      I1 => expected_z(1),
      I2 => expected_z(4),
      I3 => expected_z(5),
      O => \expected_z[7]_i_5_n_0\
    );
\expected_z_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \expected_z[7]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \expected_z[0]_i_1_n_0\,
      Q => expected_z(0)
    );
\expected_z_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \expected_z[7]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \expected_z[1]_i_1_n_0\,
      Q => expected_z(1)
    );
\expected_z_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \expected_z[7]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \expected_z[2]_i_1_n_0\,
      Q => expected_z(2)
    );
\expected_z_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \expected_z[7]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \expected_z[3]_i_1_n_0\,
      Q => expected_z(3)
    );
\expected_z_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \expected_z[7]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \expected_z[4]_i_1_n_0\,
      Q => expected_z(4)
    );
\expected_z_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \expected_z[7]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \expected_z[5]_i_1_n_0\,
      Q => expected_z(5)
    );
\expected_z_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \expected_z[7]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \expected_z[6]_i_1_n_0\,
      Q => expected_z(6)
    );
\expected_z_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \expected_z[7]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \expected_z[7]_i_2_n_0\,
      Q => expected_z(7)
    );
\frame_error_count[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FFFE"
    )
        port map (
      I0 => sync_locked_i_6_n_0,
      I1 => \frame_error_count[31]_i_3_n_0\,
      I2 => \frame_error_count[31]_i_4_n_0\,
      I3 => sync_locked_i_4_n_0,
      I4 => sync_locked_i_3_n_0,
      O => \frame_error_count[31]_i_1_n_0\
    );
\frame_error_count[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"66F666F6FFFF66F6"
    )
        port map (
      I0 => expected_z(6),
      I1 => rx_word(118),
      I2 => expected_z(0),
      I3 => rx_word(112),
      I4 => expected_z(2),
      I5 => rx_word(114),
      O => \frame_error_count[31]_i_3_n_0\
    );
\frame_error_count[31]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2FF22FF2FFFF2FF2"
    )
        port map (
      I0 => rx_word(112),
      I1 => expected_z(0),
      I2 => expected_z(4),
      I3 => rx_word(116),
      I4 => rx_word(114),
      I5 => expected_z(2),
      O => \frame_error_count[31]_i_4_n_0\
    );
\frame_error_count[7]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^frame_error_count\(0),
      O => \frame_error_count[7]_i_2_n_0\
    );
\frame_error_count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[7]_i_1_n_15\,
      Q => \^frame_error_count\(0)
    );
\frame_error_count_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[15]_i_1_n_13\,
      Q => \^frame_error_count\(10)
    );
\frame_error_count_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[15]_i_1_n_12\,
      Q => \^frame_error_count\(11)
    );
\frame_error_count_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[15]_i_1_n_11\,
      Q => \^frame_error_count\(12)
    );
\frame_error_count_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[15]_i_1_n_10\,
      Q => \^frame_error_count\(13)
    );
\frame_error_count_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[15]_i_1_n_9\,
      Q => \^frame_error_count\(14)
    );
\frame_error_count_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[15]_i_1_n_8\,
      Q => \^frame_error_count\(15)
    );
\frame_error_count_reg[15]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \frame_error_count_reg[7]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \frame_error_count_reg[15]_i_1_n_0\,
      CO(6) => \frame_error_count_reg[15]_i_1_n_1\,
      CO(5) => \frame_error_count_reg[15]_i_1_n_2\,
      CO(4) => \frame_error_count_reg[15]_i_1_n_3\,
      CO(3) => \frame_error_count_reg[15]_i_1_n_4\,
      CO(2) => \frame_error_count_reg[15]_i_1_n_5\,
      CO(1) => \frame_error_count_reg[15]_i_1_n_6\,
      CO(0) => \frame_error_count_reg[15]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \frame_error_count_reg[15]_i_1_n_8\,
      O(6) => \frame_error_count_reg[15]_i_1_n_9\,
      O(5) => \frame_error_count_reg[15]_i_1_n_10\,
      O(4) => \frame_error_count_reg[15]_i_1_n_11\,
      O(3) => \frame_error_count_reg[15]_i_1_n_12\,
      O(2) => \frame_error_count_reg[15]_i_1_n_13\,
      O(1) => \frame_error_count_reg[15]_i_1_n_14\,
      O(0) => \frame_error_count_reg[15]_i_1_n_15\,
      S(7 downto 0) => \^frame_error_count\(15 downto 8)
    );
\frame_error_count_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[23]_i_1_n_15\,
      Q => \^frame_error_count\(16)
    );
\frame_error_count_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[23]_i_1_n_14\,
      Q => \^frame_error_count\(17)
    );
\frame_error_count_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[23]_i_1_n_13\,
      Q => \^frame_error_count\(18)
    );
\frame_error_count_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[23]_i_1_n_12\,
      Q => \^frame_error_count\(19)
    );
\frame_error_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[7]_i_1_n_14\,
      Q => \^frame_error_count\(1)
    );
\frame_error_count_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[23]_i_1_n_11\,
      Q => \^frame_error_count\(20)
    );
\frame_error_count_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[23]_i_1_n_10\,
      Q => \^frame_error_count\(21)
    );
\frame_error_count_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[23]_i_1_n_9\,
      Q => \^frame_error_count\(22)
    );
\frame_error_count_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[23]_i_1_n_8\,
      Q => \^frame_error_count\(23)
    );
\frame_error_count_reg[23]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \frame_error_count_reg[15]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \frame_error_count_reg[23]_i_1_n_0\,
      CO(6) => \frame_error_count_reg[23]_i_1_n_1\,
      CO(5) => \frame_error_count_reg[23]_i_1_n_2\,
      CO(4) => \frame_error_count_reg[23]_i_1_n_3\,
      CO(3) => \frame_error_count_reg[23]_i_1_n_4\,
      CO(2) => \frame_error_count_reg[23]_i_1_n_5\,
      CO(1) => \frame_error_count_reg[23]_i_1_n_6\,
      CO(0) => \frame_error_count_reg[23]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \frame_error_count_reg[23]_i_1_n_8\,
      O(6) => \frame_error_count_reg[23]_i_1_n_9\,
      O(5) => \frame_error_count_reg[23]_i_1_n_10\,
      O(4) => \frame_error_count_reg[23]_i_1_n_11\,
      O(3) => \frame_error_count_reg[23]_i_1_n_12\,
      O(2) => \frame_error_count_reg[23]_i_1_n_13\,
      O(1) => \frame_error_count_reg[23]_i_1_n_14\,
      O(0) => \frame_error_count_reg[23]_i_1_n_15\,
      S(7 downto 0) => \^frame_error_count\(23 downto 16)
    );
\frame_error_count_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[31]_i_2_n_15\,
      Q => \^frame_error_count\(24)
    );
\frame_error_count_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[31]_i_2_n_14\,
      Q => \^frame_error_count\(25)
    );
\frame_error_count_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[31]_i_2_n_13\,
      Q => \^frame_error_count\(26)
    );
\frame_error_count_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[31]_i_2_n_12\,
      Q => \^frame_error_count\(27)
    );
\frame_error_count_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[31]_i_2_n_11\,
      Q => \^frame_error_count\(28)
    );
\frame_error_count_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[31]_i_2_n_10\,
      Q => \^frame_error_count\(29)
    );
\frame_error_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[7]_i_1_n_13\,
      Q => \^frame_error_count\(2)
    );
\frame_error_count_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[31]_i_2_n_9\,
      Q => \^frame_error_count\(30)
    );
\frame_error_count_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[31]_i_2_n_8\,
      Q => \^frame_error_count\(31)
    );
\frame_error_count_reg[31]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => \frame_error_count_reg[23]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_frame_error_count_reg[31]_i_2_CO_UNCONNECTED\(7),
      CO(6) => \frame_error_count_reg[31]_i_2_n_1\,
      CO(5) => \frame_error_count_reg[31]_i_2_n_2\,
      CO(4) => \frame_error_count_reg[31]_i_2_n_3\,
      CO(3) => \frame_error_count_reg[31]_i_2_n_4\,
      CO(2) => \frame_error_count_reg[31]_i_2_n_5\,
      CO(1) => \frame_error_count_reg[31]_i_2_n_6\,
      CO(0) => \frame_error_count_reg[31]_i_2_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \frame_error_count_reg[31]_i_2_n_8\,
      O(6) => \frame_error_count_reg[31]_i_2_n_9\,
      O(5) => \frame_error_count_reg[31]_i_2_n_10\,
      O(4) => \frame_error_count_reg[31]_i_2_n_11\,
      O(3) => \frame_error_count_reg[31]_i_2_n_12\,
      O(2) => \frame_error_count_reg[31]_i_2_n_13\,
      O(1) => \frame_error_count_reg[31]_i_2_n_14\,
      O(0) => \frame_error_count_reg[31]_i_2_n_15\,
      S(7 downto 0) => \^frame_error_count\(31 downto 24)
    );
\frame_error_count_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[7]_i_1_n_12\,
      Q => \^frame_error_count\(3)
    );
\frame_error_count_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[7]_i_1_n_11\,
      Q => \^frame_error_count\(4)
    );
\frame_error_count_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[7]_i_1_n_10\,
      Q => \^frame_error_count\(5)
    );
\frame_error_count_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[7]_i_1_n_9\,
      Q => \^frame_error_count\(6)
    );
\frame_error_count_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[7]_i_1_n_8\,
      Q => \^frame_error_count\(7)
    );
\frame_error_count_reg[7]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \frame_error_count_reg[7]_i_1_n_0\,
      CO(6) => \frame_error_count_reg[7]_i_1_n_1\,
      CO(5) => \frame_error_count_reg[7]_i_1_n_2\,
      CO(4) => \frame_error_count_reg[7]_i_1_n_3\,
      CO(3) => \frame_error_count_reg[7]_i_1_n_4\,
      CO(2) => \frame_error_count_reg[7]_i_1_n_5\,
      CO(1) => \frame_error_count_reg[7]_i_1_n_6\,
      CO(0) => \frame_error_count_reg[7]_i_1_n_7\,
      DI(7 downto 0) => B"00000001",
      O(7) => \frame_error_count_reg[7]_i_1_n_8\,
      O(6) => \frame_error_count_reg[7]_i_1_n_9\,
      O(5) => \frame_error_count_reg[7]_i_1_n_10\,
      O(4) => \frame_error_count_reg[7]_i_1_n_11\,
      O(3) => \frame_error_count_reg[7]_i_1_n_12\,
      O(2) => \frame_error_count_reg[7]_i_1_n_13\,
      O(1) => \frame_error_count_reg[7]_i_1_n_14\,
      O(0) => \frame_error_count_reg[7]_i_1_n_15\,
      S(7 downto 1) => \^frame_error_count\(7 downto 1),
      S(0) => \frame_error_count[7]_i_2_n_0\
    );
\frame_error_count_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[15]_i_1_n_15\,
      Q => \^frame_error_count\(8)
    );
\frame_error_count_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \frame_error_count[31]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \frame_error_count_reg[15]_i_1_n_14\,
      Q => \^frame_error_count\(9)
    );
\i0_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(0),
      Q => i0(0)
    );
\i0_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(10),
      Q => i0(10)
    );
\i0_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(11),
      Q => i0(11)
    );
\i0_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(12),
      Q => i0(12)
    );
\i0_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(13),
      Q => i0(13)
    );
\i0_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(14),
      Q => i0(14)
    );
\i0_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(15),
      Q => i0(15)
    );
\i0_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(1),
      Q => i0(1)
    );
\i0_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(2),
      Q => i0(2)
    );
\i0_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(3),
      Q => i0(3)
    );
\i0_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(4),
      Q => i0(4)
    );
\i0_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(5),
      Q => i0(5)
    );
\i0_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(6),
      Q => i0(6)
    );
\i0_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(7),
      Q => i0(7)
    );
\i0_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(8),
      Q => i0(8)
    );
\i0_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(9),
      Q => i0(9)
    );
\i1_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(32),
      Q => i1(0)
    );
\i1_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(42),
      Q => i1(10)
    );
\i1_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(43),
      Q => i1(11)
    );
\i1_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(44),
      Q => i1(12)
    );
\i1_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(45),
      Q => i1(13)
    );
\i1_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(46),
      Q => i1(14)
    );
\i1_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(47),
      Q => i1(15)
    );
\i1_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(33),
      Q => i1(1)
    );
\i1_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(34),
      Q => i1(2)
    );
\i1_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(35),
      Q => i1(3)
    );
\i1_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(36),
      Q => i1(4)
    );
\i1_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(37),
      Q => i1(5)
    );
\i1_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(38),
      Q => i1(6)
    );
\i1_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(39),
      Q => i1(7)
    );
\i1_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(40),
      Q => i1(8)
    );
\i1_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(41),
      Q => i1(9)
    );
\i2_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(64),
      Q => i2(0)
    );
\i2_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(74),
      Q => i2(10)
    );
\i2_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(75),
      Q => i2(11)
    );
\i2_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(76),
      Q => i2(12)
    );
\i2_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(77),
      Q => i2(13)
    );
\i2_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(78),
      Q => i2(14)
    );
\i2_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(79),
      Q => i2(15)
    );
\i2_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(65),
      Q => i2(1)
    );
\i2_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(66),
      Q => i2(2)
    );
\i2_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(67),
      Q => i2(3)
    );
\i2_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(68),
      Q => i2(4)
    );
\i2_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(69),
      Q => i2(5)
    );
\i2_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(70),
      Q => i2(6)
    );
\i2_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(71),
      Q => i2(7)
    );
\i2_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(72),
      Q => i2(8)
    );
\i2_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(73),
      Q => i2(9)
    );
\i3_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(96),
      Q => i3(0)
    );
\i3_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(106),
      Q => i3(10)
    );
\i3_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(107),
      Q => i3(11)
    );
\i3_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(108),
      Q => i3(12)
    );
\i3_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(109),
      Q => i3(13)
    );
\i3_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(110),
      Q => i3(14)
    );
\i3_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(111),
      Q => i3(15)
    );
\i3_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(97),
      Q => i3(1)
    );
\i3_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(98),
      Q => i3(2)
    );
\i3_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(99),
      Q => i3(3)
    );
\i3_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(100),
      Q => i3(4)
    );
\i3_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(101),
      Q => i3(5)
    );
\i3_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(102),
      Q => i3(6)
    );
\i3_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(103),
      Q => i3(7)
    );
\i3_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(104),
      Q => i3(8)
    );
\i3_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(105),
      Q => i3(9)
    );
iq_valid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8888888888888880"
    )
        port map (
      I0 => rx_valid,
      I1 => \^sync_locked_reg_0\,
      I2 => \expected_w_reg_n_0_[2]\,
      I3 => \expected_w_reg_n_0_[3]\,
      I4 => \expected_w_reg_n_0_[0]\,
      I5 => \expected_w_reg_n_0_[1]\,
      O => iq_valid_i_1_n_0
    );
iq_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => sync_locked_i_2_n_0,
      D => iq_valid_i_1_n_0,
      Q => iq_valid
    );
\q0_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(16),
      Q => q0(0)
    );
\q0_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(26),
      Q => q0(10)
    );
\q0_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(27),
      Q => q0(11)
    );
\q0_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(28),
      Q => q0(12)
    );
\q0_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(29),
      Q => q0(13)
    );
\q0_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(30),
      Q => q0(14)
    );
\q0_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(31),
      Q => q0(15)
    );
\q0_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(17),
      Q => q0(1)
    );
\q0_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(18),
      Q => q0(2)
    );
\q0_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(19),
      Q => q0(3)
    );
\q0_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(20),
      Q => q0(4)
    );
\q0_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(21),
      Q => q0(5)
    );
\q0_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(22),
      Q => q0(6)
    );
\q0_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(23),
      Q => q0(7)
    );
\q0_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(24),
      Q => q0(8)
    );
\q0_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(25),
      Q => q0(9)
    );
\q1_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(48),
      Q => q1(0)
    );
\q1_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(58),
      Q => q1(10)
    );
\q1_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(59),
      Q => q1(11)
    );
\q1_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(60),
      Q => q1(12)
    );
\q1_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(61),
      Q => q1(13)
    );
\q1_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(62),
      Q => q1(14)
    );
\q1_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(63),
      Q => q1(15)
    );
\q1_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(49),
      Q => q1(1)
    );
\q1_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(50),
      Q => q1(2)
    );
\q1_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(51),
      Q => q1(3)
    );
\q1_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(52),
      Q => q1(4)
    );
\q1_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(53),
      Q => q1(5)
    );
\q1_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(54),
      Q => q1(6)
    );
\q1_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(55),
      Q => q1(7)
    );
\q1_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(56),
      Q => q1(8)
    );
\q1_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(57),
      Q => q1(9)
    );
\q2_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(80),
      Q => q2(0)
    );
\q2_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(90),
      Q => q2(10)
    );
\q2_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(91),
      Q => q2(11)
    );
\q2_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(92),
      Q => q2(12)
    );
\q2_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(93),
      Q => q2(13)
    );
\q2_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(94),
      Q => q2(14)
    );
\q2_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(95),
      Q => q2(15)
    );
\q2_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(81),
      Q => q2(1)
    );
\q2_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(82),
      Q => q2(2)
    );
\q2_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(83),
      Q => q2(3)
    );
\q2_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(84),
      Q => q2(4)
    );
\q2_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(85),
      Q => q2(5)
    );
\q2_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(86),
      Q => q2(6)
    );
\q2_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(87),
      Q => q2(7)
    );
\q2_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(88),
      Q => q2(8)
    );
\q2_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(89),
      Q => q2(9)
    );
\q3_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(112),
      Q => q3(0)
    );
\q3_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(122),
      Q => q3(10)
    );
\q3_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(123),
      Q => q3(11)
    );
\q3_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(124),
      Q => q3(12)
    );
\q3_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(125),
      Q => q3(13)
    );
\q3_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(126),
      Q => q3(14)
    );
\q3_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(127),
      Q => q3(15)
    );
\q3_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(113),
      Q => q3(1)
    );
\q3_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(114),
      Q => q3(2)
    );
\q3_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(115),
      Q => q3(3)
    );
\q3_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(116),
      Q => q3(4)
    );
\q3_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(117),
      Q => q3(5)
    );
\q3_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(118),
      Q => q3(6)
    );
\q3_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(119),
      Q => q3(7)
    );
\q3_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(120),
      Q => q3(8)
    );
\q3_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => iq_valid_i_1_n_0,
      CLR => sync_locked_i_2_n_0,
      D => rx_word(121),
      Q => q3(9)
    );
\rx_w_index[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => \expected_w_reg_n_0_[0]\,
      O => \rx_w_index[0]_i_1_n_0\
    );
\rx_w_index[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => \expected_w_reg_n_0_[1]\,
      O => \rx_w_index[1]_i_1_n_0\
    );
\rx_w_index[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => \expected_w_reg_n_0_[2]\,
      O => \rx_w_index[2]_i_1_n_0\
    );
\rx_w_index[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"888A"
    )
        port map (
      I0 => rx_valid,
      I1 => \^sync_locked_reg_0\,
      I2 => \rx_w_index[3]_i_3_n_0\,
      I3 => \rx_w_index[3]_i_4_n_0\,
      O => \rx_w_index[3]_i_1_n_0\
    );
\rx_w_index[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => \expected_w_reg_n_0_[3]\,
      O => \rx_w_index[3]_i_2_n_0\
    );
\rx_w_index[3]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFFF"
    )
        port map (
      I0 => rx_word(121),
      I1 => rx_word(120),
      I2 => rx_word(123),
      I3 => rx_word(125),
      O => \rx_w_index[3]_i_3_n_0\
    );
\rx_w_index[3]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF7F"
    )
        port map (
      I0 => rx_word(122),
      I1 => rx_word(124),
      I2 => rx_word(127),
      I3 => rx_word(126),
      O => \rx_w_index[3]_i_4_n_0\
    );
\rx_w_index_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_w_index[0]_i_1_n_0\,
      Q => rx_w_index(0)
    );
\rx_w_index_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_w_index[1]_i_1_n_0\,
      Q => rx_w_index(1)
    );
\rx_w_index_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_w_index[2]_i_1_n_0\,
      Q => rx_w_index(2)
    );
\rx_w_index_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_w_index[3]_i_2_n_0\,
      Q => rx_w_index(3)
    );
\rx_x_index[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => expected_x(0),
      O => \rx_x_index[0]_i_1_n_0\
    );
\rx_x_index[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => expected_x(1),
      O => \rx_x_index[1]_i_1_n_0\
    );
\rx_x_index[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => expected_x(2),
      O => \rx_x_index[2]_i_1_n_0\
    );
\rx_x_index[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => expected_x(3),
      O => \rx_x_index[3]_i_1_n_0\
    );
\rx_x_index[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => expected_x(4),
      O => \rx_x_index[4]_i_1_n_0\
    );
\rx_x_index[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => expected_x(5),
      O => \rx_x_index[5]_i_1_n_0\
    );
\rx_x_index[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => expected_x(6),
      O => \rx_x_index[6]_i_1_n_0\
    );
\rx_x_index[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => expected_x(7),
      O => \rx_x_index[7]_i_1_n_0\
    );
\rx_x_index_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_x_index[0]_i_1_n_0\,
      Q => rx_x_index(0)
    );
\rx_x_index_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_x_index[1]_i_1_n_0\,
      Q => rx_x_index(1)
    );
\rx_x_index_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_x_index[2]_i_1_n_0\,
      Q => rx_x_index(2)
    );
\rx_x_index_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_x_index[3]_i_1_n_0\,
      Q => rx_x_index(3)
    );
\rx_x_index_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_x_index[4]_i_1_n_0\,
      Q => rx_x_index(4)
    );
\rx_x_index_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_x_index[5]_i_1_n_0\,
      Q => rx_x_index(5)
    );
\rx_x_index_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_x_index[6]_i_1_n_0\,
      Q => rx_x_index(6)
    );
\rx_x_index_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_x_index[7]_i_1_n_0\,
      Q => rx_x_index(7)
    );
\rx_z_index[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => expected_z(0),
      I1 => \^sync_locked_reg_0\,
      I2 => rx_word(112),
      O => \rx_z_index[0]_i_1_n_0\
    );
\rx_z_index[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => expected_z(1),
      I1 => \^sync_locked_reg_0\,
      I2 => rx_word(113),
      O => \rx_z_index[1]_i_1_n_0\
    );
\rx_z_index[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => expected_z(2),
      I1 => \^sync_locked_reg_0\,
      I2 => rx_word(114),
      O => \rx_z_index[2]_i_1_n_0\
    );
\rx_z_index[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => expected_z(3),
      I1 => \^sync_locked_reg_0\,
      I2 => rx_word(115),
      O => \rx_z_index[3]_i_1_n_0\
    );
\rx_z_index[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => expected_z(4),
      I1 => \^sync_locked_reg_0\,
      I2 => rx_word(116),
      O => \rx_z_index[4]_i_1_n_0\
    );
\rx_z_index[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => expected_z(5),
      I1 => \^sync_locked_reg_0\,
      I2 => rx_word(117),
      O => \rx_z_index[5]_i_1_n_0\
    );
\rx_z_index[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => expected_z(6),
      I1 => \^sync_locked_reg_0\,
      I2 => rx_word(118),
      O => \rx_z_index[6]_i_1_n_0\
    );
\rx_z_index[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => expected_z(7),
      I1 => \^sync_locked_reg_0\,
      I2 => rx_word(119),
      O => \rx_z_index[7]_i_1_n_0\
    );
\rx_z_index_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_z_index[0]_i_1_n_0\,
      Q => rx_z_index(0)
    );
\rx_z_index_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_z_index[1]_i_1_n_0\,
      Q => rx_z_index(1)
    );
\rx_z_index_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_z_index[2]_i_1_n_0\,
      Q => rx_z_index(2)
    );
\rx_z_index_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_z_index[3]_i_1_n_0\,
      Q => rx_z_index(3)
    );
\rx_z_index_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_z_index[4]_i_1_n_0\,
      Q => rx_z_index(4)
    );
\rx_z_index_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_z_index[5]_i_1_n_0\,
      Q => rx_z_index(5)
    );
\rx_z_index_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_z_index[6]_i_1_n_0\,
      Q => rx_z_index(6)
    );
\rx_z_index_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \rx_w_index[3]_i_1_n_0\,
      CLR => sync_locked_i_2_n_0,
      D => \rx_z_index[7]_i_1_n_0\,
      Q => rx_z_index(7)
    );
sync_locked_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A0A0A0A0E5E5E5EE"
    )
        port map (
      I0 => \^sync_locked_reg_0\,
      I1 => rx_valid,
      I2 => sync_locked_i_3_n_0,
      I3 => sync_locked_i_4_n_0,
      I4 => sync_locked_i_5_n_0,
      I5 => sync_locked_i_6_n_0,
      O => sync_locked_i_1_n_0
    );
sync_locked_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => sync_locked_i_2_n_0
    );
sync_locked_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => sync_locked_i_7_n_0,
      I1 => expected_x(7),
      I2 => expected_x(2),
      I3 => expected_x(6),
      I4 => expected_x(4),
      I5 => sync_locked_i_8_n_0,
      O => sync_locked_i_3_n_0
    );
sync_locked_i_4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF6FF6"
    )
        port map (
      I0 => rx_word(119),
      I1 => expected_z(7),
      I2 => rx_word(113),
      I3 => expected_z(1),
      I4 => sync_locked_i_9_n_0,
      O => sync_locked_i_4_n_0
    );
sync_locked_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \frame_error_count[31]_i_4_n_0\,
      I1 => \frame_error_count[31]_i_3_n_0\,
      O => sync_locked_i_5_n_0
    );
sync_locked_i_6: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFF7"
    )
        port map (
      I0 => rx_word(125),
      I1 => rx_word(123),
      I2 => rx_word(120),
      I3 => rx_word(121),
      I4 => \rx_w_index[3]_i_4_n_0\,
      O => sync_locked_i_6_n_0
    );
sync_locked_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFF7"
    )
        port map (
      I0 => rx_valid,
      I1 => \^sync_locked_reg_0\,
      I2 => expected_x(3),
      I3 => expected_x(5),
      I4 => expected_x(0),
      I5 => expected_x(1),
      O => sync_locked_i_7_n_0
    );
sync_locked_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \expected_w_reg_n_0_[1]\,
      I1 => \expected_w_reg_n_0_[0]\,
      I2 => \expected_w_reg_n_0_[3]\,
      I3 => \expected_w_reg_n_0_[2]\,
      O => sync_locked_i_8_n_0
    );
sync_locked_i_9: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6FF6"
    )
        port map (
      I0 => expected_z(3),
      I1 => rx_word(115),
      I2 => expected_z(5),
      I3 => rx_word(117),
      O => sync_locked_i_9_n_0
    );
sync_locked_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => sync_locked_i_2_n_0,
      D => sync_locked_i_1_n_0,
      Q => \^sync_locked_reg_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    rx_valid : in STD_LOGIC;
    rx_word : in STD_LOGIC_VECTOR ( 127 downto 0 );
    sync_locked : out STD_LOGIC;
    rx_w_index : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_x_index : out STD_LOGIC_VECTOR ( 7 downto 0 );
    rx_z_index : out STD_LOGIC_VECTOR ( 7 downto 0 );
    iq_valid : out STD_LOGIC;
    i0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    i1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    i2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    i3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    frame_error_count : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "full_cpri_cpri_fra_re_0_0,cpri_fra_re,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "cpri_fra_re,Vivado 2022.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 61440000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_cpri_clk_wiz_0_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_cpri_fra_re
     port map (
      clk => clk,
      frame_error_count(31 downto 0) => frame_error_count(31 downto 0),
      i0(15 downto 0) => i0(15 downto 0),
      i1(15 downto 0) => i1(15 downto 0),
      i2(15 downto 0) => i2(15 downto 0),
      i3(15 downto 0) => i3(15 downto 0),
      iq_valid => iq_valid,
      q0(15 downto 0) => q0(15 downto 0),
      q1(15 downto 0) => q1(15 downto 0),
      q2(15 downto 0) => q2(15 downto 0),
      q3(15 downto 0) => q3(15 downto 0),
      rst_n => rst_n,
      rx_valid => rx_valid,
      rx_w_index(3 downto 0) => rx_w_index(3 downto 0),
      rx_word(127 downto 0) => rx_word(127 downto 0),
      rx_x_index(7 downto 0) => rx_x_index(7 downto 0),
      rx_z_index(7 downto 0) => rx_z_index(7 downto 0),
      sync_locked_reg_0 => sync_locked
    );
end STRUCTURE;
