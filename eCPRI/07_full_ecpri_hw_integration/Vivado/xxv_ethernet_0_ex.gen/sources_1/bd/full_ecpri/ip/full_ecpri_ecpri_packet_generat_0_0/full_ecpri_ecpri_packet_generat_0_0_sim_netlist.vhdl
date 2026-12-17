-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Thu Dec 17 09:33:32 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {d:/FPGA/Vivaldo
--               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_ecpri_packet_generat_0_0/full_ecpri_ecpri_packet_generat_0_0_sim_netlist.vhdl}
-- Design      : full_ecpri_ecpri_packet_generat_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_ecpri_ecpri_packet_generat_0_0_ecpri_packet_generator is
  port (
    busy_reg_0 : out STD_LOGIC;
    tdata : out STD_LOGIC_VECTOR ( 47 downto 0 );
    tlast : out STD_LOGIC;
    clk : in STD_LOGIC;
    tready : in STD_LOGIC;
    start : in STD_LOGIC;
    rst_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_ecpri_ecpri_packet_generat_0_0_ecpri_packet_generator : entity is "ecpri_packet_generator";
end full_ecpri_ecpri_packet_generat_0_0_ecpri_packet_generator;

architecture STRUCTURE of full_ecpri_ecpri_packet_generat_0_0_ecpri_packet_generator is
  signal beat_index : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \beat_index[3]_i_1_n_0\ : STD_LOGIC;
  signal busy_i_1_n_0 : STD_LOGIC;
  signal busy_i_2_n_0 : STD_LOGIC;
  signal busy_i_3_n_0 : STD_LOGIC;
  signal \^busy_reg_0\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal p_1_in : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal q1 : STD_LOGIC_VECTOR ( 1 to 1 );
  signal sample_counter : STD_LOGIC;
  signal \sample_counter0_carry__0_n_1\ : STD_LOGIC;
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
  signal sample_counter_reg : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal seq_id : STD_LOGIC;
  signal \seq_id0_carry__0_n_2\ : STD_LOGIC;
  signal \seq_id0_carry__0_n_3\ : STD_LOGIC;
  signal \seq_id0_carry__0_n_4\ : STD_LOGIC;
  signal \seq_id0_carry__0_n_5\ : STD_LOGIC;
  signal \seq_id0_carry__0_n_6\ : STD_LOGIC;
  signal \seq_id0_carry__0_n_7\ : STD_LOGIC;
  signal seq_id0_carry_n_0 : STD_LOGIC;
  signal seq_id0_carry_n_1 : STD_LOGIC;
  signal seq_id0_carry_n_2 : STD_LOGIC;
  signal seq_id0_carry_n_3 : STD_LOGIC;
  signal seq_id0_carry_n_4 : STD_LOGIC;
  signal seq_id0_carry_n_5 : STD_LOGIC;
  signal seq_id0_carry_n_6 : STD_LOGIC;
  signal seq_id0_carry_n_7 : STD_LOGIC;
  signal seq_id_reg : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \tdata[63]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal NLW_sample_counter0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_sample_counter0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \NLW_seq_id0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal \NLW_seq_id0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \beat_index[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \beat_index[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \beat_index[2]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \beat_index[3]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of busy_i_3 : label is "soft_lutpair2";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of sample_counter0_carry : label is 35;
  attribute ADDER_THRESHOLD of \sample_counter0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of seq_id0_carry : label is 35;
  attribute ADDER_THRESHOLD of \seq_id0_carry__0\ : label is 35;
  attribute SOFT_HLUTNM of \tdata[24]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \tdata[63]_INST_0_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of tlast_INST_0 : label is "soft_lutpair1";
begin
  busy_reg_0 <= \^busy_reg_0\;
\beat_index[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"22222022"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(0),
      I2 => beat_index(2),
      I3 => beat_index(3),
      I4 => beat_index(1),
      O => p_1_in(0)
    );
\beat_index[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(0),
      I2 => beat_index(1),
      O => p_1_in(1)
    );
\beat_index[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2888"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(2),
      I2 => beat_index(0),
      I3 => beat_index(1),
      O => p_1_in(2)
    );
\beat_index[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => tready,
      I1 => \^busy_reg_0\,
      I2 => start,
      O => \beat_index[3]_i_1_n_0\
    );
\beat_index[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2A80A800"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(2),
      I2 => beat_index(0),
      I3 => beat_index(3),
      I4 => beat_index(1),
      O => p_1_in(3)
    );
\beat_index_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \beat_index[3]_i_1_n_0\,
      CLR => busy_i_2_n_0,
      D => p_1_in(0),
      Q => beat_index(0)
    );
\beat_index_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \beat_index[3]_i_1_n_0\,
      CLR => busy_i_2_n_0,
      D => p_1_in(1),
      Q => beat_index(1)
    );
\beat_index_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \beat_index[3]_i_1_n_0\,
      CLR => busy_i_2_n_0,
      D => p_1_in(2),
      Q => beat_index(2)
    );
\beat_index_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \beat_index[3]_i_1_n_0\,
      CLR => busy_i_2_n_0,
      D => p_1_in(3),
      Q => beat_index(3)
    );
busy_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"74"
    )
        port map (
      I0 => busy_i_3_n_0,
      I1 => \^busy_reg_0\,
      I2 => start,
      O => busy_i_1_n_0
    );
busy_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => busy_i_2_n_0
    );
busy_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => tready,
      I1 => beat_index(0),
      I2 => beat_index(3),
      I3 => beat_index(1),
      I4 => beat_index(2),
      O => busy_i_3_n_0
    );
busy_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => busy_i_2_n_0,
      D => busy_i_1_n_0,
      Q => \^busy_reg_0\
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
      DI(1) => sample_counter_reg(1),
      DI(0) => '0',
      O(7 downto 1) => p_0_in(7 downto 1),
      O(0) => NLW_sample_counter0_carry_O_UNCONNECTED(0),
      S(7 downto 2) => sample_counter_reg(7 downto 2),
      S(1) => q1(1),
      S(0) => '0'
    );
\sample_counter0_carry__0\: unisim.vcomponents.CARRY8
     port map (
      CI => sample_counter0_carry_n_0,
      CI_TOP => '0',
      CO(7) => \NLW_sample_counter0_carry__0_CO_UNCONNECTED\(7),
      CO(6) => \sample_counter0_carry__0_n_1\,
      CO(5) => \sample_counter0_carry__0_n_2\,
      CO(4) => \sample_counter0_carry__0_n_3\,
      CO(3) => \sample_counter0_carry__0_n_4\,
      CO(2) => \sample_counter0_carry__0_n_5\,
      CO(1) => \sample_counter0_carry__0_n_6\,
      CO(0) => \sample_counter0_carry__0_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => p_0_in(15 downto 8),
      S(7 downto 0) => sample_counter_reg(15 downto 8)
    );
sample_counter0_carry_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_counter_reg(1),
      O => q1(1)
    );
\sample_counter[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => tready,
      O => sample_counter
    );
\sample_counter_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(10),
      Q => sample_counter_reg(10)
    );
\sample_counter_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(11),
      Q => sample_counter_reg(11)
    );
\sample_counter_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(12),
      Q => sample_counter_reg(12)
    );
\sample_counter_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(13),
      Q => sample_counter_reg(13)
    );
\sample_counter_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(14),
      Q => sample_counter_reg(14)
    );
\sample_counter_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(15),
      Q => sample_counter_reg(15)
    );
\sample_counter_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(1),
      Q => sample_counter_reg(1)
    );
\sample_counter_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(2),
      Q => sample_counter_reg(2)
    );
\sample_counter_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(3),
      Q => sample_counter_reg(3)
    );
\sample_counter_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(4),
      Q => sample_counter_reg(4)
    );
\sample_counter_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(5),
      Q => sample_counter_reg(5)
    );
\sample_counter_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(6),
      Q => sample_counter_reg(6)
    );
\sample_counter_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(7),
      Q => sample_counter_reg(7)
    );
\sample_counter_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(8),
      Q => sample_counter_reg(8)
    );
\sample_counter_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_counter,
      CLR => busy_i_2_n_0,
      D => p_0_in(9),
      Q => sample_counter_reg(9)
    );
seq_id0_carry: unisim.vcomponents.CARRY8
     port map (
      CI => seq_id_reg(0),
      CI_TOP => '0',
      CO(7) => seq_id0_carry_n_0,
      CO(6) => seq_id0_carry_n_1,
      CO(5) => seq_id0_carry_n_2,
      CO(4) => seq_id0_carry_n_3,
      CO(3) => seq_id0_carry_n_4,
      CO(2) => seq_id0_carry_n_5,
      CO(1) => seq_id0_carry_n_6,
      CO(0) => seq_id0_carry_n_7,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => \p_0_in__0\(8 downto 1),
      S(7 downto 0) => seq_id_reg(8 downto 1)
    );
\seq_id0_carry__0\: unisim.vcomponents.CARRY8
     port map (
      CI => seq_id0_carry_n_0,
      CI_TOP => '0',
      CO(7 downto 6) => \NLW_seq_id0_carry__0_CO_UNCONNECTED\(7 downto 6),
      CO(5) => \seq_id0_carry__0_n_2\,
      CO(4) => \seq_id0_carry__0_n_3\,
      CO(3) => \seq_id0_carry__0_n_4\,
      CO(2) => \seq_id0_carry__0_n_5\,
      CO(1) => \seq_id0_carry__0_n_6\,
      CO(0) => \seq_id0_carry__0_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \NLW_seq_id0_carry__0_O_UNCONNECTED\(7),
      O(6 downto 0) => \p_0_in__0\(15 downto 9),
      S(7) => '0',
      S(6 downto 0) => seq_id_reg(15 downto 9)
    );
\seq_id[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => seq_id_reg(0),
      O => \p_0_in__0\(0)
    );
\seq_id[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000020000000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(2),
      I2 => beat_index(1),
      I3 => beat_index(3),
      I4 => beat_index(0),
      I5 => tready,
      O => seq_id
    );
\seq_id_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(0),
      Q => seq_id_reg(0)
    );
\seq_id_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(10),
      Q => seq_id_reg(10)
    );
\seq_id_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(11),
      Q => seq_id_reg(11)
    );
\seq_id_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(12),
      Q => seq_id_reg(12)
    );
\seq_id_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(13),
      Q => seq_id_reg(13)
    );
\seq_id_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(14),
      Q => seq_id_reg(14)
    );
\seq_id_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(15),
      Q => seq_id_reg(15)
    );
\seq_id_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(1),
      Q => seq_id_reg(1)
    );
\seq_id_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(2),
      Q => seq_id_reg(2)
    );
\seq_id_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(3),
      Q => seq_id_reg(3)
    );
\seq_id_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(4),
      Q => seq_id_reg(4)
    );
\seq_id_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(5),
      Q => seq_id_reg(5)
    );
\seq_id_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(6),
      Q => seq_id_reg(6)
    );
\seq_id_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(7),
      Q => seq_id_reg(7)
    );
\seq_id_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(8),
      Q => seq_id_reg(8)
    );
\seq_id_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => seq_id,
      CLR => busy_i_2_n_0,
      D => \p_0_in__0\(9),
      Q => seq_id_reg(9)
    );
\tdata[0]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(8),
      O => tdata(17)
    );
\tdata[10]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(2),
      O => tdata(26)
    );
\tdata[11]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(3),
      O => tdata(27)
    );
\tdata[12]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(4),
      O => tdata(28)
    );
\tdata[13]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(5),
      O => tdata(29)
    );
\tdata[14]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(6),
      O => tdata(30)
    );
\tdata[15]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(7),
      O => tdata(31)
    );
\tdata[16]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222220"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(8),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      I5 => beat_index(1),
      O => tdata(1)
    );
\tdata[17]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222220"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(9),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      I5 => beat_index(1),
      O => tdata(2)
    );
\tdata[18]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222220"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(10),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      I5 => beat_index(1),
      O => tdata(3)
    );
\tdata[19]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222220"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(11),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      I5 => beat_index(1),
      O => tdata(4)
    );
\tdata[1]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(9),
      O => tdata(18)
    );
\tdata[20]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222220"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(12),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      I5 => beat_index(1),
      O => tdata(5)
    );
\tdata[21]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222220"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(13),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      I5 => beat_index(1),
      O => tdata(6)
    );
\tdata[22]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222220"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(14),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      I5 => beat_index(1),
      O => tdata(7)
    );
\tdata[23]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222220"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(15),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      I5 => beat_index(1),
      O => tdata(8)
    );
\tdata[24]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(1),
      I2 => beat_index(0),
      I3 => beat_index(2),
      I4 => beat_index(3),
      O => tdata(9)
    );
\tdata[25]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222220"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(1),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      I5 => beat_index(1),
      O => tdata(10)
    );
\tdata[26]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"222222222222222A"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(2),
      I2 => beat_index(1),
      I3 => beat_index(0),
      I4 => beat_index(2),
      I5 => beat_index(3),
      O => tdata(11)
    );
\tdata[27]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222220"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(3),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      I5 => beat_index(1),
      O => tdata(12)
    );
\tdata[28]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222220"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(4),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      I5 => beat_index(1),
      O => tdata(13)
    );
\tdata[29]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222220"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(5),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      I5 => beat_index(1),
      O => tdata(14)
    );
\tdata[2]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(10),
      O => tdata(19)
    );
\tdata[30]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"222222222222222A"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(6),
      I2 => beat_index(1),
      I3 => beat_index(0),
      I4 => beat_index(2),
      I5 => beat_index(3),
      O => tdata(15)
    );
\tdata[31]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222222222220"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => sample_counter_reg(7),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      I5 => beat_index(1),
      O => tdata(16)
    );
\tdata[36]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(12),
      O => tdata(21)
    );
\tdata[3]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(11),
      O => tdata(20)
    );
\tdata[48]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(8),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(8),
      O => tdata(32)
    );
\tdata[49]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(9),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(9),
      O => tdata(33)
    );
\tdata[4]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAA00000002"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(1),
      I2 => beat_index(0),
      I3 => beat_index(2),
      I4 => beat_index(3),
      I5 => sample_counter_reg(12),
      O => tdata(0)
    );
\tdata[50]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(10),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(10),
      O => tdata(34)
    );
\tdata[51]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(11),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(11),
      O => tdata(35)
    );
\tdata[52]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(12),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(12),
      O => tdata(36)
    );
\tdata[53]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(13),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(13),
      O => tdata(37)
    );
\tdata[54]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(14),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(14),
      O => tdata(38)
    );
\tdata[55]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(15),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(15),
      O => tdata(39)
    );
\tdata[56]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000200000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => seq_id_reg(0),
      O => tdata(40)
    );
\tdata[57]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(1),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(1),
      O => tdata(41)
    );
\tdata[58]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(2),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(2),
      O => tdata(42)
    );
\tdata[59]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(3),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(3),
      O => tdata(43)
    );
\tdata[5]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(13),
      O => tdata(22)
    );
\tdata[60]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(4),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(4),
      O => tdata(44)
    );
\tdata[61]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(5),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(5),
      O => tdata(45)
    );
\tdata[62]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(6),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(6),
      O => tdata(46)
    );
\tdata[63]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08A8"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => seq_id_reg(7),
      I2 => \tdata[63]_INST_0_i_1_n_0\,
      I3 => sample_counter_reg(7),
      O => tdata(47)
    );
\tdata[63]_INST_0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => beat_index(3),
      I1 => beat_index(2),
      I2 => beat_index(0),
      I3 => beat_index(1),
      O => \tdata[63]_INST_0_i_1_n_0\
    );
\tdata[6]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(14),
      O => tdata(23)
    );
\tdata[7]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(15),
      O => tdata(24)
    );
\tdata[9]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => sample_counter_reg(1),
      O => tdata(25)
    );
tlast_INST_0: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => \^busy_reg_0\,
      I1 => beat_index(1),
      I2 => beat_index(3),
      I3 => beat_index(2),
      I4 => beat_index(0),
      O => tlast
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_ecpri_ecpri_packet_generat_0_0 is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    start : in STD_LOGIC;
    tready : in STD_LOGIC;
    tdata : out STD_LOGIC_VECTOR ( 63 downto 0 );
    tkeep : out STD_LOGIC_VECTOR ( 7 downto 0 );
    tvalid : out STD_LOGIC;
    tlast : out STD_LOGIC;
    busy : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of full_ecpri_ecpri_packet_generat_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of full_ecpri_ecpri_packet_generat_0_0 : entity is "full_ecpri_ecpri_packet_generat_0_0,ecpri_packet_generator,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of full_ecpri_ecpri_packet_generat_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of full_ecpri_ecpri_packet_generat_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of full_ecpri_ecpri_packet_generat_0_0 : entity is "ecpri_packet_generator,Vivado 2022.2";
end full_ecpri_ecpri_packet_generat_0_0;

architecture STRUCTURE of full_ecpri_ecpri_packet_generat_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^tdata\ : STD_LOGIC_VECTOR ( 63 downto 4 );
  signal \^tkeep\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF interface_axis, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_ecpri_clk, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tlast : signal is "xilinx.com:interface:axis:1.0 interface_axis TLAST";
  attribute X_INTERFACE_PARAMETER of tlast : signal is "XIL_INTERFACENAME interface_axis, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 156250000, PHASE 0.0, CLK_DOMAIN full_ecpri_clk, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tready : signal is "xilinx.com:interface:axis:1.0 interface_axis TREADY";
  attribute X_INTERFACE_INFO of tvalid : signal is "xilinx.com:interface:axis:1.0 interface_axis TVALID";
  attribute X_INTERFACE_INFO of tdata : signal is "xilinx.com:interface:axis:1.0 interface_axis TDATA";
  attribute X_INTERFACE_INFO of tkeep : signal is "xilinx.com:interface:axis:1.0 interface_axis TKEEP";
begin
  busy <= \^tkeep\(7);
  tdata(63 downto 41) <= \^tdata\(63 downto 41);
  tdata(40) <= \^tkeep\(7);
  tdata(39 downto 16) <= \^tdata\(39 downto 16);
  tdata(15 downto 9) <= \^tdata\(47 downto 41);
  tdata(8) <= \<const0>\;
  tdata(7 downto 5) <= \^tdata\(39 downto 37);
  tdata(4) <= \^tdata\(4);
  tdata(3 downto 0) <= \^tdata\(35 downto 32);
  tkeep(7) <= \^tkeep\(7);
  tkeep(6) <= \^tkeep\(7);
  tkeep(5) <= \^tkeep\(7);
  tkeep(4) <= \^tkeep\(7);
  tkeep(3) <= \^tkeep\(7);
  tkeep(2) <= \^tkeep\(7);
  tkeep(1) <= \^tkeep\(7);
  tkeep(0) <= \^tkeep\(7);
  tvalid <= \^tkeep\(7);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.full_ecpri_ecpri_packet_generat_0_0_ecpri_packet_generator
     port map (
      busy_reg_0 => \^tkeep\(7),
      clk => clk,
      rst_n => rst_n,
      start => start,
      tdata(47 downto 25) => \^tdata\(63 downto 41),
      tdata(24 downto 1) => \^tdata\(39 downto 16),
      tdata(0) => \^tdata\(4),
      tlast => tlast,
      tready => tready
    );
end STRUCTURE;
