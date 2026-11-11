-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Wed Nov 11 11:05:40 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {d:/FPGA/Vivaldo
--               Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_cpri_tx_160to80_0_0/full_cpri_cpri_tx_160to80_0_0_sim_netlist.vhdl}
-- Design      : full_cpri_cpri_tx_160to80_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_cpri_cpri_tx_160to80_0_0_cpri_tx_160to80 is
  port (
    data_out : out STD_LOGIC_VECTOR ( 79 downto 0 );
    data_valid_out : out STD_LOGIC;
    data_valid : in STD_LOGIC;
    clk_160 : in STD_LOGIC;
    data_in : in STD_LOGIC_VECTOR ( 159 downto 0 );
    clk_80 : in STD_LOGIC;
    rst_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_cpri_cpri_tx_160to80_0_0_cpri_tx_160to80 : entity is "cpri_tx_160to80";
end full_cpri_cpri_tx_160to80_0_0_cpri_tx_160to80;

architecture STRUCTURE of full_cpri_cpri_tx_160to80_0_0_cpri_tx_160to80 is
  signal \data_out[79]_i_1_n_0\ : STD_LOGIC;
  signal \data_out[79]_i_3_n_0\ : STD_LOGIC;
  signal data_reg : STD_LOGIC_VECTOR ( 159 downto 0 );
  signal p_0_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 79 downto 0 );
  signal req_seen : STD_LOGIC;
  signal req_seen_0 : STD_LOGIC;
  signal req_seen_i_1_n_0 : STD_LOGIC;
  signal req_toggle : STD_LOGIC;
  signal send_second_reg_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \data_out[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \data_out[10]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \data_out[11]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \data_out[12]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \data_out[13]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \data_out[14]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \data_out[15]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \data_out[16]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \data_out[17]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \data_out[18]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \data_out[19]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \data_out[1]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \data_out[20]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \data_out[21]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \data_out[22]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \data_out[23]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \data_out[24]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \data_out[25]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \data_out[26]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \data_out[27]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \data_out[28]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \data_out[29]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \data_out[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \data_out[30]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \data_out[31]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \data_out[32]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \data_out[33]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \data_out[34]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \data_out[35]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \data_out[36]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \data_out[37]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \data_out[38]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \data_out[39]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \data_out[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \data_out[40]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \data_out[41]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \data_out[42]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \data_out[43]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \data_out[44]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \data_out[45]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \data_out[46]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \data_out[47]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \data_out[48]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \data_out[49]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \data_out[4]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \data_out[50]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \data_out[51]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \data_out[52]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \data_out[53]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \data_out[54]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \data_out[55]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \data_out[56]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \data_out[57]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \data_out[58]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \data_out[59]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \data_out[5]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \data_out[60]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \data_out[61]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \data_out[62]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \data_out[63]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \data_out[64]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \data_out[65]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \data_out[66]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \data_out[67]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \data_out[68]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \data_out[69]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \data_out[6]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \data_out[70]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \data_out[71]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \data_out[72]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \data_out[73]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \data_out[74]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \data_out[75]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \data_out[76]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \data_out[77]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \data_out[78]_i_1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \data_out[79]_i_2\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \data_out[7]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \data_out[8]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \data_out[9]_i_1\ : label is "soft_lutpair4";
begin
\data_out[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(0),
      I1 => send_second_reg_n_0,
      I2 => data_reg(80),
      O => p_1_in(0)
    );
\data_out[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(10),
      I1 => send_second_reg_n_0,
      I2 => data_reg(90),
      O => p_1_in(10)
    );
\data_out[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(11),
      I1 => send_second_reg_n_0,
      I2 => data_reg(91),
      O => p_1_in(11)
    );
\data_out[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(12),
      I1 => send_second_reg_n_0,
      I2 => data_reg(92),
      O => p_1_in(12)
    );
\data_out[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(13),
      I1 => send_second_reg_n_0,
      I2 => data_reg(93),
      O => p_1_in(13)
    );
\data_out[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(14),
      I1 => send_second_reg_n_0,
      I2 => data_reg(94),
      O => p_1_in(14)
    );
\data_out[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(15),
      I1 => send_second_reg_n_0,
      I2 => data_reg(95),
      O => p_1_in(15)
    );
\data_out[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(16),
      I1 => send_second_reg_n_0,
      I2 => data_reg(96),
      O => p_1_in(16)
    );
\data_out[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(17),
      I1 => send_second_reg_n_0,
      I2 => data_reg(97),
      O => p_1_in(17)
    );
\data_out[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(18),
      I1 => send_second_reg_n_0,
      I2 => data_reg(98),
      O => p_1_in(18)
    );
\data_out[19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(19),
      I1 => send_second_reg_n_0,
      I2 => data_reg(99),
      O => p_1_in(19)
    );
\data_out[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(1),
      I1 => send_second_reg_n_0,
      I2 => data_reg(81),
      O => p_1_in(1)
    );
\data_out[20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(20),
      I1 => send_second_reg_n_0,
      I2 => data_reg(100),
      O => p_1_in(20)
    );
\data_out[21]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(21),
      I1 => send_second_reg_n_0,
      I2 => data_reg(101),
      O => p_1_in(21)
    );
\data_out[22]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(22),
      I1 => send_second_reg_n_0,
      I2 => data_reg(102),
      O => p_1_in(22)
    );
\data_out[23]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(23),
      I1 => send_second_reg_n_0,
      I2 => data_reg(103),
      O => p_1_in(23)
    );
\data_out[24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(24),
      I1 => send_second_reg_n_0,
      I2 => data_reg(104),
      O => p_1_in(24)
    );
\data_out[25]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(25),
      I1 => send_second_reg_n_0,
      I2 => data_reg(105),
      O => p_1_in(25)
    );
\data_out[26]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(26),
      I1 => send_second_reg_n_0,
      I2 => data_reg(106),
      O => p_1_in(26)
    );
\data_out[27]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(27),
      I1 => send_second_reg_n_0,
      I2 => data_reg(107),
      O => p_1_in(27)
    );
\data_out[28]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(28),
      I1 => send_second_reg_n_0,
      I2 => data_reg(108),
      O => p_1_in(28)
    );
\data_out[29]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(29),
      I1 => send_second_reg_n_0,
      I2 => data_reg(109),
      O => p_1_in(29)
    );
\data_out[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(2),
      I1 => send_second_reg_n_0,
      I2 => data_reg(82),
      O => p_1_in(2)
    );
\data_out[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(30),
      I1 => send_second_reg_n_0,
      I2 => data_reg(110),
      O => p_1_in(30)
    );
\data_out[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(31),
      I1 => send_second_reg_n_0,
      I2 => data_reg(111),
      O => p_1_in(31)
    );
\data_out[32]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(32),
      I1 => send_second_reg_n_0,
      I2 => data_reg(112),
      O => p_1_in(32)
    );
\data_out[33]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(33),
      I1 => send_second_reg_n_0,
      I2 => data_reg(113),
      O => p_1_in(33)
    );
\data_out[34]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(34),
      I1 => send_second_reg_n_0,
      I2 => data_reg(114),
      O => p_1_in(34)
    );
\data_out[35]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(35),
      I1 => send_second_reg_n_0,
      I2 => data_reg(115),
      O => p_1_in(35)
    );
\data_out[36]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(36),
      I1 => send_second_reg_n_0,
      I2 => data_reg(116),
      O => p_1_in(36)
    );
\data_out[37]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(37),
      I1 => send_second_reg_n_0,
      I2 => data_reg(117),
      O => p_1_in(37)
    );
\data_out[38]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(38),
      I1 => send_second_reg_n_0,
      I2 => data_reg(118),
      O => p_1_in(38)
    );
\data_out[39]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(39),
      I1 => send_second_reg_n_0,
      I2 => data_reg(119),
      O => p_1_in(39)
    );
\data_out[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(3),
      I1 => send_second_reg_n_0,
      I2 => data_reg(83),
      O => p_1_in(3)
    );
\data_out[40]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(40),
      I1 => send_second_reg_n_0,
      I2 => data_reg(120),
      O => p_1_in(40)
    );
\data_out[41]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(41),
      I1 => send_second_reg_n_0,
      I2 => data_reg(121),
      O => p_1_in(41)
    );
\data_out[42]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(42),
      I1 => send_second_reg_n_0,
      I2 => data_reg(122),
      O => p_1_in(42)
    );
\data_out[43]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(43),
      I1 => send_second_reg_n_0,
      I2 => data_reg(123),
      O => p_1_in(43)
    );
\data_out[44]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(44),
      I1 => send_second_reg_n_0,
      I2 => data_reg(124),
      O => p_1_in(44)
    );
\data_out[45]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(45),
      I1 => send_second_reg_n_0,
      I2 => data_reg(125),
      O => p_1_in(45)
    );
\data_out[46]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(46),
      I1 => send_second_reg_n_0,
      I2 => data_reg(126),
      O => p_1_in(46)
    );
\data_out[47]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(47),
      I1 => send_second_reg_n_0,
      I2 => data_reg(127),
      O => p_1_in(47)
    );
\data_out[48]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(48),
      I1 => send_second_reg_n_0,
      I2 => data_reg(128),
      O => p_1_in(48)
    );
\data_out[49]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(49),
      I1 => send_second_reg_n_0,
      I2 => data_reg(129),
      O => p_1_in(49)
    );
\data_out[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(4),
      I1 => send_second_reg_n_0,
      I2 => data_reg(84),
      O => p_1_in(4)
    );
\data_out[50]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(50),
      I1 => send_second_reg_n_0,
      I2 => data_reg(130),
      O => p_1_in(50)
    );
\data_out[51]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(51),
      I1 => send_second_reg_n_0,
      I2 => data_reg(131),
      O => p_1_in(51)
    );
\data_out[52]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(52),
      I1 => send_second_reg_n_0,
      I2 => data_reg(132),
      O => p_1_in(52)
    );
\data_out[53]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(53),
      I1 => send_second_reg_n_0,
      I2 => data_reg(133),
      O => p_1_in(53)
    );
\data_out[54]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(54),
      I1 => send_second_reg_n_0,
      I2 => data_reg(134),
      O => p_1_in(54)
    );
\data_out[55]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(55),
      I1 => send_second_reg_n_0,
      I2 => data_reg(135),
      O => p_1_in(55)
    );
\data_out[56]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(56),
      I1 => send_second_reg_n_0,
      I2 => data_reg(136),
      O => p_1_in(56)
    );
\data_out[57]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(57),
      I1 => send_second_reg_n_0,
      I2 => data_reg(137),
      O => p_1_in(57)
    );
\data_out[58]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(58),
      I1 => send_second_reg_n_0,
      I2 => data_reg(138),
      O => p_1_in(58)
    );
\data_out[59]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(59),
      I1 => send_second_reg_n_0,
      I2 => data_reg(139),
      O => p_1_in(59)
    );
\data_out[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(5),
      I1 => send_second_reg_n_0,
      I2 => data_reg(85),
      O => p_1_in(5)
    );
\data_out[60]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(60),
      I1 => send_second_reg_n_0,
      I2 => data_reg(140),
      O => p_1_in(60)
    );
\data_out[61]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(61),
      I1 => send_second_reg_n_0,
      I2 => data_reg(141),
      O => p_1_in(61)
    );
\data_out[62]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(62),
      I1 => send_second_reg_n_0,
      I2 => data_reg(142),
      O => p_1_in(62)
    );
\data_out[63]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(63),
      I1 => send_second_reg_n_0,
      I2 => data_reg(143),
      O => p_1_in(63)
    );
\data_out[64]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(64),
      I1 => send_second_reg_n_0,
      I2 => data_reg(144),
      O => p_1_in(64)
    );
\data_out[65]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(65),
      I1 => send_second_reg_n_0,
      I2 => data_reg(145),
      O => p_1_in(65)
    );
\data_out[66]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(66),
      I1 => send_second_reg_n_0,
      I2 => data_reg(146),
      O => p_1_in(66)
    );
\data_out[67]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(67),
      I1 => send_second_reg_n_0,
      I2 => data_reg(147),
      O => p_1_in(67)
    );
\data_out[68]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(68),
      I1 => send_second_reg_n_0,
      I2 => data_reg(148),
      O => p_1_in(68)
    );
\data_out[69]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(69),
      I1 => send_second_reg_n_0,
      I2 => data_reg(149),
      O => p_1_in(69)
    );
\data_out[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(6),
      I1 => send_second_reg_n_0,
      I2 => data_reg(86),
      O => p_1_in(6)
    );
\data_out[70]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(70),
      I1 => send_second_reg_n_0,
      I2 => data_reg(150),
      O => p_1_in(70)
    );
\data_out[71]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(71),
      I1 => send_second_reg_n_0,
      I2 => data_reg(151),
      O => p_1_in(71)
    );
\data_out[72]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(72),
      I1 => send_second_reg_n_0,
      I2 => data_reg(152),
      O => p_1_in(72)
    );
\data_out[73]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(73),
      I1 => send_second_reg_n_0,
      I2 => data_reg(153),
      O => p_1_in(73)
    );
\data_out[74]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(74),
      I1 => send_second_reg_n_0,
      I2 => data_reg(154),
      O => p_1_in(74)
    );
\data_out[75]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(75),
      I1 => send_second_reg_n_0,
      I2 => data_reg(155),
      O => p_1_in(75)
    );
\data_out[76]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(76),
      I1 => send_second_reg_n_0,
      I2 => data_reg(156),
      O => p_1_in(76)
    );
\data_out[77]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(77),
      I1 => send_second_reg_n_0,
      I2 => data_reg(157),
      O => p_1_in(77)
    );
\data_out[78]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(78),
      I1 => send_second_reg_n_0,
      I2 => data_reg(158),
      O => p_1_in(78)
    );
\data_out[79]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BE"
    )
        port map (
      I0 => send_second_reg_n_0,
      I1 => req_toggle,
      I2 => req_seen,
      O => \data_out[79]_i_1_n_0\
    );
\data_out[79]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(79),
      I1 => send_second_reg_n_0,
      I2 => data_reg(159),
      O => p_1_in(79)
    );
\data_out[79]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => \data_out[79]_i_3_n_0\
    );
\data_out[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(7),
      I1 => send_second_reg_n_0,
      I2 => data_reg(87),
      O => p_1_in(7)
    );
\data_out[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(8),
      I1 => send_second_reg_n_0,
      I2 => data_reg(88),
      O => p_1_in(8)
    );
\data_out[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => data_reg(9),
      I1 => send_second_reg_n_0,
      I2 => data_reg(89),
      O => p_1_in(9)
    );
\data_out_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(0),
      Q => data_out(0)
    );
\data_out_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(10),
      Q => data_out(10)
    );
\data_out_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(11),
      Q => data_out(11)
    );
\data_out_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(12),
      Q => data_out(12)
    );
\data_out_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(13),
      Q => data_out(13)
    );
\data_out_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(14),
      Q => data_out(14)
    );
\data_out_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(15),
      Q => data_out(15)
    );
\data_out_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(16),
      Q => data_out(16)
    );
\data_out_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(17),
      Q => data_out(17)
    );
\data_out_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(18),
      Q => data_out(18)
    );
\data_out_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(19),
      Q => data_out(19)
    );
\data_out_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(1),
      Q => data_out(1)
    );
\data_out_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(20),
      Q => data_out(20)
    );
\data_out_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(21),
      Q => data_out(21)
    );
\data_out_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(22),
      Q => data_out(22)
    );
\data_out_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(23),
      Q => data_out(23)
    );
\data_out_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(24),
      Q => data_out(24)
    );
\data_out_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(25),
      Q => data_out(25)
    );
\data_out_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(26),
      Q => data_out(26)
    );
\data_out_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(27),
      Q => data_out(27)
    );
\data_out_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(28),
      Q => data_out(28)
    );
\data_out_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(29),
      Q => data_out(29)
    );
\data_out_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(2),
      Q => data_out(2)
    );
\data_out_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(30),
      Q => data_out(30)
    );
\data_out_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(31),
      Q => data_out(31)
    );
\data_out_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(32),
      Q => data_out(32)
    );
\data_out_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(33),
      Q => data_out(33)
    );
\data_out_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(34),
      Q => data_out(34)
    );
\data_out_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(35),
      Q => data_out(35)
    );
\data_out_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(36),
      Q => data_out(36)
    );
\data_out_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(37),
      Q => data_out(37)
    );
\data_out_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(38),
      Q => data_out(38)
    );
\data_out_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(39),
      Q => data_out(39)
    );
\data_out_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(3),
      Q => data_out(3)
    );
\data_out_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(40),
      Q => data_out(40)
    );
\data_out_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(41),
      Q => data_out(41)
    );
\data_out_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(42),
      Q => data_out(42)
    );
\data_out_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(43),
      Q => data_out(43)
    );
\data_out_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(44),
      Q => data_out(44)
    );
\data_out_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(45),
      Q => data_out(45)
    );
\data_out_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(46),
      Q => data_out(46)
    );
\data_out_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(47),
      Q => data_out(47)
    );
\data_out_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(48),
      Q => data_out(48)
    );
\data_out_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(49),
      Q => data_out(49)
    );
\data_out_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(4),
      Q => data_out(4)
    );
\data_out_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(50),
      Q => data_out(50)
    );
\data_out_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(51),
      Q => data_out(51)
    );
\data_out_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(52),
      Q => data_out(52)
    );
\data_out_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(53),
      Q => data_out(53)
    );
\data_out_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(54),
      Q => data_out(54)
    );
\data_out_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(55),
      Q => data_out(55)
    );
\data_out_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(56),
      Q => data_out(56)
    );
\data_out_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(57),
      Q => data_out(57)
    );
\data_out_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(58),
      Q => data_out(58)
    );
\data_out_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(59),
      Q => data_out(59)
    );
\data_out_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(5),
      Q => data_out(5)
    );
\data_out_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(60),
      Q => data_out(60)
    );
\data_out_reg[61]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(61),
      Q => data_out(61)
    );
\data_out_reg[62]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(62),
      Q => data_out(62)
    );
\data_out_reg[63]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(63),
      Q => data_out(63)
    );
\data_out_reg[64]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(64),
      Q => data_out(64)
    );
\data_out_reg[65]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(65),
      Q => data_out(65)
    );
\data_out_reg[66]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(66),
      Q => data_out(66)
    );
\data_out_reg[67]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(67),
      Q => data_out(67)
    );
\data_out_reg[68]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(68),
      Q => data_out(68)
    );
\data_out_reg[69]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(69),
      Q => data_out(69)
    );
\data_out_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(6),
      Q => data_out(6)
    );
\data_out_reg[70]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(70),
      Q => data_out(70)
    );
\data_out_reg[71]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(71),
      Q => data_out(71)
    );
\data_out_reg[72]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(72),
      Q => data_out(72)
    );
\data_out_reg[73]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(73),
      Q => data_out(73)
    );
\data_out_reg[74]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(74),
      Q => data_out(74)
    );
\data_out_reg[75]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(75),
      Q => data_out(75)
    );
\data_out_reg[76]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(76),
      Q => data_out(76)
    );
\data_out_reg[77]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(77),
      Q => data_out(77)
    );
\data_out_reg[78]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(78),
      Q => data_out(78)
    );
\data_out_reg[79]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(79),
      Q => data_out(79)
    );
\data_out_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(7),
      Q => data_out(7)
    );
\data_out_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(8),
      Q => data_out(8)
    );
\data_out_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_1_in(9),
      Q => data_out(9)
    );
\data_reg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(0),
      Q => data_reg(0)
    );
\data_reg_reg[100]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(100),
      Q => data_reg(100)
    );
\data_reg_reg[101]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(101),
      Q => data_reg(101)
    );
\data_reg_reg[102]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(102),
      Q => data_reg(102)
    );
\data_reg_reg[103]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(103),
      Q => data_reg(103)
    );
\data_reg_reg[104]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(104),
      Q => data_reg(104)
    );
\data_reg_reg[105]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(105),
      Q => data_reg(105)
    );
\data_reg_reg[106]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(106),
      Q => data_reg(106)
    );
\data_reg_reg[107]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(107),
      Q => data_reg(107)
    );
\data_reg_reg[108]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(108),
      Q => data_reg(108)
    );
\data_reg_reg[109]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(109),
      Q => data_reg(109)
    );
\data_reg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(10),
      Q => data_reg(10)
    );
\data_reg_reg[110]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(110),
      Q => data_reg(110)
    );
\data_reg_reg[111]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(111),
      Q => data_reg(111)
    );
\data_reg_reg[112]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(112),
      Q => data_reg(112)
    );
\data_reg_reg[113]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(113),
      Q => data_reg(113)
    );
\data_reg_reg[114]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(114),
      Q => data_reg(114)
    );
\data_reg_reg[115]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(115),
      Q => data_reg(115)
    );
\data_reg_reg[116]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(116),
      Q => data_reg(116)
    );
\data_reg_reg[117]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(117),
      Q => data_reg(117)
    );
\data_reg_reg[118]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(118),
      Q => data_reg(118)
    );
\data_reg_reg[119]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(119),
      Q => data_reg(119)
    );
\data_reg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(11),
      Q => data_reg(11)
    );
\data_reg_reg[120]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(120),
      Q => data_reg(120)
    );
\data_reg_reg[121]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(121),
      Q => data_reg(121)
    );
\data_reg_reg[122]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(122),
      Q => data_reg(122)
    );
\data_reg_reg[123]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(123),
      Q => data_reg(123)
    );
\data_reg_reg[124]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(124),
      Q => data_reg(124)
    );
\data_reg_reg[125]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(125),
      Q => data_reg(125)
    );
\data_reg_reg[126]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(126),
      Q => data_reg(126)
    );
\data_reg_reg[127]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(127),
      Q => data_reg(127)
    );
\data_reg_reg[128]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(128),
      Q => data_reg(128)
    );
\data_reg_reg[129]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(129),
      Q => data_reg(129)
    );
\data_reg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(12),
      Q => data_reg(12)
    );
\data_reg_reg[130]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(130),
      Q => data_reg(130)
    );
\data_reg_reg[131]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(131),
      Q => data_reg(131)
    );
\data_reg_reg[132]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(132),
      Q => data_reg(132)
    );
\data_reg_reg[133]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(133),
      Q => data_reg(133)
    );
\data_reg_reg[134]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(134),
      Q => data_reg(134)
    );
\data_reg_reg[135]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(135),
      Q => data_reg(135)
    );
\data_reg_reg[136]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(136),
      Q => data_reg(136)
    );
\data_reg_reg[137]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(137),
      Q => data_reg(137)
    );
\data_reg_reg[138]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(138),
      Q => data_reg(138)
    );
\data_reg_reg[139]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(139),
      Q => data_reg(139)
    );
\data_reg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(13),
      Q => data_reg(13)
    );
\data_reg_reg[140]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(140),
      Q => data_reg(140)
    );
\data_reg_reg[141]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(141),
      Q => data_reg(141)
    );
\data_reg_reg[142]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(142),
      Q => data_reg(142)
    );
\data_reg_reg[143]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(143),
      Q => data_reg(143)
    );
\data_reg_reg[144]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(144),
      Q => data_reg(144)
    );
\data_reg_reg[145]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(145),
      Q => data_reg(145)
    );
\data_reg_reg[146]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(146),
      Q => data_reg(146)
    );
\data_reg_reg[147]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(147),
      Q => data_reg(147)
    );
\data_reg_reg[148]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(148),
      Q => data_reg(148)
    );
\data_reg_reg[149]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(149),
      Q => data_reg(149)
    );
\data_reg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(14),
      Q => data_reg(14)
    );
\data_reg_reg[150]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(150),
      Q => data_reg(150)
    );
\data_reg_reg[151]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(151),
      Q => data_reg(151)
    );
\data_reg_reg[152]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(152),
      Q => data_reg(152)
    );
\data_reg_reg[153]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(153),
      Q => data_reg(153)
    );
\data_reg_reg[154]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(154),
      Q => data_reg(154)
    );
\data_reg_reg[155]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(155),
      Q => data_reg(155)
    );
\data_reg_reg[156]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(156),
      Q => data_reg(156)
    );
\data_reg_reg[157]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(157),
      Q => data_reg(157)
    );
\data_reg_reg[158]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(158),
      Q => data_reg(158)
    );
\data_reg_reg[159]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(159),
      Q => data_reg(159)
    );
\data_reg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(15),
      Q => data_reg(15)
    );
\data_reg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(16),
      Q => data_reg(16)
    );
\data_reg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(17),
      Q => data_reg(17)
    );
\data_reg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(18),
      Q => data_reg(18)
    );
\data_reg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(19),
      Q => data_reg(19)
    );
\data_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(1),
      Q => data_reg(1)
    );
\data_reg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(20),
      Q => data_reg(20)
    );
\data_reg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(21),
      Q => data_reg(21)
    );
\data_reg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(22),
      Q => data_reg(22)
    );
\data_reg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(23),
      Q => data_reg(23)
    );
\data_reg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(24),
      Q => data_reg(24)
    );
\data_reg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(25),
      Q => data_reg(25)
    );
\data_reg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(26),
      Q => data_reg(26)
    );
\data_reg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(27),
      Q => data_reg(27)
    );
\data_reg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(28),
      Q => data_reg(28)
    );
\data_reg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(29),
      Q => data_reg(29)
    );
\data_reg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(2),
      Q => data_reg(2)
    );
\data_reg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(30),
      Q => data_reg(30)
    );
\data_reg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(31),
      Q => data_reg(31)
    );
\data_reg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(32),
      Q => data_reg(32)
    );
\data_reg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(33),
      Q => data_reg(33)
    );
\data_reg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(34),
      Q => data_reg(34)
    );
\data_reg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(35),
      Q => data_reg(35)
    );
\data_reg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(36),
      Q => data_reg(36)
    );
\data_reg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(37),
      Q => data_reg(37)
    );
\data_reg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(38),
      Q => data_reg(38)
    );
\data_reg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(39),
      Q => data_reg(39)
    );
\data_reg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(3),
      Q => data_reg(3)
    );
\data_reg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(40),
      Q => data_reg(40)
    );
\data_reg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(41),
      Q => data_reg(41)
    );
\data_reg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(42),
      Q => data_reg(42)
    );
\data_reg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(43),
      Q => data_reg(43)
    );
\data_reg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(44),
      Q => data_reg(44)
    );
\data_reg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(45),
      Q => data_reg(45)
    );
\data_reg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(46),
      Q => data_reg(46)
    );
\data_reg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(47),
      Q => data_reg(47)
    );
\data_reg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(48),
      Q => data_reg(48)
    );
\data_reg_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(49),
      Q => data_reg(49)
    );
\data_reg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(4),
      Q => data_reg(4)
    );
\data_reg_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(50),
      Q => data_reg(50)
    );
\data_reg_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(51),
      Q => data_reg(51)
    );
\data_reg_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(52),
      Q => data_reg(52)
    );
\data_reg_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(53),
      Q => data_reg(53)
    );
\data_reg_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(54),
      Q => data_reg(54)
    );
\data_reg_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(55),
      Q => data_reg(55)
    );
\data_reg_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(56),
      Q => data_reg(56)
    );
\data_reg_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(57),
      Q => data_reg(57)
    );
\data_reg_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(58),
      Q => data_reg(58)
    );
\data_reg_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(59),
      Q => data_reg(59)
    );
\data_reg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(5),
      Q => data_reg(5)
    );
\data_reg_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(60),
      Q => data_reg(60)
    );
\data_reg_reg[61]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(61),
      Q => data_reg(61)
    );
\data_reg_reg[62]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(62),
      Q => data_reg(62)
    );
\data_reg_reg[63]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(63),
      Q => data_reg(63)
    );
\data_reg_reg[64]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(64),
      Q => data_reg(64)
    );
\data_reg_reg[65]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(65),
      Q => data_reg(65)
    );
\data_reg_reg[66]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(66),
      Q => data_reg(66)
    );
\data_reg_reg[67]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(67),
      Q => data_reg(67)
    );
\data_reg_reg[68]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(68),
      Q => data_reg(68)
    );
\data_reg_reg[69]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(69),
      Q => data_reg(69)
    );
\data_reg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(6),
      Q => data_reg(6)
    );
\data_reg_reg[70]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(70),
      Q => data_reg(70)
    );
\data_reg_reg[71]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(71),
      Q => data_reg(71)
    );
\data_reg_reg[72]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(72),
      Q => data_reg(72)
    );
\data_reg_reg[73]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(73),
      Q => data_reg(73)
    );
\data_reg_reg[74]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(74),
      Q => data_reg(74)
    );
\data_reg_reg[75]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(75),
      Q => data_reg(75)
    );
\data_reg_reg[76]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(76),
      Q => data_reg(76)
    );
\data_reg_reg[77]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(77),
      Q => data_reg(77)
    );
\data_reg_reg[78]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(78),
      Q => data_reg(78)
    );
\data_reg_reg[79]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(79),
      Q => data_reg(79)
    );
\data_reg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(7),
      Q => data_reg(7)
    );
\data_reg_reg[80]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(80),
      Q => data_reg(80)
    );
\data_reg_reg[81]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(81),
      Q => data_reg(81)
    );
\data_reg_reg[82]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(82),
      Q => data_reg(82)
    );
\data_reg_reg[83]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(83),
      Q => data_reg(83)
    );
\data_reg_reg[84]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(84),
      Q => data_reg(84)
    );
\data_reg_reg[85]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(85),
      Q => data_reg(85)
    );
\data_reg_reg[86]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(86),
      Q => data_reg(86)
    );
\data_reg_reg[87]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(87),
      Q => data_reg(87)
    );
\data_reg_reg[88]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(88),
      Q => data_reg(88)
    );
\data_reg_reg[89]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(89),
      Q => data_reg(89)
    );
\data_reg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(8),
      Q => data_reg(8)
    );
\data_reg_reg[90]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(90),
      Q => data_reg(90)
    );
\data_reg_reg[91]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(91),
      Q => data_reg(91)
    );
\data_reg_reg[92]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(92),
      Q => data_reg(92)
    );
\data_reg_reg[93]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(93),
      Q => data_reg(93)
    );
\data_reg_reg[94]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(94),
      Q => data_reg(94)
    );
\data_reg_reg[95]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(95),
      Q => data_reg(95)
    );
\data_reg_reg[96]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(96),
      Q => data_reg(96)
    );
\data_reg_reg[97]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(97),
      Q => data_reg(97)
    );
\data_reg_reg[98]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(98),
      Q => data_reg(98)
    );
\data_reg_reg[99]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(99),
      Q => data_reg(99)
    );
\data_reg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => data_in(9),
      Q => data_reg(9)
    );
data_valid_out_reg: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => '1',
      CLR => \data_out[79]_i_3_n_0\,
      D => \data_out[79]_i_1_n_0\,
      Q => data_valid_out
    );
req_seen_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"CA"
    )
        port map (
      I0 => req_toggle,
      I1 => req_seen,
      I2 => send_second_reg_n_0,
      O => req_seen_i_1_n_0
    );
req_seen_reg: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => '1',
      CLR => \data_out[79]_i_3_n_0\,
      D => req_seen_i_1_n_0,
      Q => req_seen
    );
req_toggle_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => req_toggle,
      O => p_0_in
    );
req_toggle_reg: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => data_valid,
      CLR => \data_out[79]_i_3_n_0\,
      D => p_0_in,
      Q => req_toggle
    );
send_second_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => req_toggle,
      I1 => req_seen,
      I2 => send_second_reg_n_0,
      O => req_seen_0
    );
send_second_reg: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \data_out[79]_i_1_n_0\,
      CLR => \data_out[79]_i_3_n_0\,
      D => req_seen_0,
      Q => send_second_reg_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_cpri_cpri_tx_160to80_0_0 is
  port (
    clk_160 : in STD_LOGIC;
    clk_80 : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    data_in : in STD_LOGIC_VECTOR ( 159 downto 0 );
    data_valid : in STD_LOGIC;
    data_out : out STD_LOGIC_VECTOR ( 79 downto 0 );
    data_valid_out : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of full_cpri_cpri_tx_160to80_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of full_cpri_cpri_tx_160to80_0_0 : entity is "full_cpri_cpri_tx_160to80_0_0,cpri_tx_160to80,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of full_cpri_cpri_tx_160to80_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of full_cpri_cpri_tx_160to80_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of full_cpri_cpri_tx_160to80_0_0 : entity is "cpri_tx_160to80,Vivado 2022.2";
end full_cpri_cpri_tx_160to80_0_0;

architecture STRUCTURE of full_cpri_cpri_tx_160to80_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.full_cpri_cpri_tx_160to80_0_0_cpri_tx_160to80
     port map (
      clk_160 => clk_160,
      clk_80 => clk_80,
      data_in(159 downto 0) => data_in(159 downto 0),
      data_out(79 downto 0) => data_out(79 downto 0),
      data_valid => data_valid,
      data_valid_out => data_valid_out,
      rst_n => rst_n
    );
end STRUCTURE;
