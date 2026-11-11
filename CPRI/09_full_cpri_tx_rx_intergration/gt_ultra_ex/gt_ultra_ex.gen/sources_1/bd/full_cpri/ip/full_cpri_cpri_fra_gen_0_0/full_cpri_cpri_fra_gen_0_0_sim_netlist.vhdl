-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Wed Nov 11 11:05:40 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {d:/FPGA/Vivaldo
--               Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_cpri_fra_gen_0_0/full_cpri_cpri_fra_gen_0_0_sim_netlist.vhdl}
-- Design      : full_cpri_cpri_fra_gen_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_cpri_cpri_fra_gen_0_0_cpri_fra_gen is
  port (
    Q : out STD_LOGIC_VECTOR ( 7 downto 0 );
    tx_word : out STD_LOGIC_VECTOR ( 50 downto 0 );
    \w_index_reg[3]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \z_index_reg[7]_0\ : out STD_LOGIC_VECTOR ( 7 downto 0 );
    tx_valid : out STD_LOGIC;
    \w_index_reg[1]_0\ : out STD_LOGIC;
    tx_k_char : out STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    tx_ready : in STD_LOGIC;
    rst_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_cpri_cpri_fra_gen_0_0_cpri_fra_gen : entity is "cpri_fra_gen";
end full_cpri_cpri_fra_gen_0_0_cpri_fra_gen;

architecture STRUCTURE of full_cpri_cpri_fra_gen_0_0_cpri_fra_gen is
  signal \^q\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal p_0_in : STD_LOGIC_VECTOR ( 15 downto 2 );
  signal p_0_out : STD_LOGIC_VECTOR ( 114 to 114 );
  signal sample_counter : STD_LOGIC;
  signal \sample_counter0_carry__0_n_2\ : STD_LOGIC;
  signal \sample_counter0_carry__0_n_3\ : STD_LOGIC;
  signal \sample_counter0_carry__0_n_4\ : STD_LOGIC;
  signal \sample_counter0_carry__0_n_5\ : STD_LOGIC;
  signal \sample_counter0_carry__0_n_6\ : STD_LOGIC;
  signal \sample_counter0_carry__0_n_7\ : STD_LOGIC;
  signal sample_counter0_carry_n_0 : STD_LOGIC;
  signal sample_counter0_carry_n_1 : STD_LOGIC;
  signal sample_counter0_carry_n_2 : STD_LOGIC;
  signal sample_counter0_carry_n_3 : STD_LOGIC;
  signal sample_counter0_carry_n_4 : STD_LOGIC;
  signal sample_counter0_carry_n_5 : STD_LOGIC;
  signal sample_counter0_carry_n_6 : STD_LOGIC;
  signal sample_counter0_carry_n_7 : STD_LOGIC;
  signal sample_counter_reg : STD_LOGIC_VECTOR ( 15 downto 2 );
  signal \^tx_valid\ : STD_LOGIC;
  signal tx_valid_i_1_n_0 : STD_LOGIC;
  signal \tx_word[127]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \w_index[0]_i_1_n_0\ : STD_LOGIC;
  signal \w_index[1]_i_1_n_0\ : STD_LOGIC;
  signal \w_index[2]_i_1_n_0\ : STD_LOGIC;
  signal \w_index[3]_i_1_n_0\ : STD_LOGIC;
  signal \w_index[3]_i_2_n_0\ : STD_LOGIC;
  signal \^w_index_reg[1]_0\ : STD_LOGIC;
  signal \^w_index_reg[3]_0\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal x_index : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \x_index[6]_i_1_n_0\ : STD_LOGIC;
  signal \x_index[7]_i_1_n_0\ : STD_LOGIC;
  signal \x_index[7]_i_3_n_0\ : STD_LOGIC;
  signal z_index : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \z_index[3]_i_1_n_0\ : STD_LOGIC;
  signal \z_index[4]_i_2_n_0\ : STD_LOGIC;
  signal \z_index[4]_i_3_n_0\ : STD_LOGIC;
  signal \z_index[5]_i_1_n_0\ : STD_LOGIC;
  signal \z_index[7]_i_1_n_0\ : STD_LOGIC;
  signal \z_index[7]_i_3_n_0\ : STD_LOGIC;
  signal \z_index[7]_i_4_n_0\ : STD_LOGIC;
  signal \^z_index_reg[7]_0\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_sample_counter0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_sample_counter0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal \NLW_sample_counter0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of control_word_INST_0 : label is "soft_lutpair24";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of sample_counter0_carry : label is 35;
  attribute ADDER_THRESHOLD of \sample_counter0_carry__0\ : label is 35;
  attribute SOFT_HLUTNM of \tx_k_char[15]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \tx_word[104]_INST_0\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \tx_word[105]_INST_0\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \tx_word[10]_INST_0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \tx_word[110]_INST_0\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \tx_word[112]_INST_0\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \tx_word[113]_INST_0\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \tx_word[11]_INST_0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \tx_word[122]_INST_0\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \tx_word[125]_INST_0\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \tx_word[126]_INST_0\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \tx_word[127]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \tx_word[12]_INST_0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \tx_word[13]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \tx_word[14]_INST_0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \tx_word[15]_INST_0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \tx_word[16]_INST_0\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \tx_word[18]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \tx_word[19]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \tx_word[20]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \tx_word[21]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \tx_word[22]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \tx_word[23]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \tx_word[24]_INST_0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \tx_word[25]_INST_0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \tx_word[26]_INST_0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \tx_word[27]_INST_0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \tx_word[28]_INST_0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \tx_word[29]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \tx_word[2]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \tx_word[30]_INST_0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \tx_word[31]_INST_0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \tx_word[3]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \tx_word[4]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \tx_word[5]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \tx_word[6]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \tx_word[7]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \tx_word[8]_INST_0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \tx_word[9]_INST_0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \w_index[0]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \w_index[1]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \w_index[2]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \w_index[3]_i_2\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \x_index[0]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \x_index[1]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \x_index[2]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \x_index[3]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \x_index[4]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \x_index[6]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \x_index[7]_i_2\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \x_index[7]_i_3\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \z_index[0]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \z_index[3]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \z_index[4]_i_2\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \z_index[4]_i_3\ : label is "soft_lutpair16";
begin
  Q(7 downto 0) <= \^q\(7 downto 0);
  tx_valid <= \^tx_valid\;
  \w_index_reg[1]_0\ <= \^w_index_reg[1]_0\;
  \w_index_reg[3]_0\(3 downto 0) <= \^w_index_reg[3]_0\(3 downto 0);
  \z_index_reg[7]_0\(7 downto 0) <= \^z_index_reg[7]_0\(7 downto 0);
control_word_INST_0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => \^w_index_reg[3]_0\(1),
      I1 => \^w_index_reg[3]_0\(0),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(3),
      O => \^w_index_reg[1]_0\
    );
sample_counter0_carry: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => sample_counter0_carry_n_0,
      CO(6) => sample_counter0_carry_n_1,
      CO(5) => sample_counter0_carry_n_2,
      CO(4) => sample_counter0_carry_n_3,
      CO(3) => sample_counter0_carry_n_4,
      CO(2) => sample_counter0_carry_n_5,
      CO(1) => sample_counter0_carry_n_6,
      CO(0) => sample_counter0_carry_n_7,
      DI(7 downto 2) => B"000000",
      DI(1) => sample_counter_reg(2),
      DI(0) => '0',
      O(7 downto 1) => p_0_in(8 downto 2),
      O(0) => NLW_sample_counter0_carry_O_UNCONNECTED(0),
      S(7 downto 2) => sample_counter_reg(8 downto 3),
      S(1) => p_0_out(114),
      S(0) => '0'
    );
\sample_counter0_carry__0\: unisim.vcomponents.CARRY8
     port map (
      CI => sample_counter0_carry_n_0,
      CI_TOP => '0',
      CO(7 downto 6) => \NLW_sample_counter0_carry__0_CO_UNCONNECTED\(7 downto 6),
      CO(5) => \sample_counter0_carry__0_n_2\,
      CO(4) => \sample_counter0_carry__0_n_3\,
      CO(3) => \sample_counter0_carry__0_n_4\,
      CO(2) => \sample_counter0_carry__0_n_5\,
      CO(1) => \sample_counter0_carry__0_n_6\,
      CO(0) => \sample_counter0_carry__0_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \NLW_sample_counter0_carry__0_O_UNCONNECTED\(7),
      O(6 downto 0) => p_0_in(15 downto 9),
      S(7) => '0',
      S(6 downto 0) => sample_counter_reg(15 downto 9)
    );
sample_counter0_carry_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_counter_reg(2),
      O => p_0_out(114)
    );
\sample_counter[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8888888888888880"
    )
        port map (
      I0 => \^tx_valid\,
      I1 => tx_ready,
      I2 => \^w_index_reg[3]_0\(3),
      I3 => \^w_index_reg[3]_0\(2),
      I4 => \^w_index_reg[3]_0\(0),
      I5 => \^w_index_reg[3]_0\(1),
      O => sample_counter
    );
\sample_counter_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(10),
      Q => sample_counter_reg(10)
    );
\sample_counter_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(11),
      Q => sample_counter_reg(11)
    );
\sample_counter_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(12),
      Q => sample_counter_reg(12)
    );
\sample_counter_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(13),
      Q => sample_counter_reg(13)
    );
\sample_counter_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(14),
      Q => sample_counter_reg(14)
    );
\sample_counter_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(15),
      Q => sample_counter_reg(15)
    );
\sample_counter_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(2),
      Q => sample_counter_reg(2)
    );
\sample_counter_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(3),
      Q => sample_counter_reg(3)
    );
\sample_counter_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(4),
      Q => sample_counter_reg(4)
    );
\sample_counter_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(5),
      Q => sample_counter_reg(5)
    );
\sample_counter_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(6),
      Q => sample_counter_reg(6)
    );
\sample_counter_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(7),
      Q => sample_counter_reg(7)
    );
\sample_counter_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(8),
      Q => sample_counter_reg(8)
    );
\sample_counter_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => tx_valid_i_1_n_0,
      D => p_0_in(9),
      Q => sample_counter_reg(9)
    );
\tx_k_char[15]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => \tx_word[127]_INST_0_i_1_n_0\,
      I1 => \^w_index_reg[1]_0\,
      I2 => \^q\(7),
      I3 => \^q\(6),
      O => tx_k_char(0)
    );
tx_valid_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => tx_valid_i_1_n_0
    );
tx_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => tx_valid_i_1_n_0,
      D => '1',
      Q => \^tx_valid\
    );
\tx_word[104]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(0),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => \^w_index_reg[1]_0\,
      I3 => sample_counter_reg(8),
      O => tx_word(27)
    );
\tx_word[105]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(1),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => \^w_index_reg[1]_0\,
      I3 => sample_counter_reg(9),
      O => tx_word(28)
    );
\tx_word[106]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(2),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => \^w_index_reg[1]_0\,
      I3 => sample_counter_reg(10),
      O => tx_word(29)
    );
\tx_word[107]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(3),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => \^w_index_reg[1]_0\,
      I3 => sample_counter_reg(11),
      O => tx_word(30)
    );
\tx_word[108]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(4),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => \^w_index_reg[1]_0\,
      I3 => sample_counter_reg(12),
      O => tx_word(31)
    );
\tx_word[109]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(5),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => \^w_index_reg[1]_0\,
      I3 => sample_counter_reg(13),
      O => tx_word(32)
    );
\tx_word[10]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(10),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(2)
    );
\tx_word[110]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(6),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => \^w_index_reg[1]_0\,
      I3 => sample_counter_reg(14),
      O => tx_word(33)
    );
\tx_word[111]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F80"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(7),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => \^w_index_reg[1]_0\,
      I3 => sample_counter_reg(15),
      O => tx_word(34)
    );
\tx_word[112]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A0E0"
    )
        port map (
      I0 => \^q\(0),
      I1 => \^z_index_reg[7]_0\(0),
      I2 => \^w_index_reg[1]_0\,
      I3 => \tx_word[127]_INST_0_i_1_n_0\,
      O => tx_word(35)
    );
\tx_word[113]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A0E0"
    )
        port map (
      I0 => \^q\(1),
      I1 => \^z_index_reg[7]_0\(1),
      I2 => \^w_index_reg[1]_0\,
      I3 => \tx_word[127]_INST_0_i_1_n_0\,
      O => tx_word(36)
    );
\tx_word[114]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF0F220F"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(2),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => sample_counter_reg(2),
      I3 => \^w_index_reg[1]_0\,
      I4 => \^q\(2),
      O => tx_word(37)
    );
\tx_word[115]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF0F220F"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(3),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => sample_counter_reg(3),
      I3 => \^w_index_reg[1]_0\,
      I4 => \^q\(3),
      O => tx_word(38)
    );
\tx_word[116]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF0F220F"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(4),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => sample_counter_reg(4),
      I3 => \^w_index_reg[1]_0\,
      I4 => \^q\(4),
      O => tx_word(39)
    );
\tx_word[117]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF0F220F"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(5),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => sample_counter_reg(5),
      I3 => \^w_index_reg[1]_0\,
      I4 => \^q\(5),
      O => tx_word(40)
    );
\tx_word[118]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B800B8FF"
    )
        port map (
      I0 => \^q\(6),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => \^z_index_reg[7]_0\(6),
      I3 => \^w_index_reg[1]_0\,
      I4 => sample_counter_reg(6),
      O => tx_word(41)
    );
\tx_word[119]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B800B8FF"
    )
        port map (
      I0 => \^q\(7),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => \^z_index_reg[7]_0\(7),
      I3 => \^w_index_reg[1]_0\,
      I4 => sample_counter_reg(7),
      O => tx_word(42)
    );
\tx_word[11]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(11),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(3)
    );
\tx_word[122]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"101F"
    )
        port map (
      I0 => \tx_word[127]_INST_0_i_1_n_0\,
      I1 => \^q\(7),
      I2 => \^w_index_reg[1]_0\,
      I3 => sample_counter_reg(10),
      O => tx_word(45)
    );
\tx_word[123]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"010001FF"
    )
        port map (
      I0 => \^q\(6),
      I1 => \^q\(7),
      I2 => \tx_word[127]_INST_0_i_1_n_0\,
      I3 => \^w_index_reg[1]_0\,
      I4 => sample_counter_reg(11),
      O => tx_word(46)
    );
\tx_word[124]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00550355"
    )
        port map (
      I0 => sample_counter_reg(12),
      I1 => \^q\(6),
      I2 => \^q\(7),
      I3 => \^w_index_reg[1]_0\,
      I4 => \tx_word[127]_INST_0_i_1_n_0\,
      O => tx_word(47)
    );
\tx_word[125]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"101F"
    )
        port map (
      I0 => \tx_word[127]_INST_0_i_1_n_0\,
      I1 => \^q\(7),
      I2 => \^w_index_reg[1]_0\,
      I3 => sample_counter_reg(13),
      O => tx_word(48)
    );
\tx_word[126]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3505"
    )
        port map (
      I0 => sample_counter_reg(14),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => \^w_index_reg[1]_0\,
      I3 => \^q\(6),
      O => tx_word(49)
    );
\tx_word[127]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"35350535"
    )
        port map (
      I0 => sample_counter_reg(15),
      I1 => \tx_word[127]_INST_0_i_1_n_0\,
      I2 => \^w_index_reg[1]_0\,
      I3 => \^q\(6),
      I4 => \^q\(7),
      O => tx_word(50)
    );
\tx_word[127]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^q\(3),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => \^q\(5),
      I5 => \^q\(4),
      O => \tx_word[127]_INST_0_i_1_n_0\
    );
\tx_word[12]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(12),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(4)
    );
\tx_word[13]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(13),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(5)
    );
\tx_word[14]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(14),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(6)
    );
\tx_word[15]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(15),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(7)
    );
\tx_word[16]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \^w_index_reg[3]_0\(3),
      I1 => \^w_index_reg[3]_0\(2),
      I2 => \^w_index_reg[3]_0\(0),
      I3 => \^w_index_reg[3]_0\(1),
      O => tx_word(20)
    );
\tx_word[18]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(2),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(8)
    );
\tx_word[19]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(3),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(9)
    );
\tx_word[20]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(4),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(10)
    );
\tx_word[21]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(5),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(11)
    );
\tx_word[22]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(6),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(12)
    );
\tx_word[23]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(7),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(13)
    );
\tx_word[24]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(8),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(43)
    );
\tx_word[25]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(9),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(44)
    );
\tx_word[26]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(10),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(14)
    );
\tx_word[27]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(11),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(15)
    );
\tx_word[28]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(12),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(16)
    );
\tx_word[29]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(13),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(17)
    );
\tx_word[2]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(2),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(21)
    );
\tx_word[30]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(14),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(18)
    );
\tx_word[31]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555554"
    )
        port map (
      I0 => sample_counter_reg(15),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(19)
    );
\tx_word[3]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(3),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(22)
    );
\tx_word[4]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(4),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(23)
    );
\tx_word[5]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(5),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(24)
    );
\tx_word[6]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(6),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(25)
    );
\tx_word[7]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(7),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(26)
    );
\tx_word[8]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(8),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(0)
    );
\tx_word[9]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => sample_counter_reg(9),
      I1 => \^w_index_reg[3]_0\(3),
      I2 => \^w_index_reg[3]_0\(2),
      I3 => \^w_index_reg[3]_0\(0),
      I4 => \^w_index_reg[3]_0\(1),
      O => tx_word(1)
    );
\w_index[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^w_index_reg[3]_0\(0),
      O => \w_index[0]_i_1_n_0\
    );
\w_index[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^w_index_reg[3]_0\(0),
      I1 => \^w_index_reg[3]_0\(1),
      O => \w_index[1]_i_1_n_0\
    );
\w_index[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \^w_index_reg[3]_0\(2),
      I1 => \^w_index_reg[3]_0\(0),
      I2 => \^w_index_reg[3]_0\(1),
      O => \w_index[2]_i_1_n_0\
    );
\w_index[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => tx_ready,
      I1 => \^tx_valid\,
      O => \w_index[3]_i_1_n_0\
    );
\w_index[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \^w_index_reg[3]_0\(3),
      I1 => \^w_index_reg[3]_0\(1),
      I2 => \^w_index_reg[3]_0\(0),
      I3 => \^w_index_reg[3]_0\(2),
      O => \w_index[3]_i_2_n_0\
    );
\w_index_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \w_index[3]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => \w_index[0]_i_1_n_0\,
      Q => \^w_index_reg[3]_0\(0)
    );
\w_index_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \w_index[3]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => \w_index[1]_i_1_n_0\,
      Q => \^w_index_reg[3]_0\(1)
    );
\w_index_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \w_index[3]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => \w_index[2]_i_1_n_0\,
      Q => \^w_index_reg[3]_0\(2)
    );
\w_index_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \w_index[3]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => \w_index[3]_i_2_n_0\,
      Q => \^w_index_reg[3]_0\(3)
    );
\x_index[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => x_index(0)
    );
\x_index[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^q\(0),
      I1 => \^q\(1),
      O => x_index(1)
    );
\x_index[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^q\(0),
      I2 => \^q\(1),
      O => x_index(2)
    );
\x_index[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \^q\(3),
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => \^q\(2),
      O => x_index(3)
    );
\x_index[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \^q\(4),
      I1 => \^q\(2),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => \^q\(3),
      O => x_index(4)
    );
\x_index[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \^q\(5),
      I1 => \^q\(2),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => \^q\(3),
      I5 => \^q\(4),
      O => x_index(5)
    );
\x_index[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \^q\(6),
      I1 => \x_index[7]_i_3_n_0\,
      I2 => \^q\(5),
      O => \x_index[6]_i_1_n_0\
    );
\x_index[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \^tx_valid\,
      I1 => tx_ready,
      I2 => \^w_index_reg[3]_0\(3),
      I3 => \^w_index_reg[3]_0\(1),
      I4 => \^w_index_reg[3]_0\(0),
      I5 => \^w_index_reg[3]_0\(2),
      O => \x_index[7]_i_1_n_0\
    );
\x_index[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \^q\(7),
      I1 => \^q\(5),
      I2 => \x_index[7]_i_3_n_0\,
      I3 => \^q\(6),
      O => x_index(7)
    );
\x_index[7]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \^q\(4),
      I1 => \^q\(3),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => \^q\(2),
      O => \x_index[7]_i_3_n_0\
    );
\x_index_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \x_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => x_index(0),
      Q => \^q\(0)
    );
\x_index_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \x_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => x_index(1),
      Q => \^q\(1)
    );
\x_index_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \x_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => x_index(2),
      Q => \^q\(2)
    );
\x_index_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \x_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => x_index(3),
      Q => \^q\(3)
    );
\x_index_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \x_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => x_index(4),
      Q => \^q\(4)
    );
\x_index_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \x_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => x_index(5),
      Q => \^q\(5)
    );
\x_index_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \x_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => \x_index[6]_i_1_n_0\,
      Q => \^q\(6)
    );
\x_index_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \x_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => x_index(7),
      Q => \^q\(7)
    );
\z_index[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(0),
      O => z_index(0)
    );
\z_index[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFFFFEF0000"
    )
        port map (
      I0 => \z_index[4]_i_2_n_0\,
      I1 => \^z_index_reg[7]_0\(3),
      I2 => \^z_index_reg[7]_0\(4),
      I3 => \^z_index_reg[7]_0\(5),
      I4 => \^z_index_reg[7]_0\(0),
      I5 => \^z_index_reg[7]_0\(1),
      O => z_index(1)
    );
\z_index[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FDFFFFFF000000"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(7),
      I1 => \^z_index_reg[7]_0\(6),
      I2 => \z_index[7]_i_3_n_0\,
      I3 => \^z_index_reg[7]_0\(1),
      I4 => \^z_index_reg[7]_0\(0),
      I5 => \^z_index_reg[7]_0\(2),
      O => z_index(2)
    );
\z_index[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(3),
      I1 => \^z_index_reg[7]_0\(2),
      I2 => \^z_index_reg[7]_0\(1),
      I3 => \^z_index_reg[7]_0\(0),
      O => \z_index[3]_i_1_n_0\
    );
\z_index[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFE00000000FFFF"
    )
        port map (
      I0 => \z_index[4]_i_2_n_0\,
      I1 => \^z_index_reg[7]_0\(3),
      I2 => \^z_index_reg[7]_0\(1),
      I3 => \^z_index_reg[7]_0\(5),
      I4 => \z_index[4]_i_3_n_0\,
      I5 => \^z_index_reg[7]_0\(4),
      O => z_index(4)
    );
\z_index[4]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF7F"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(7),
      I1 => \^z_index_reg[7]_0\(0),
      I2 => \^z_index_reg[7]_0\(2),
      I3 => \^z_index_reg[7]_0\(6),
      O => \z_index[4]_i_2_n_0\
    );
\z_index[4]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(2),
      I1 => \^z_index_reg[7]_0\(1),
      I2 => \^z_index_reg[7]_0\(0),
      I3 => \^z_index_reg[7]_0\(3),
      O => \z_index[4]_i_3_n_0\
    );
\z_index[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(5),
      I1 => \^z_index_reg[7]_0\(4),
      I2 => \^z_index_reg[7]_0\(2),
      I3 => \^z_index_reg[7]_0\(1),
      I4 => \^z_index_reg[7]_0\(0),
      I5 => \^z_index_reg[7]_0\(3),
      O => \z_index[5]_i_1_n_0\
    );
\z_index[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(6),
      I1 => \z_index[7]_i_4_n_0\,
      O => z_index(6)
    );
\z_index[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \x_index[7]_i_1_n_0\,
      I1 => \^q\(6),
      I2 => \x_index[7]_i_3_n_0\,
      I3 => \^q\(5),
      I4 => \^q\(7),
      O => \z_index[7]_i_1_n_0\
    );
\z_index[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F7FFF7FF000000"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(0),
      I1 => \^z_index_reg[7]_0\(2),
      I2 => \z_index[7]_i_3_n_0\,
      I3 => \^z_index_reg[7]_0\(6),
      I4 => \z_index[7]_i_4_n_0\,
      I5 => \^z_index_reg[7]_0\(7),
      O => z_index(7)
    );
\z_index[7]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEF"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(3),
      I1 => \^z_index_reg[7]_0\(1),
      I2 => \^z_index_reg[7]_0\(4),
      I3 => \^z_index_reg[7]_0\(5),
      O => \z_index[7]_i_3_n_0\
    );
\z_index[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \^z_index_reg[7]_0\(5),
      I1 => \^z_index_reg[7]_0\(4),
      I2 => \^z_index_reg[7]_0\(2),
      I3 => \^z_index_reg[7]_0\(1),
      I4 => \^z_index_reg[7]_0\(0),
      I5 => \^z_index_reg[7]_0\(3),
      O => \z_index[7]_i_4_n_0\
    );
\z_index_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \z_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => z_index(0),
      Q => \^z_index_reg[7]_0\(0)
    );
\z_index_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \z_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => z_index(1),
      Q => \^z_index_reg[7]_0\(1)
    );
\z_index_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \z_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => z_index(2),
      Q => \^z_index_reg[7]_0\(2)
    );
\z_index_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \z_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => \z_index[3]_i_1_n_0\,
      Q => \^z_index_reg[7]_0\(3)
    );
\z_index_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \z_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => z_index(4),
      Q => \^z_index_reg[7]_0\(4)
    );
\z_index_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \z_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => \z_index[5]_i_1_n_0\,
      Q => \^z_index_reg[7]_0\(5)
    );
\z_index_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \z_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => z_index(6),
      Q => \^z_index_reg[7]_0\(6)
    );
\z_index_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \z_index[7]_i_1_n_0\,
      CLR => tx_valid_i_1_n_0,
      D => z_index(7),
      Q => \^z_index_reg[7]_0\(7)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_cpri_cpri_fra_gen_0_0 is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    tx_ready : in STD_LOGIC;
    tx_valid : out STD_LOGIC;
    tx_word : out STD_LOGIC_VECTOR ( 127 downto 0 );
    tx_k_char : out STD_LOGIC_VECTOR ( 15 downto 0 );
    w_index : out STD_LOGIC_VECTOR ( 3 downto 0 );
    x_index : out STD_LOGIC_VECTOR ( 7 downto 0 );
    z_index : out STD_LOGIC_VECTOR ( 7 downto 0 );
    control_word : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of full_cpri_cpri_fra_gen_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of full_cpri_cpri_fra_gen_0_0 : entity is "full_cpri_cpri_fra_gen_0_0,cpri_fra_gen,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of full_cpri_cpri_fra_gen_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of full_cpri_cpri_fra_gen_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of full_cpri_cpri_fra_gen_0_0 : entity is "cpri_fra_gen,Vivado 2022.2";
end full_cpri_cpri_fra_gen_0_0;

architecture STRUCTURE of full_cpri_cpri_fra_gen_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^tx_k_char\ : STD_LOGIC_VECTOR ( 15 to 15 );
  signal \^tx_word\ : STD_LOGIC_VECTOR ( 127 downto 50 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 61440000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_cpri_clk_wiz_1_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  tx_k_char(15) <= \^tx_k_char\(15);
  tx_k_char(14) <= \<const0>\;
  tx_k_char(13) <= \<const0>\;
  tx_k_char(12) <= \<const0>\;
  tx_k_char(11) <= \<const0>\;
  tx_k_char(10) <= \<const0>\;
  tx_k_char(9) <= \<const0>\;
  tx_k_char(8) <= \<const0>\;
  tx_k_char(7) <= \<const0>\;
  tx_k_char(6) <= \<const0>\;
  tx_k_char(5) <= \<const0>\;
  tx_k_char(4) <= \<const0>\;
  tx_k_char(3) <= \<const0>\;
  tx_k_char(2) <= \<const0>\;
  tx_k_char(1) <= \<const0>\;
  tx_k_char(0) <= \<const0>\;
  tx_word(127 downto 97) <= \^tx_word\(127 downto 97);
  tx_word(96) <= \^tx_word\(97);
  tx_word(95 downto 90) <= \^tx_word\(95 downto 90);
  tx_word(89 downto 88) <= \^tx_word\(121 downto 120);
  tx_word(87 downto 82) <= \^tx_word\(55 downto 50);
  tx_word(81) <= \<const0>\;
  tx_word(80) <= \^tx_word\(97);
  tx_word(79 downto 72) <= \^tx_word\(79 downto 72);
  tx_word(71 downto 65) <= \^tx_word\(103 downto 97);
  tx_word(64) <= \<const0>\;
  tx_word(63 downto 58) <= \^tx_word\(95 downto 90);
  tx_word(57 downto 56) <= \^tx_word\(121 downto 120);
  tx_word(55 downto 50) <= \^tx_word\(55 downto 50);
  tx_word(49) <= \^tx_word\(97);
  tx_word(48) <= \<const0>\;
  tx_word(47 downto 40) <= \^tx_word\(79 downto 72);
  tx_word(39 downto 34) <= \^tx_word\(103 downto 98);
  tx_word(33) <= \<const0>\;
  tx_word(32) <= \^tx_word\(97);
  tx_word(31 downto 26) <= \^tx_word\(95 downto 90);
  tx_word(25 downto 24) <= \^tx_word\(121 downto 120);
  tx_word(23 downto 18) <= \^tx_word\(55 downto 50);
  tx_word(17) <= \^tx_word\(97);
  tx_word(16) <= \^tx_word\(97);
  tx_word(15 downto 8) <= \^tx_word\(79 downto 72);
  tx_word(7 downto 2) <= \^tx_word\(103 downto 98);
  tx_word(1) <= \<const0>\;
  tx_word(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.full_cpri_cpri_fra_gen_0_0_cpri_fra_gen
     port map (
      Q(7 downto 0) => x_index(7 downto 0),
      clk => clk,
      rst_n => rst_n,
      tx_k_char(0) => \^tx_k_char\(15),
      tx_ready => tx_ready,
      tx_valid => tx_valid,
      tx_word(50 downto 20) => \^tx_word\(127 downto 97),
      tx_word(19 downto 14) => \^tx_word\(95 downto 90),
      tx_word(13 downto 8) => \^tx_word\(55 downto 50),
      tx_word(7 downto 0) => \^tx_word\(79 downto 72),
      \w_index_reg[1]_0\ => control_word,
      \w_index_reg[3]_0\(3 downto 0) => w_index(3 downto 0),
      \z_index_reg[7]_0\(7 downto 0) => z_index(7 downto 0)
    );
end STRUCTURE;
