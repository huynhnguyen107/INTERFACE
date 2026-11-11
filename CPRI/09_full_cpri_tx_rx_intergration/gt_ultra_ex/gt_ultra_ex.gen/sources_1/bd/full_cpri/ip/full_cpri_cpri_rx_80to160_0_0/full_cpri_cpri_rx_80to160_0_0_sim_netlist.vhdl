-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Wed Nov 11 11:07:16 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {d:/FPGA/Vivaldo
--               Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_cpri_rx_80to160_0_0/full_cpri_cpri_rx_80to160_0_0_sim_netlist.vhdl}
-- Design      : full_cpri_cpri_rx_80to160_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_cpri_cpri_rx_80to160_0_0_cpri_rx_80to160 is
  port (
    data_out : out STD_LOGIC_VECTOR ( 159 downto 0 );
    data_valid : out STD_LOGIC;
    data_valid_in : in STD_LOGIC;
    clk_160 : in STD_LOGIC;
    data_in : in STD_LOGIC_VECTOR ( 79 downto 0 );
    clk_80 : in STD_LOGIC;
    rst_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_cpri_cpri_rx_80to160_0_0_cpri_rx_80to160 : entity is "cpri_rx_80to160";
end full_cpri_cpri_rx_80to160_0_0_cpri_rx_80to160;

architecture STRUCTURE of full_cpri_cpri_rx_80to160_0_0_cpri_rx_80to160 is
  signal \data_out[159]_i_1_n_0\ : STD_LOGIC;
  signal \data_out[159]_i_2_n_0\ : STD_LOGIC;
  signal data_reg : STD_LOGIC_VECTOR ( 159 downto 0 );
  signal first_half : STD_LOGIC_VECTOR ( 79 downto 0 );
  signal \first_half[79]_i_1_n_0\ : STD_LOGIC;
  signal phase : STD_LOGIC;
  signal phase_i_1_n_0 : STD_LOGIC;
  signal word_seen : STD_LOGIC;
  signal word_toggle : STD_LOGIC;
  signal word_toggle_0 : STD_LOGIC;
  signal word_toggle_i_1_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of phase_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of word_toggle_i_1 : label is "soft_lutpair0";
begin
\data_out[159]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => word_seen,
      I1 => word_toggle,
      O => \data_out[159]_i_1_n_0\
    );
\data_out[159]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => \data_out[159]_i_2_n_0\
    );
\data_out_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(0),
      Q => data_out(0)
    );
\data_out_reg[100]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(100),
      Q => data_out(100)
    );
\data_out_reg[101]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(101),
      Q => data_out(101)
    );
\data_out_reg[102]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(102),
      Q => data_out(102)
    );
\data_out_reg[103]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(103),
      Q => data_out(103)
    );
\data_out_reg[104]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(104),
      Q => data_out(104)
    );
\data_out_reg[105]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(105),
      Q => data_out(105)
    );
\data_out_reg[106]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(106),
      Q => data_out(106)
    );
\data_out_reg[107]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(107),
      Q => data_out(107)
    );
\data_out_reg[108]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(108),
      Q => data_out(108)
    );
\data_out_reg[109]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(109),
      Q => data_out(109)
    );
\data_out_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(10),
      Q => data_out(10)
    );
\data_out_reg[110]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(110),
      Q => data_out(110)
    );
\data_out_reg[111]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(111),
      Q => data_out(111)
    );
\data_out_reg[112]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(112),
      Q => data_out(112)
    );
\data_out_reg[113]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(113),
      Q => data_out(113)
    );
\data_out_reg[114]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(114),
      Q => data_out(114)
    );
\data_out_reg[115]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(115),
      Q => data_out(115)
    );
\data_out_reg[116]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(116),
      Q => data_out(116)
    );
\data_out_reg[117]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(117),
      Q => data_out(117)
    );
\data_out_reg[118]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(118),
      Q => data_out(118)
    );
\data_out_reg[119]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(119),
      Q => data_out(119)
    );
\data_out_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(11),
      Q => data_out(11)
    );
\data_out_reg[120]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(120),
      Q => data_out(120)
    );
\data_out_reg[121]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(121),
      Q => data_out(121)
    );
\data_out_reg[122]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(122),
      Q => data_out(122)
    );
\data_out_reg[123]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(123),
      Q => data_out(123)
    );
\data_out_reg[124]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(124),
      Q => data_out(124)
    );
\data_out_reg[125]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(125),
      Q => data_out(125)
    );
\data_out_reg[126]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(126),
      Q => data_out(126)
    );
\data_out_reg[127]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(127),
      Q => data_out(127)
    );
\data_out_reg[128]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(128),
      Q => data_out(128)
    );
\data_out_reg[129]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(129),
      Q => data_out(129)
    );
\data_out_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(12),
      Q => data_out(12)
    );
\data_out_reg[130]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(130),
      Q => data_out(130)
    );
\data_out_reg[131]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(131),
      Q => data_out(131)
    );
\data_out_reg[132]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(132),
      Q => data_out(132)
    );
\data_out_reg[133]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(133),
      Q => data_out(133)
    );
\data_out_reg[134]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(134),
      Q => data_out(134)
    );
\data_out_reg[135]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(135),
      Q => data_out(135)
    );
\data_out_reg[136]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(136),
      Q => data_out(136)
    );
\data_out_reg[137]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(137),
      Q => data_out(137)
    );
\data_out_reg[138]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(138),
      Q => data_out(138)
    );
\data_out_reg[139]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(139),
      Q => data_out(139)
    );
\data_out_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(13),
      Q => data_out(13)
    );
\data_out_reg[140]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(140),
      Q => data_out(140)
    );
\data_out_reg[141]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(141),
      Q => data_out(141)
    );
\data_out_reg[142]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(142),
      Q => data_out(142)
    );
\data_out_reg[143]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(143),
      Q => data_out(143)
    );
\data_out_reg[144]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(144),
      Q => data_out(144)
    );
\data_out_reg[145]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(145),
      Q => data_out(145)
    );
\data_out_reg[146]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(146),
      Q => data_out(146)
    );
\data_out_reg[147]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(147),
      Q => data_out(147)
    );
\data_out_reg[148]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(148),
      Q => data_out(148)
    );
\data_out_reg[149]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(149),
      Q => data_out(149)
    );
\data_out_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(14),
      Q => data_out(14)
    );
\data_out_reg[150]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(150),
      Q => data_out(150)
    );
\data_out_reg[151]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(151),
      Q => data_out(151)
    );
\data_out_reg[152]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(152),
      Q => data_out(152)
    );
\data_out_reg[153]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(153),
      Q => data_out(153)
    );
\data_out_reg[154]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(154),
      Q => data_out(154)
    );
\data_out_reg[155]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(155),
      Q => data_out(155)
    );
\data_out_reg[156]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(156),
      Q => data_out(156)
    );
\data_out_reg[157]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(157),
      Q => data_out(157)
    );
\data_out_reg[158]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(158),
      Q => data_out(158)
    );
\data_out_reg[159]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(159),
      Q => data_out(159)
    );
\data_out_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(15),
      Q => data_out(15)
    );
\data_out_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(16),
      Q => data_out(16)
    );
\data_out_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(17),
      Q => data_out(17)
    );
\data_out_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(18),
      Q => data_out(18)
    );
\data_out_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(19),
      Q => data_out(19)
    );
\data_out_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(1),
      Q => data_out(1)
    );
\data_out_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(20),
      Q => data_out(20)
    );
\data_out_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(21),
      Q => data_out(21)
    );
\data_out_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(22),
      Q => data_out(22)
    );
\data_out_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(23),
      Q => data_out(23)
    );
\data_out_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(24),
      Q => data_out(24)
    );
\data_out_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(25),
      Q => data_out(25)
    );
\data_out_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(26),
      Q => data_out(26)
    );
\data_out_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(27),
      Q => data_out(27)
    );
\data_out_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(28),
      Q => data_out(28)
    );
\data_out_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(29),
      Q => data_out(29)
    );
\data_out_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(2),
      Q => data_out(2)
    );
\data_out_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(30),
      Q => data_out(30)
    );
\data_out_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(31),
      Q => data_out(31)
    );
\data_out_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(32),
      Q => data_out(32)
    );
\data_out_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(33),
      Q => data_out(33)
    );
\data_out_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(34),
      Q => data_out(34)
    );
\data_out_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(35),
      Q => data_out(35)
    );
\data_out_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(36),
      Q => data_out(36)
    );
\data_out_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(37),
      Q => data_out(37)
    );
\data_out_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(38),
      Q => data_out(38)
    );
\data_out_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(39),
      Q => data_out(39)
    );
\data_out_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(3),
      Q => data_out(3)
    );
\data_out_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(40),
      Q => data_out(40)
    );
\data_out_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(41),
      Q => data_out(41)
    );
\data_out_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(42),
      Q => data_out(42)
    );
\data_out_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(43),
      Q => data_out(43)
    );
\data_out_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(44),
      Q => data_out(44)
    );
\data_out_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(45),
      Q => data_out(45)
    );
\data_out_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(46),
      Q => data_out(46)
    );
\data_out_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(47),
      Q => data_out(47)
    );
\data_out_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(48),
      Q => data_out(48)
    );
\data_out_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(49),
      Q => data_out(49)
    );
\data_out_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(4),
      Q => data_out(4)
    );
\data_out_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(50),
      Q => data_out(50)
    );
\data_out_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(51),
      Q => data_out(51)
    );
\data_out_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(52),
      Q => data_out(52)
    );
\data_out_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(53),
      Q => data_out(53)
    );
\data_out_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(54),
      Q => data_out(54)
    );
\data_out_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(55),
      Q => data_out(55)
    );
\data_out_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(56),
      Q => data_out(56)
    );
\data_out_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(57),
      Q => data_out(57)
    );
\data_out_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(58),
      Q => data_out(58)
    );
\data_out_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(59),
      Q => data_out(59)
    );
\data_out_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(5),
      Q => data_out(5)
    );
\data_out_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(60),
      Q => data_out(60)
    );
\data_out_reg[61]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(61),
      Q => data_out(61)
    );
\data_out_reg[62]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(62),
      Q => data_out(62)
    );
\data_out_reg[63]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(63),
      Q => data_out(63)
    );
\data_out_reg[64]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(64),
      Q => data_out(64)
    );
\data_out_reg[65]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(65),
      Q => data_out(65)
    );
\data_out_reg[66]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(66),
      Q => data_out(66)
    );
\data_out_reg[67]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(67),
      Q => data_out(67)
    );
\data_out_reg[68]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(68),
      Q => data_out(68)
    );
\data_out_reg[69]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(69),
      Q => data_out(69)
    );
\data_out_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(6),
      Q => data_out(6)
    );
\data_out_reg[70]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(70),
      Q => data_out(70)
    );
\data_out_reg[71]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(71),
      Q => data_out(71)
    );
\data_out_reg[72]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(72),
      Q => data_out(72)
    );
\data_out_reg[73]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(73),
      Q => data_out(73)
    );
\data_out_reg[74]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(74),
      Q => data_out(74)
    );
\data_out_reg[75]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(75),
      Q => data_out(75)
    );
\data_out_reg[76]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(76),
      Q => data_out(76)
    );
\data_out_reg[77]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(77),
      Q => data_out(77)
    );
\data_out_reg[78]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(78),
      Q => data_out(78)
    );
\data_out_reg[79]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(79),
      Q => data_out(79)
    );
\data_out_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(7),
      Q => data_out(7)
    );
\data_out_reg[80]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(80),
      Q => data_out(80)
    );
\data_out_reg[81]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(81),
      Q => data_out(81)
    );
\data_out_reg[82]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(82),
      Q => data_out(82)
    );
\data_out_reg[83]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(83),
      Q => data_out(83)
    );
\data_out_reg[84]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(84),
      Q => data_out(84)
    );
\data_out_reg[85]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(85),
      Q => data_out(85)
    );
\data_out_reg[86]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(86),
      Q => data_out(86)
    );
\data_out_reg[87]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(87),
      Q => data_out(87)
    );
\data_out_reg[88]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(88),
      Q => data_out(88)
    );
\data_out_reg[89]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(89),
      Q => data_out(89)
    );
\data_out_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(8),
      Q => data_out(8)
    );
\data_out_reg[90]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(90),
      Q => data_out(90)
    );
\data_out_reg[91]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(91),
      Q => data_out(91)
    );
\data_out_reg[92]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(92),
      Q => data_out(92)
    );
\data_out_reg[93]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(93),
      Q => data_out(93)
    );
\data_out_reg[94]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(94),
      Q => data_out(94)
    );
\data_out_reg[95]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(95),
      Q => data_out(95)
    );
\data_out_reg[96]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(96),
      Q => data_out(96)
    );
\data_out_reg[97]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(97),
      Q => data_out(97)
    );
\data_out_reg[98]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(98),
      Q => data_out(98)
    );
\data_out_reg[99]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(99),
      Q => data_out(99)
    );
\data_out_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_reg(9),
      Q => data_out(9)
    );
\data_reg[159]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_valid_in,
      I1 => phase,
      O => word_toggle_0
    );
\data_reg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(0),
      Q => data_reg(0)
    );
\data_reg_reg[100]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(20),
      Q => data_reg(100)
    );
\data_reg_reg[101]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(21),
      Q => data_reg(101)
    );
\data_reg_reg[102]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(22),
      Q => data_reg(102)
    );
\data_reg_reg[103]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(23),
      Q => data_reg(103)
    );
\data_reg_reg[104]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(24),
      Q => data_reg(104)
    );
\data_reg_reg[105]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(25),
      Q => data_reg(105)
    );
\data_reg_reg[106]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(26),
      Q => data_reg(106)
    );
\data_reg_reg[107]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(27),
      Q => data_reg(107)
    );
\data_reg_reg[108]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(28),
      Q => data_reg(108)
    );
\data_reg_reg[109]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(29),
      Q => data_reg(109)
    );
\data_reg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(10),
      Q => data_reg(10)
    );
\data_reg_reg[110]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(30),
      Q => data_reg(110)
    );
\data_reg_reg[111]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(31),
      Q => data_reg(111)
    );
\data_reg_reg[112]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(32),
      Q => data_reg(112)
    );
\data_reg_reg[113]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(33),
      Q => data_reg(113)
    );
\data_reg_reg[114]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(34),
      Q => data_reg(114)
    );
\data_reg_reg[115]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(35),
      Q => data_reg(115)
    );
\data_reg_reg[116]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(36),
      Q => data_reg(116)
    );
\data_reg_reg[117]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(37),
      Q => data_reg(117)
    );
\data_reg_reg[118]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(38),
      Q => data_reg(118)
    );
\data_reg_reg[119]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(39),
      Q => data_reg(119)
    );
\data_reg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(11),
      Q => data_reg(11)
    );
\data_reg_reg[120]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(40),
      Q => data_reg(120)
    );
\data_reg_reg[121]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(41),
      Q => data_reg(121)
    );
\data_reg_reg[122]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(42),
      Q => data_reg(122)
    );
\data_reg_reg[123]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(43),
      Q => data_reg(123)
    );
\data_reg_reg[124]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(44),
      Q => data_reg(124)
    );
\data_reg_reg[125]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(45),
      Q => data_reg(125)
    );
\data_reg_reg[126]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(46),
      Q => data_reg(126)
    );
\data_reg_reg[127]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(47),
      Q => data_reg(127)
    );
\data_reg_reg[128]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(48),
      Q => data_reg(128)
    );
\data_reg_reg[129]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(49),
      Q => data_reg(129)
    );
\data_reg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(12),
      Q => data_reg(12)
    );
\data_reg_reg[130]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(50),
      Q => data_reg(130)
    );
\data_reg_reg[131]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(51),
      Q => data_reg(131)
    );
\data_reg_reg[132]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(52),
      Q => data_reg(132)
    );
\data_reg_reg[133]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(53),
      Q => data_reg(133)
    );
\data_reg_reg[134]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(54),
      Q => data_reg(134)
    );
\data_reg_reg[135]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(55),
      Q => data_reg(135)
    );
\data_reg_reg[136]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(56),
      Q => data_reg(136)
    );
\data_reg_reg[137]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(57),
      Q => data_reg(137)
    );
\data_reg_reg[138]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(58),
      Q => data_reg(138)
    );
\data_reg_reg[139]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(59),
      Q => data_reg(139)
    );
\data_reg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(13),
      Q => data_reg(13)
    );
\data_reg_reg[140]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(60),
      Q => data_reg(140)
    );
\data_reg_reg[141]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(61),
      Q => data_reg(141)
    );
\data_reg_reg[142]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(62),
      Q => data_reg(142)
    );
\data_reg_reg[143]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(63),
      Q => data_reg(143)
    );
\data_reg_reg[144]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(64),
      Q => data_reg(144)
    );
\data_reg_reg[145]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(65),
      Q => data_reg(145)
    );
\data_reg_reg[146]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(66),
      Q => data_reg(146)
    );
\data_reg_reg[147]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(67),
      Q => data_reg(147)
    );
\data_reg_reg[148]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(68),
      Q => data_reg(148)
    );
\data_reg_reg[149]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(69),
      Q => data_reg(149)
    );
\data_reg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(14),
      Q => data_reg(14)
    );
\data_reg_reg[150]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(70),
      Q => data_reg(150)
    );
\data_reg_reg[151]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(71),
      Q => data_reg(151)
    );
\data_reg_reg[152]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(72),
      Q => data_reg(152)
    );
\data_reg_reg[153]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(73),
      Q => data_reg(153)
    );
\data_reg_reg[154]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(74),
      Q => data_reg(154)
    );
\data_reg_reg[155]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(75),
      Q => data_reg(155)
    );
\data_reg_reg[156]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(76),
      Q => data_reg(156)
    );
\data_reg_reg[157]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(77),
      Q => data_reg(157)
    );
\data_reg_reg[158]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(78),
      Q => data_reg(158)
    );
\data_reg_reg[159]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(79),
      Q => data_reg(159)
    );
\data_reg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(15),
      Q => data_reg(15)
    );
\data_reg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(16),
      Q => data_reg(16)
    );
\data_reg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(17),
      Q => data_reg(17)
    );
\data_reg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(18),
      Q => data_reg(18)
    );
\data_reg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(19),
      Q => data_reg(19)
    );
\data_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(1),
      Q => data_reg(1)
    );
\data_reg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(20),
      Q => data_reg(20)
    );
\data_reg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(21),
      Q => data_reg(21)
    );
\data_reg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(22),
      Q => data_reg(22)
    );
\data_reg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(23),
      Q => data_reg(23)
    );
\data_reg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(24),
      Q => data_reg(24)
    );
\data_reg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(25),
      Q => data_reg(25)
    );
\data_reg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(26),
      Q => data_reg(26)
    );
\data_reg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(27),
      Q => data_reg(27)
    );
\data_reg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(28),
      Q => data_reg(28)
    );
\data_reg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(29),
      Q => data_reg(29)
    );
\data_reg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(2),
      Q => data_reg(2)
    );
\data_reg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(30),
      Q => data_reg(30)
    );
\data_reg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(31),
      Q => data_reg(31)
    );
\data_reg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(32),
      Q => data_reg(32)
    );
\data_reg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(33),
      Q => data_reg(33)
    );
\data_reg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(34),
      Q => data_reg(34)
    );
\data_reg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(35),
      Q => data_reg(35)
    );
\data_reg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(36),
      Q => data_reg(36)
    );
\data_reg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(37),
      Q => data_reg(37)
    );
\data_reg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(38),
      Q => data_reg(38)
    );
\data_reg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(39),
      Q => data_reg(39)
    );
\data_reg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(3),
      Q => data_reg(3)
    );
\data_reg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(40),
      Q => data_reg(40)
    );
\data_reg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(41),
      Q => data_reg(41)
    );
\data_reg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(42),
      Q => data_reg(42)
    );
\data_reg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(43),
      Q => data_reg(43)
    );
\data_reg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(44),
      Q => data_reg(44)
    );
\data_reg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(45),
      Q => data_reg(45)
    );
\data_reg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(46),
      Q => data_reg(46)
    );
\data_reg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(47),
      Q => data_reg(47)
    );
\data_reg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(48),
      Q => data_reg(48)
    );
\data_reg_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(49),
      Q => data_reg(49)
    );
\data_reg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(4),
      Q => data_reg(4)
    );
\data_reg_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(50),
      Q => data_reg(50)
    );
\data_reg_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(51),
      Q => data_reg(51)
    );
\data_reg_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(52),
      Q => data_reg(52)
    );
\data_reg_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(53),
      Q => data_reg(53)
    );
\data_reg_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(54),
      Q => data_reg(54)
    );
\data_reg_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(55),
      Q => data_reg(55)
    );
\data_reg_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(56),
      Q => data_reg(56)
    );
\data_reg_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(57),
      Q => data_reg(57)
    );
\data_reg_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(58),
      Q => data_reg(58)
    );
\data_reg_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(59),
      Q => data_reg(59)
    );
\data_reg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(5),
      Q => data_reg(5)
    );
\data_reg_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(60),
      Q => data_reg(60)
    );
\data_reg_reg[61]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(61),
      Q => data_reg(61)
    );
\data_reg_reg[62]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(62),
      Q => data_reg(62)
    );
\data_reg_reg[63]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(63),
      Q => data_reg(63)
    );
\data_reg_reg[64]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(64),
      Q => data_reg(64)
    );
\data_reg_reg[65]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(65),
      Q => data_reg(65)
    );
\data_reg_reg[66]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(66),
      Q => data_reg(66)
    );
\data_reg_reg[67]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(67),
      Q => data_reg(67)
    );
\data_reg_reg[68]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(68),
      Q => data_reg(68)
    );
\data_reg_reg[69]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(69),
      Q => data_reg(69)
    );
\data_reg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(6),
      Q => data_reg(6)
    );
\data_reg_reg[70]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(70),
      Q => data_reg(70)
    );
\data_reg_reg[71]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(71),
      Q => data_reg(71)
    );
\data_reg_reg[72]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(72),
      Q => data_reg(72)
    );
\data_reg_reg[73]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(73),
      Q => data_reg(73)
    );
\data_reg_reg[74]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(74),
      Q => data_reg(74)
    );
\data_reg_reg[75]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(75),
      Q => data_reg(75)
    );
\data_reg_reg[76]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(76),
      Q => data_reg(76)
    );
\data_reg_reg[77]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(77),
      Q => data_reg(77)
    );
\data_reg_reg[78]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(78),
      Q => data_reg(78)
    );
\data_reg_reg[79]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(79),
      Q => data_reg(79)
    );
\data_reg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(7),
      Q => data_reg(7)
    );
\data_reg_reg[80]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(0),
      Q => data_reg(80)
    );
\data_reg_reg[81]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(1),
      Q => data_reg(81)
    );
\data_reg_reg[82]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(2),
      Q => data_reg(82)
    );
\data_reg_reg[83]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(3),
      Q => data_reg(83)
    );
\data_reg_reg[84]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(4),
      Q => data_reg(84)
    );
\data_reg_reg[85]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(5),
      Q => data_reg(85)
    );
\data_reg_reg[86]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(6),
      Q => data_reg(86)
    );
\data_reg_reg[87]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(7),
      Q => data_reg(87)
    );
\data_reg_reg[88]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(8),
      Q => data_reg(88)
    );
\data_reg_reg[89]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(9),
      Q => data_reg(89)
    );
\data_reg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(8),
      Q => data_reg(8)
    );
\data_reg_reg[90]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(10),
      Q => data_reg(90)
    );
\data_reg_reg[91]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(11),
      Q => data_reg(91)
    );
\data_reg_reg[92]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(12),
      Q => data_reg(92)
    );
\data_reg_reg[93]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(13),
      Q => data_reg(93)
    );
\data_reg_reg[94]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(14),
      Q => data_reg(94)
    );
\data_reg_reg[95]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(15),
      Q => data_reg(95)
    );
\data_reg_reg[96]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(16),
      Q => data_reg(96)
    );
\data_reg_reg[97]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(17),
      Q => data_reg(97)
    );
\data_reg_reg[98]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(18),
      Q => data_reg(98)
    );
\data_reg_reg[99]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => first_half(19),
      Q => data_reg(99)
    );
\data_reg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => word_toggle_0,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(9),
      Q => data_reg(9)
    );
data_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => '1',
      CLR => \data_out[159]_i_2_n_0\,
      D => \data_out[159]_i_1_n_0\,
      Q => data_valid
    );
\first_half[79]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => data_valid_in,
      I1 => phase,
      O => \first_half[79]_i_1_n_0\
    );
\first_half_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(0),
      Q => first_half(0)
    );
\first_half_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(10),
      Q => first_half(10)
    );
\first_half_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(11),
      Q => first_half(11)
    );
\first_half_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(12),
      Q => first_half(12)
    );
\first_half_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(13),
      Q => first_half(13)
    );
\first_half_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(14),
      Q => first_half(14)
    );
\first_half_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(15),
      Q => first_half(15)
    );
\first_half_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(16),
      Q => first_half(16)
    );
\first_half_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(17),
      Q => first_half(17)
    );
\first_half_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(18),
      Q => first_half(18)
    );
\first_half_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(19),
      Q => first_half(19)
    );
\first_half_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(1),
      Q => first_half(1)
    );
\first_half_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(20),
      Q => first_half(20)
    );
\first_half_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(21),
      Q => first_half(21)
    );
\first_half_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(22),
      Q => first_half(22)
    );
\first_half_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(23),
      Q => first_half(23)
    );
\first_half_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(24),
      Q => first_half(24)
    );
\first_half_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(25),
      Q => first_half(25)
    );
\first_half_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(26),
      Q => first_half(26)
    );
\first_half_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(27),
      Q => first_half(27)
    );
\first_half_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(28),
      Q => first_half(28)
    );
\first_half_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(29),
      Q => first_half(29)
    );
\first_half_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(2),
      Q => first_half(2)
    );
\first_half_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(30),
      Q => first_half(30)
    );
\first_half_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(31),
      Q => first_half(31)
    );
\first_half_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(32),
      Q => first_half(32)
    );
\first_half_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(33),
      Q => first_half(33)
    );
\first_half_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(34),
      Q => first_half(34)
    );
\first_half_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(35),
      Q => first_half(35)
    );
\first_half_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(36),
      Q => first_half(36)
    );
\first_half_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(37),
      Q => first_half(37)
    );
\first_half_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(38),
      Q => first_half(38)
    );
\first_half_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(39),
      Q => first_half(39)
    );
\first_half_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(3),
      Q => first_half(3)
    );
\first_half_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(40),
      Q => first_half(40)
    );
\first_half_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(41),
      Q => first_half(41)
    );
\first_half_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(42),
      Q => first_half(42)
    );
\first_half_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(43),
      Q => first_half(43)
    );
\first_half_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(44),
      Q => first_half(44)
    );
\first_half_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(45),
      Q => first_half(45)
    );
\first_half_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(46),
      Q => first_half(46)
    );
\first_half_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(47),
      Q => first_half(47)
    );
\first_half_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(48),
      Q => first_half(48)
    );
\first_half_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(49),
      Q => first_half(49)
    );
\first_half_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(4),
      Q => first_half(4)
    );
\first_half_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(50),
      Q => first_half(50)
    );
\first_half_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(51),
      Q => first_half(51)
    );
\first_half_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(52),
      Q => first_half(52)
    );
\first_half_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(53),
      Q => first_half(53)
    );
\first_half_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(54),
      Q => first_half(54)
    );
\first_half_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(55),
      Q => first_half(55)
    );
\first_half_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(56),
      Q => first_half(56)
    );
\first_half_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(57),
      Q => first_half(57)
    );
\first_half_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(58),
      Q => first_half(58)
    );
\first_half_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(59),
      Q => first_half(59)
    );
\first_half_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(5),
      Q => first_half(5)
    );
\first_half_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(60),
      Q => first_half(60)
    );
\first_half_reg[61]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(61),
      Q => first_half(61)
    );
\first_half_reg[62]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(62),
      Q => first_half(62)
    );
\first_half_reg[63]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(63),
      Q => first_half(63)
    );
\first_half_reg[64]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(64),
      Q => first_half(64)
    );
\first_half_reg[65]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(65),
      Q => first_half(65)
    );
\first_half_reg[66]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(66),
      Q => first_half(66)
    );
\first_half_reg[67]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(67),
      Q => first_half(67)
    );
\first_half_reg[68]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(68),
      Q => first_half(68)
    );
\first_half_reg[69]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(69),
      Q => first_half(69)
    );
\first_half_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(6),
      Q => first_half(6)
    );
\first_half_reg[70]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(70),
      Q => first_half(70)
    );
\first_half_reg[71]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(71),
      Q => first_half(71)
    );
\first_half_reg[72]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(72),
      Q => first_half(72)
    );
\first_half_reg[73]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(73),
      Q => first_half(73)
    );
\first_half_reg[74]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(74),
      Q => first_half(74)
    );
\first_half_reg[75]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(75),
      Q => first_half(75)
    );
\first_half_reg[76]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(76),
      Q => first_half(76)
    );
\first_half_reg[77]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(77),
      Q => first_half(77)
    );
\first_half_reg[78]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(78),
      Q => first_half(78)
    );
\first_half_reg[79]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(79),
      Q => first_half(79)
    );
\first_half_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(7),
      Q => first_half(7)
    );
\first_half_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(8),
      Q => first_half(8)
    );
\first_half_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => \first_half[79]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => data_in(9),
      Q => first_half(9)
    );
phase_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_valid_in,
      I1 => phase,
      O => phase_i_1_n_0
    );
phase_reg: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => '1',
      CLR => \data_out[159]_i_2_n_0\,
      D => phase_i_1_n_0,
      Q => phase
    );
word_seen_reg: unisim.vcomponents.FDCE
     port map (
      C => clk_160,
      CE => \data_out[159]_i_1_n_0\,
      CLR => \data_out[159]_i_2_n_0\,
      D => word_toggle,
      Q => word_seen
    );
word_toggle_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => data_valid_in,
      I1 => phase,
      I2 => word_toggle,
      O => word_toggle_i_1_n_0
    );
word_toggle_reg: unisim.vcomponents.FDCE
     port map (
      C => clk_80,
      CE => '1',
      CLR => \data_out[159]_i_2_n_0\,
      D => word_toggle_i_1_n_0,
      Q => word_toggle
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_cpri_cpri_rx_80to160_0_0 is
  port (
    clk_80 : in STD_LOGIC;
    clk_160 : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    data_in : in STD_LOGIC_VECTOR ( 79 downto 0 );
    data_valid_in : in STD_LOGIC;
    data_out : out STD_LOGIC_VECTOR ( 159 downto 0 );
    data_valid : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of full_cpri_cpri_rx_80to160_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of full_cpri_cpri_rx_80to160_0_0 : entity is "full_cpri_cpri_rx_80to160_0_0,cpri_rx_80to160,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of full_cpri_cpri_rx_80to160_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of full_cpri_cpri_rx_80to160_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of full_cpri_cpri_rx_80to160_0_0 : entity is "cpri_rx_80to160,Vivado 2022.2";
end full_cpri_cpri_rx_80to160_0_0;

architecture STRUCTURE of full_cpri_cpri_rx_80to160_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.full_cpri_cpri_rx_80to160_0_0_cpri_rx_80to160
     port map (
      clk_160 => clk_160,
      clk_80 => clk_80,
      data_in(79 downto 0) => data_in(79 downto 0),
      data_out(159 downto 0) => data_out(159 downto 0),
      data_valid => data_valid,
      data_valid_in => data_valid_in,
      rst_n => rst_n
    );
end STRUCTURE;
