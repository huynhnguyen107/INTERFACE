-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Thu Dec 17 09:33:32 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {d:/FPGA/Vivaldo
--               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_ethernet_decapsulati_0_0/full_ecpri_ethernet_decapsulati_0_0_sim_netlist.vhdl}
-- Design      : full_ecpri_ethernet_decapsulati_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_ecpri_ethernet_decapsulati_0_0_ethernet_decapsulation is
  port (
    m_tdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    packet_count : out STD_LOGIC_VECTOR ( 31 downto 0 );
    error_count : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_tlast : out STD_LOGIC;
    m_tkeep : out STD_LOGIC_VECTOR ( 6 downto 0 );
    s_tready : out STD_LOGIC;
    clk : in STD_LOGIC;
    s_tdata : in STD_LOGIC_VECTOR ( 63 downto 0 );
    s_tlast : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    s_tvalid : in STD_LOGIC;
    m_tready : in STD_LOGIC;
    s_tkeep : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_ecpri_ethernet_decapsulati_0_0_ethernet_decapsulation : entity is "ethernet_decapsulation";
end full_ecpri_ethernet_decapsulati_0_0_ethernet_decapsulation;

architecture STRUCTURE of full_ecpri_ethernet_decapsulati_0_0_ethernet_decapsulation is
  signal \^error_count\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \error_count[31]_i_10_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_11_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_12_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_13_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_14_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_15_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_16_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_1_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_3_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_4_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_5_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_6_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_7_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_8_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_9_n_0\ : STD_LOGIC;
  signal \error_count[7]_i_2_n_0\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_10\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_11\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_12\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_13\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_14\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_15\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_8\ : STD_LOGIC;
  signal \error_count_reg[15]_i_1_n_9\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_1\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_10\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_11\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_12\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_13\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_14\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_15\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_2\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_3\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_4\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_5\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_6\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_7\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_8\ : STD_LOGIC;
  signal \error_count_reg[23]_i_1_n_9\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_1\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_10\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_11\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_12\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_13\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_14\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_15\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_2\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_3\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_4\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_5\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_6\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_7\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_8\ : STD_LOGIC;
  signal \error_count_reg[31]_i_2_n_9\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_10\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_11\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_12\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_13\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_14\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_15\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_8\ : STD_LOGIC;
  signal \error_count_reg[7]_i_1_n_9\ : STD_LOGIC;
  signal \^packet_count\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \packet_count[31]_i_1_n_0\ : STD_LOGIC;
  signal \packet_count[7]_i_2_n_0\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_10\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_11\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_12\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_13\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_14\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_15\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_8\ : STD_LOGIC;
  signal \packet_count_reg[15]_i_1_n_9\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_1\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_10\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_11\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_12\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_13\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_14\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_15\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_2\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_3\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_4\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_5\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_6\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_7\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_8\ : STD_LOGIC;
  signal \packet_count_reg[23]_i_1_n_9\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_1\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_10\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_11\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_12\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_13\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_14\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_15\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_2\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_3\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_4\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_5\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_6\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_7\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_8\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_2_n_9\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_10\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_11\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_12\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_13\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_14\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_15\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_8\ : STD_LOGIC;
  signal \packet_count_reg[7]_i_1_n_9\ : STD_LOGIC;
  signal \prev_data[15]_i_2_n_0\ : STD_LOGIC;
  signal s_fire : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \state[0]_i_1_n_0\ : STD_LOGIC;
  signal \state[0]_i_2_n_0\ : STD_LOGIC;
  signal \state[0]_i_3_n_0\ : STD_LOGIC;
  signal \state[0]_i_4_n_0\ : STD_LOGIC;
  signal \state[1]_i_1_n_0\ : STD_LOGIC;
  signal \state[1]_i_2_n_0\ : STD_LOGIC;
  signal \state[1]_i_3_n_0\ : STD_LOGIC;
  signal \state[1]_i_4_n_0\ : STD_LOGIC;
  signal \state[1]_i_5_n_0\ : STD_LOGIC;
  signal \state[1]_i_6_n_0\ : STD_LOGIC;
  signal \state[1]_i_7_n_0\ : STD_LOGIC;
  signal \NLW_error_count_reg[31]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \NLW_packet_count_reg[31]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \error_count[31]_i_10\ : label is "soft_lutpair1";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \error_count_reg[15]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \error_count_reg[23]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \error_count_reg[31]_i_2\ : label is 16;
  attribute ADDER_THRESHOLD of \error_count_reg[7]_i_1\ : label is 16;
  attribute SOFT_HLUTNM of \m_tkeep[6]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \m_tkeep[7]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of m_tlast_INST_0 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of m_tvalid_INST_0 : label is "soft_lutpair2";
  attribute ADDER_THRESHOLD of \packet_count_reg[15]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \packet_count_reg[23]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \packet_count_reg[31]_i_2\ : label is 16;
  attribute ADDER_THRESHOLD of \packet_count_reg[7]_i_1\ : label is 16;
  attribute SOFT_HLUTNM of s_tready_INST_0 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \state[0]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \state[1]_i_2\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \state[1]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \state[1]_i_5\ : label is "soft_lutpair3";
begin
  error_count(31 downto 0) <= \^error_count\(31 downto 0);
  packet_count(31 downto 0) <= \^packet_count\(31 downto 0);
\error_count[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF00400000"
    )
        port map (
      I0 => state(1),
      I1 => rst_n,
      I2 => s_tvalid,
      I3 => s_tdata(33),
      I4 => \error_count[31]_i_3_n_0\,
      I5 => \error_count[31]_i_4_n_0\,
      O => \error_count[31]_i_1_n_0\
    );
\error_count[31]_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => s_tvalid,
      I1 => rst_n,
      I2 => state(1),
      O => \error_count[31]_i_10_n_0\
    );
\error_count[31]_i_11\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => s_tdata(44),
      I1 => s_tdata(43),
      I2 => s_tdata(46),
      I3 => s_tdata(45),
      O => \error_count[31]_i_11_n_0\
    );
\error_count[31]_i_12\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFD"
    )
        port map (
      I0 => s_tdata(1),
      I1 => s_tdata(2),
      I2 => s_tdata(4),
      I3 => s_tdata(3),
      O => \error_count[31]_i_12_n_0\
    );
\error_count[31]_i_13\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => s_tdata(26),
      I1 => s_tdata(25),
      I2 => s_tdata(28),
      I3 => s_tdata(27),
      O => \error_count[31]_i_13_n_0\
    );
\error_count[31]_i_14\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => s_tdata(37),
      I1 => s_tdata(35),
      I2 => s_tdata(42),
      I3 => s_tdata(39),
      O => \error_count[31]_i_14_n_0\
    );
\error_count[31]_i_15\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => s_tdata(18),
      I1 => s_tdata(17),
      I2 => s_tdata(20),
      I3 => s_tdata(19),
      O => \error_count[31]_i_15_n_0\
    );
\error_count[31]_i_16\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => s_tdata(10),
      I1 => s_tdata(9),
      I2 => s_tdata(12),
      I3 => s_tdata(11),
      O => \error_count[31]_i_16_n_0\
    );
\error_count[31]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \error_count[31]_i_5_n_0\,
      I1 => \error_count[31]_i_6_n_0\,
      I2 => \error_count[31]_i_7_n_0\,
      I3 => \error_count[31]_i_8_n_0\,
      I4 => \error_count[31]_i_9_n_0\,
      O => \error_count[31]_i_3_n_0\
    );
\error_count[31]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0E0F0C0F0F0F0C0"
    )
        port map (
      I0 => \state[0]_i_3_n_0\,
      I1 => \state[1]_i_4_n_0\,
      I2 => \error_count[31]_i_10_n_0\,
      I3 => s_tlast,
      I4 => s_tdata(33),
      I5 => state(0),
      O => \error_count[31]_i_4_n_0\
    );
\error_count[31]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => state(0),
      I1 => s_tdata(47),
      I2 => s_tdata(0),
      I3 => \error_count[31]_i_11_n_0\,
      I4 => \error_count[31]_i_12_n_0\,
      O => \error_count[31]_i_5_n_0\
    );
\error_count[31]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => s_tdata(23),
      I1 => s_tdata(24),
      I2 => s_tdata(21),
      I3 => s_tdata(22),
      I4 => \error_count[31]_i_13_n_0\,
      O => \error_count[31]_i_6_n_0\
    );
\error_count[31]_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => s_tdata(31),
      I1 => s_tdata(34),
      I2 => s_tdata(29),
      I3 => s_tdata(30),
      I4 => \error_count[31]_i_14_n_0\,
      O => \error_count[31]_i_7_n_0\
    );
\error_count[31]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => s_tdata(15),
      I1 => s_tdata(16),
      I2 => s_tdata(13),
      I3 => s_tdata(14),
      I4 => \error_count[31]_i_15_n_0\,
      O => \error_count[31]_i_8_n_0\
    );
\error_count[31]_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => s_tdata(7),
      I1 => s_tdata(8),
      I2 => s_tdata(5),
      I3 => s_tdata(6),
      I4 => \error_count[31]_i_16_n_0\,
      O => \error_count[31]_i_9_n_0\
    );
\error_count[7]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^error_count\(0),
      O => \error_count[7]_i_2_n_0\
    );
\error_count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[7]_i_1_n_15\,
      Q => \^error_count\(0)
    );
\error_count_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[15]_i_1_n_13\,
      Q => \^error_count\(10)
    );
\error_count_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[15]_i_1_n_12\,
      Q => \^error_count\(11)
    );
\error_count_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[15]_i_1_n_11\,
      Q => \^error_count\(12)
    );
\error_count_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[15]_i_1_n_10\,
      Q => \^error_count\(13)
    );
\error_count_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[15]_i_1_n_9\,
      Q => \^error_count\(14)
    );
\error_count_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[15]_i_1_n_8\,
      Q => \^error_count\(15)
    );
\error_count_reg[15]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \error_count_reg[7]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \error_count_reg[15]_i_1_n_0\,
      CO(6) => \error_count_reg[15]_i_1_n_1\,
      CO(5) => \error_count_reg[15]_i_1_n_2\,
      CO(4) => \error_count_reg[15]_i_1_n_3\,
      CO(3) => \error_count_reg[15]_i_1_n_4\,
      CO(2) => \error_count_reg[15]_i_1_n_5\,
      CO(1) => \error_count_reg[15]_i_1_n_6\,
      CO(0) => \error_count_reg[15]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \error_count_reg[15]_i_1_n_8\,
      O(6) => \error_count_reg[15]_i_1_n_9\,
      O(5) => \error_count_reg[15]_i_1_n_10\,
      O(4) => \error_count_reg[15]_i_1_n_11\,
      O(3) => \error_count_reg[15]_i_1_n_12\,
      O(2) => \error_count_reg[15]_i_1_n_13\,
      O(1) => \error_count_reg[15]_i_1_n_14\,
      O(0) => \error_count_reg[15]_i_1_n_15\,
      S(7 downto 0) => \^error_count\(15 downto 8)
    );
\error_count_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[23]_i_1_n_15\,
      Q => \^error_count\(16)
    );
\error_count_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[23]_i_1_n_14\,
      Q => \^error_count\(17)
    );
\error_count_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[23]_i_1_n_13\,
      Q => \^error_count\(18)
    );
\error_count_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[23]_i_1_n_12\,
      Q => \^error_count\(19)
    );
\error_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[7]_i_1_n_14\,
      Q => \^error_count\(1)
    );
\error_count_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[23]_i_1_n_11\,
      Q => \^error_count\(20)
    );
\error_count_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[23]_i_1_n_10\,
      Q => \^error_count\(21)
    );
\error_count_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[23]_i_1_n_9\,
      Q => \^error_count\(22)
    );
\error_count_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[23]_i_1_n_8\,
      Q => \^error_count\(23)
    );
\error_count_reg[23]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \error_count_reg[15]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \error_count_reg[23]_i_1_n_0\,
      CO(6) => \error_count_reg[23]_i_1_n_1\,
      CO(5) => \error_count_reg[23]_i_1_n_2\,
      CO(4) => \error_count_reg[23]_i_1_n_3\,
      CO(3) => \error_count_reg[23]_i_1_n_4\,
      CO(2) => \error_count_reg[23]_i_1_n_5\,
      CO(1) => \error_count_reg[23]_i_1_n_6\,
      CO(0) => \error_count_reg[23]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \error_count_reg[23]_i_1_n_8\,
      O(6) => \error_count_reg[23]_i_1_n_9\,
      O(5) => \error_count_reg[23]_i_1_n_10\,
      O(4) => \error_count_reg[23]_i_1_n_11\,
      O(3) => \error_count_reg[23]_i_1_n_12\,
      O(2) => \error_count_reg[23]_i_1_n_13\,
      O(1) => \error_count_reg[23]_i_1_n_14\,
      O(0) => \error_count_reg[23]_i_1_n_15\,
      S(7 downto 0) => \^error_count\(23 downto 16)
    );
\error_count_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[31]_i_2_n_15\,
      Q => \^error_count\(24)
    );
\error_count_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[31]_i_2_n_14\,
      Q => \^error_count\(25)
    );
\error_count_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[31]_i_2_n_13\,
      Q => \^error_count\(26)
    );
\error_count_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[31]_i_2_n_12\,
      Q => \^error_count\(27)
    );
\error_count_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[31]_i_2_n_11\,
      Q => \^error_count\(28)
    );
\error_count_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[31]_i_2_n_10\,
      Q => \^error_count\(29)
    );
\error_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[7]_i_1_n_13\,
      Q => \^error_count\(2)
    );
\error_count_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[31]_i_2_n_9\,
      Q => \^error_count\(30)
    );
\error_count_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[31]_i_2_n_8\,
      Q => \^error_count\(31)
    );
\error_count_reg[31]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => \error_count_reg[23]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_error_count_reg[31]_i_2_CO_UNCONNECTED\(7),
      CO(6) => \error_count_reg[31]_i_2_n_1\,
      CO(5) => \error_count_reg[31]_i_2_n_2\,
      CO(4) => \error_count_reg[31]_i_2_n_3\,
      CO(3) => \error_count_reg[31]_i_2_n_4\,
      CO(2) => \error_count_reg[31]_i_2_n_5\,
      CO(1) => \error_count_reg[31]_i_2_n_6\,
      CO(0) => \error_count_reg[31]_i_2_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \error_count_reg[31]_i_2_n_8\,
      O(6) => \error_count_reg[31]_i_2_n_9\,
      O(5) => \error_count_reg[31]_i_2_n_10\,
      O(4) => \error_count_reg[31]_i_2_n_11\,
      O(3) => \error_count_reg[31]_i_2_n_12\,
      O(2) => \error_count_reg[31]_i_2_n_13\,
      O(1) => \error_count_reg[31]_i_2_n_14\,
      O(0) => \error_count_reg[31]_i_2_n_15\,
      S(7 downto 0) => \^error_count\(31 downto 24)
    );
\error_count_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[7]_i_1_n_12\,
      Q => \^error_count\(3)
    );
\error_count_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[7]_i_1_n_11\,
      Q => \^error_count\(4)
    );
\error_count_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[7]_i_1_n_10\,
      Q => \^error_count\(5)
    );
\error_count_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[7]_i_1_n_9\,
      Q => \^error_count\(6)
    );
\error_count_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[7]_i_1_n_8\,
      Q => \^error_count\(7)
    );
\error_count_reg[7]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \error_count_reg[7]_i_1_n_0\,
      CO(6) => \error_count_reg[7]_i_1_n_1\,
      CO(5) => \error_count_reg[7]_i_1_n_2\,
      CO(4) => \error_count_reg[7]_i_1_n_3\,
      CO(3) => \error_count_reg[7]_i_1_n_4\,
      CO(2) => \error_count_reg[7]_i_1_n_5\,
      CO(1) => \error_count_reg[7]_i_1_n_6\,
      CO(0) => \error_count_reg[7]_i_1_n_7\,
      DI(7 downto 0) => B"00000001",
      O(7) => \error_count_reg[7]_i_1_n_8\,
      O(6) => \error_count_reg[7]_i_1_n_9\,
      O(5) => \error_count_reg[7]_i_1_n_10\,
      O(4) => \error_count_reg[7]_i_1_n_11\,
      O(3) => \error_count_reg[7]_i_1_n_12\,
      O(2) => \error_count_reg[7]_i_1_n_13\,
      O(1) => \error_count_reg[7]_i_1_n_14\,
      O(0) => \error_count_reg[7]_i_1_n_15\,
      S(7 downto 1) => \^error_count\(7 downto 1),
      S(0) => \error_count[7]_i_2_n_0\
    );
\error_count_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[15]_i_1_n_15\,
      Q => \^error_count\(8)
    );
\error_count_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \error_count_reg[15]_i_1_n_14\,
      Q => \^error_count\(9)
    );
\m_tkeep[2]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08000000"
    )
        port map (
      I0 => rst_n,
      I1 => s_tvalid,
      I2 => state(0),
      I3 => state(1),
      I4 => s_tkeep(0),
      O => m_tkeep(1)
    );
\m_tkeep[3]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08000000"
    )
        port map (
      I0 => rst_n,
      I1 => s_tvalid,
      I2 => state(0),
      I3 => state(1),
      I4 => s_tkeep(1),
      O => m_tkeep(2)
    );
\m_tkeep[4]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08000000"
    )
        port map (
      I0 => rst_n,
      I1 => s_tvalid,
      I2 => state(0),
      I3 => state(1),
      I4 => s_tkeep(2),
      O => m_tkeep(3)
    );
\m_tkeep[5]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08000000"
    )
        port map (
      I0 => rst_n,
      I1 => s_tvalid,
      I2 => state(0),
      I3 => state(1),
      I4 => s_tkeep(3),
      O => m_tkeep(4)
    );
\m_tkeep[6]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08000000"
    )
        port map (
      I0 => rst_n,
      I1 => s_tvalid,
      I2 => state(0),
      I3 => state(1),
      I4 => s_tkeep(4),
      O => m_tkeep(5)
    );
\m_tkeep[7]_INST_0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08000000"
    )
        port map (
      I0 => rst_n,
      I1 => s_tvalid,
      I2 => state(0),
      I3 => state(1),
      I4 => s_tkeep(5),
      O => m_tkeep(6)
    );
m_tlast_INST_0: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08000000"
    )
        port map (
      I0 => rst_n,
      I1 => s_tvalid,
      I2 => state(0),
      I3 => state(1),
      I4 => s_tlast,
      O => m_tlast
    );
m_tvalid_INST_0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => state(1),
      I1 => state(0),
      I2 => s_tvalid,
      I3 => rst_n,
      O => m_tkeep(0)
    );
\packet_count[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000800000000000"
    )
        port map (
      I0 => s_tlast,
      I1 => m_tready,
      I2 => rst_n,
      I3 => s_tvalid,
      I4 => state(0),
      I5 => state(1),
      O => \packet_count[31]_i_1_n_0\
    );
\packet_count[7]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^packet_count\(0),
      O => \packet_count[7]_i_2_n_0\
    );
\packet_count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_15\,
      Q => \^packet_count\(0)
    );
\packet_count_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_13\,
      Q => \^packet_count\(10)
    );
\packet_count_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_12\,
      Q => \^packet_count\(11)
    );
\packet_count_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_11\,
      Q => \^packet_count\(12)
    );
\packet_count_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_10\,
      Q => \^packet_count\(13)
    );
\packet_count_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_9\,
      Q => \^packet_count\(14)
    );
\packet_count_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_8\,
      Q => \^packet_count\(15)
    );
\packet_count_reg[15]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \packet_count_reg[7]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \packet_count_reg[15]_i_1_n_0\,
      CO(6) => \packet_count_reg[15]_i_1_n_1\,
      CO(5) => \packet_count_reg[15]_i_1_n_2\,
      CO(4) => \packet_count_reg[15]_i_1_n_3\,
      CO(3) => \packet_count_reg[15]_i_1_n_4\,
      CO(2) => \packet_count_reg[15]_i_1_n_5\,
      CO(1) => \packet_count_reg[15]_i_1_n_6\,
      CO(0) => \packet_count_reg[15]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \packet_count_reg[15]_i_1_n_8\,
      O(6) => \packet_count_reg[15]_i_1_n_9\,
      O(5) => \packet_count_reg[15]_i_1_n_10\,
      O(4) => \packet_count_reg[15]_i_1_n_11\,
      O(3) => \packet_count_reg[15]_i_1_n_12\,
      O(2) => \packet_count_reg[15]_i_1_n_13\,
      O(1) => \packet_count_reg[15]_i_1_n_14\,
      O(0) => \packet_count_reg[15]_i_1_n_15\,
      S(7 downto 0) => \^packet_count\(15 downto 8)
    );
\packet_count_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_15\,
      Q => \^packet_count\(16)
    );
\packet_count_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_14\,
      Q => \^packet_count\(17)
    );
\packet_count_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_13\,
      Q => \^packet_count\(18)
    );
\packet_count_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_12\,
      Q => \^packet_count\(19)
    );
\packet_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_14\,
      Q => \^packet_count\(1)
    );
\packet_count_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_11\,
      Q => \^packet_count\(20)
    );
\packet_count_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_10\,
      Q => \^packet_count\(21)
    );
\packet_count_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_9\,
      Q => \^packet_count\(22)
    );
\packet_count_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_8\,
      Q => \^packet_count\(23)
    );
\packet_count_reg[23]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \packet_count_reg[15]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \packet_count_reg[23]_i_1_n_0\,
      CO(6) => \packet_count_reg[23]_i_1_n_1\,
      CO(5) => \packet_count_reg[23]_i_1_n_2\,
      CO(4) => \packet_count_reg[23]_i_1_n_3\,
      CO(3) => \packet_count_reg[23]_i_1_n_4\,
      CO(2) => \packet_count_reg[23]_i_1_n_5\,
      CO(1) => \packet_count_reg[23]_i_1_n_6\,
      CO(0) => \packet_count_reg[23]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \packet_count_reg[23]_i_1_n_8\,
      O(6) => \packet_count_reg[23]_i_1_n_9\,
      O(5) => \packet_count_reg[23]_i_1_n_10\,
      O(4) => \packet_count_reg[23]_i_1_n_11\,
      O(3) => \packet_count_reg[23]_i_1_n_12\,
      O(2) => \packet_count_reg[23]_i_1_n_13\,
      O(1) => \packet_count_reg[23]_i_1_n_14\,
      O(0) => \packet_count_reg[23]_i_1_n_15\,
      S(7 downto 0) => \^packet_count\(23 downto 16)
    );
\packet_count_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_2_n_15\,
      Q => \^packet_count\(24)
    );
\packet_count_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_2_n_14\,
      Q => \^packet_count\(25)
    );
\packet_count_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_2_n_13\,
      Q => \^packet_count\(26)
    );
\packet_count_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_2_n_12\,
      Q => \^packet_count\(27)
    );
\packet_count_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_2_n_11\,
      Q => \^packet_count\(28)
    );
\packet_count_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_2_n_10\,
      Q => \^packet_count\(29)
    );
\packet_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_13\,
      Q => \^packet_count\(2)
    );
\packet_count_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_2_n_9\,
      Q => \^packet_count\(30)
    );
\packet_count_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_2_n_8\,
      Q => \^packet_count\(31)
    );
\packet_count_reg[31]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => \packet_count_reg[23]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_packet_count_reg[31]_i_2_CO_UNCONNECTED\(7),
      CO(6) => \packet_count_reg[31]_i_2_n_1\,
      CO(5) => \packet_count_reg[31]_i_2_n_2\,
      CO(4) => \packet_count_reg[31]_i_2_n_3\,
      CO(3) => \packet_count_reg[31]_i_2_n_4\,
      CO(2) => \packet_count_reg[31]_i_2_n_5\,
      CO(1) => \packet_count_reg[31]_i_2_n_6\,
      CO(0) => \packet_count_reg[31]_i_2_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \packet_count_reg[31]_i_2_n_8\,
      O(6) => \packet_count_reg[31]_i_2_n_9\,
      O(5) => \packet_count_reg[31]_i_2_n_10\,
      O(4) => \packet_count_reg[31]_i_2_n_11\,
      O(3) => \packet_count_reg[31]_i_2_n_12\,
      O(2) => \packet_count_reg[31]_i_2_n_13\,
      O(1) => \packet_count_reg[31]_i_2_n_14\,
      O(0) => \packet_count_reg[31]_i_2_n_15\,
      S(7 downto 0) => \^packet_count\(31 downto 24)
    );
\packet_count_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_12\,
      Q => \^packet_count\(3)
    );
\packet_count_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_11\,
      Q => \^packet_count\(4)
    );
\packet_count_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_10\,
      Q => \^packet_count\(5)
    );
\packet_count_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_9\,
      Q => \^packet_count\(6)
    );
\packet_count_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_8\,
      Q => \^packet_count\(7)
    );
\packet_count_reg[7]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \packet_count_reg[7]_i_1_n_0\,
      CO(6) => \packet_count_reg[7]_i_1_n_1\,
      CO(5) => \packet_count_reg[7]_i_1_n_2\,
      CO(4) => \packet_count_reg[7]_i_1_n_3\,
      CO(3) => \packet_count_reg[7]_i_1_n_4\,
      CO(2) => \packet_count_reg[7]_i_1_n_5\,
      CO(1) => \packet_count_reg[7]_i_1_n_6\,
      CO(0) => \packet_count_reg[7]_i_1_n_7\,
      DI(7 downto 0) => B"00000001",
      O(7) => \packet_count_reg[7]_i_1_n_8\,
      O(6) => \packet_count_reg[7]_i_1_n_9\,
      O(5) => \packet_count_reg[7]_i_1_n_10\,
      O(4) => \packet_count_reg[7]_i_1_n_11\,
      O(3) => \packet_count_reg[7]_i_1_n_12\,
      O(2) => \packet_count_reg[7]_i_1_n_13\,
      O(1) => \packet_count_reg[7]_i_1_n_14\,
      O(0) => \packet_count_reg[7]_i_1_n_15\,
      S(7 downto 1) => \^packet_count\(7 downto 1),
      S(0) => \packet_count[7]_i_2_n_0\
    );
\packet_count_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_15\,
      Q => \^packet_count\(8)
    );
\packet_count_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_count[31]_i_1_n_0\,
      CLR => \prev_data[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_14\,
      Q => \^packet_count\(9)
    );
\prev_data[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F000D000"
    )
        port map (
      I0 => state(1),
      I1 => state(0),
      I2 => rst_n,
      I3 => s_tvalid,
      I4 => m_tready,
      O => s_fire
    );
\prev_data[15]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => \prev_data[15]_i_2_n_0\
    );
\prev_data_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(48),
      Q => m_tdata(0)
    );
\prev_data_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(58),
      Q => m_tdata(10)
    );
\prev_data_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(59),
      Q => m_tdata(11)
    );
\prev_data_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(60),
      Q => m_tdata(12)
    );
\prev_data_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(61),
      Q => m_tdata(13)
    );
\prev_data_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(62),
      Q => m_tdata(14)
    );
\prev_data_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(63),
      Q => m_tdata(15)
    );
\prev_data_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(49),
      Q => m_tdata(1)
    );
\prev_data_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(50),
      Q => m_tdata(2)
    );
\prev_data_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(51),
      Q => m_tdata(3)
    );
\prev_data_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(52),
      Q => m_tdata(4)
    );
\prev_data_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(53),
      Q => m_tdata(5)
    );
\prev_data_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(54),
      Q => m_tdata(6)
    );
\prev_data_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(55),
      Q => m_tdata(7)
    );
\prev_data_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(56),
      Q => m_tdata(8)
    );
\prev_data_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => s_fire,
      CLR => \prev_data[15]_i_2_n_0\,
      D => s_tdata(57),
      Q => m_tdata(9)
    );
s_tready_INST_0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF00"
    )
        port map (
      I0 => m_tready,
      I1 => state(0),
      I2 => state(1),
      I3 => rst_n,
      O => s_tready
    );
\state[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0F0FFFDF0F0F0F0"
    )
        port map (
      I0 => s_tdata(33),
      I1 => \state[1]_i_4_n_0\,
      I2 => \state[0]_i_2_n_0\,
      I3 => \state[0]_i_3_n_0\,
      I4 => s_tlast,
      I5 => state(0),
      O => \state[0]_i_1_n_0\
    );
\state[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7700F708"
    )
        port map (
      I0 => rst_n,
      I1 => s_tvalid,
      I2 => state(1),
      I3 => state(0),
      I4 => s_tlast,
      O => \state[0]_i_2_n_0\
    );
\state[0]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFFFFFF"
    )
        port map (
      I0 => \state[0]_i_4_n_0\,
      I1 => s_tdata(42),
      I2 => s_tdata(43),
      I3 => s_tdata(37),
      I4 => s_tdata(39),
      O => \state[0]_i_3_n_0\
    );
\state[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => s_tdata(46),
      I1 => s_tdata(47),
      I2 => s_tdata(44),
      I3 => s_tdata(45),
      I4 => s_tdata(35),
      I5 => s_tdata(34),
      O => \state[0]_i_4_n_0\
    );
\state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EEEEEEFFEEEEEEFE"
    )
        port map (
      I0 => \state[1]_i_2_n_0\,
      I1 => \state[1]_i_3_n_0\,
      I2 => \state[1]_i_4_n_0\,
      I3 => \state[1]_i_5_n_0\,
      I4 => s_tlast,
      I5 => \error_count[31]_i_3_n_0\,
      O => \state[1]_i_1_n_0\
    );
\state[1]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5700"
    )
        port map (
      I0 => s_tlast,
      I1 => m_tready,
      I2 => state(0),
      I3 => state(1),
      O => \state[1]_i_2_n_0\
    );
\state[1]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"22F0F0F0"
    )
        port map (
      I0 => s_tdata(33),
      I1 => s_tlast,
      I2 => state(1),
      I3 => rst_n,
      I4 => s_tvalid,
      O => \state[1]_i_3_n_0\
    );
\state[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFBFFFFFFF"
    )
        port map (
      I0 => \state[1]_i_6_n_0\,
      I1 => s_tkeep(4),
      I2 => s_tkeep(3),
      I3 => s_tkeep(6),
      I4 => s_tkeep(5),
      I5 => \state[1]_i_7_n_0\,
      O => \state[1]_i_4_n_0\
    );
\state[1]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => rst_n,
      I1 => s_tvalid,
      O => \state[1]_i_5_n_0\
    );
\state[1]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFD"
    )
        port map (
      I0 => s_tkeep(7),
      I1 => s_tdata(32),
      I2 => s_tdata(38),
      I3 => s_tdata(36),
      O => \state[1]_i_6_n_0\
    );
\state[1]_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DFFFFFFF"
    )
        port map (
      I0 => s_tkeep(0),
      I1 => s_tdata(40),
      I2 => s_tdata(41),
      I3 => s_tkeep(2),
      I4 => s_tkeep(1),
      O => \state[1]_i_7_n_0\
    );
\state_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \prev_data[15]_i_2_n_0\,
      D => \state[0]_i_1_n_0\,
      Q => state(0)
    );
\state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \prev_data[15]_i_2_n_0\,
      D => \state[1]_i_1_n_0\,
      Q => state(1)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_ecpri_ethernet_decapsulati_0_0 is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    s_tdata : in STD_LOGIC_VECTOR ( 63 downto 0 );
    s_tkeep : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_tvalid : in STD_LOGIC;
    s_tlast : in STD_LOGIC;
    s_tready : out STD_LOGIC;
    m_tdata : out STD_LOGIC_VECTOR ( 63 downto 0 );
    m_tkeep : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_tvalid : out STD_LOGIC;
    m_tlast : out STD_LOGIC;
    m_tready : in STD_LOGIC;
    packet_count : out STD_LOGIC_VECTOR ( 31 downto 0 );
    error_count : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of full_ecpri_ethernet_decapsulati_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of full_ecpri_ethernet_decapsulati_0_0 : entity is "full_ecpri_ethernet_decapsulati_0_0,ethernet_decapsulation,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of full_ecpri_ethernet_decapsulati_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of full_ecpri_ethernet_decapsulati_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of full_ecpri_ethernet_decapsulati_0_0 : entity is "ethernet_decapsulation,Vivado 2022.2";
end full_ecpri_ethernet_decapsulati_0_0;

architecture STRUCTURE of full_ecpri_ethernet_decapsulati_0_0 is
  signal \^m_tdata\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \^m_tkeep\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \^s_tdata\ : STD_LOGIC_VECTOR ( 63 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m:s, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_ecpri_clk_rx, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_tlast : signal is "xilinx.com:interface:axis:1.0 m TLAST";
  attribute X_INTERFACE_INFO of m_tready : signal is "xilinx.com:interface:axis:1.0 m TREADY";
  attribute X_INTERFACE_PARAMETER of m_tready : signal is "XIL_INTERFACENAME m, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 156250000, PHASE 0.0, CLK_DOMAIN full_ecpri_clk_rx, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_tvalid : signal is "xilinx.com:interface:axis:1.0 m TVALID";
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_tlast : signal is "xilinx.com:interface:axis:1.0 s TLAST";
  attribute X_INTERFACE_INFO of s_tready : signal is "xilinx.com:interface:axis:1.0 s TREADY";
  attribute X_INTERFACE_PARAMETER of s_tready : signal is "XIL_INTERFACENAME s, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 156250000, PHASE 0.0, CLK_DOMAIN full_ecpri_clk_rx, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_tvalid : signal is "xilinx.com:interface:axis:1.0 s TVALID";
  attribute X_INTERFACE_INFO of m_tdata : signal is "xilinx.com:interface:axis:1.0 m TDATA";
  attribute X_INTERFACE_INFO of m_tkeep : signal is "xilinx.com:interface:axis:1.0 m TKEEP";
  attribute X_INTERFACE_INFO of s_tdata : signal is "xilinx.com:interface:axis:1.0 s TDATA";
  attribute X_INTERFACE_INFO of s_tkeep : signal is "xilinx.com:interface:axis:1.0 s TKEEP";
begin
  \^s_tdata\(63 downto 0) <= s_tdata(63 downto 0);
  m_tdata(63 downto 16) <= \^s_tdata\(47 downto 0);
  m_tdata(15 downto 0) <= \^m_tdata\(15 downto 0);
  m_tkeep(7 downto 2) <= \^m_tkeep\(7 downto 2);
  m_tkeep(1) <= \^m_tkeep\(0);
  m_tkeep(0) <= \^m_tkeep\(0);
  m_tvalid <= \^m_tkeep\(0);
inst: entity work.full_ecpri_ethernet_decapsulati_0_0_ethernet_decapsulation
     port map (
      clk => clk,
      error_count(31 downto 0) => error_count(31 downto 0),
      m_tdata(15 downto 0) => \^m_tdata\(15 downto 0),
      m_tkeep(6 downto 1) => \^m_tkeep\(7 downto 2),
      m_tkeep(0) => \^m_tkeep\(0),
      m_tlast => m_tlast,
      m_tready => m_tready,
      packet_count(31 downto 0) => packet_count(31 downto 0),
      rst_n => rst_n,
      s_tdata(63 downto 0) => \^s_tdata\(63 downto 0),
      s_tkeep(7 downto 0) => s_tkeep(7 downto 0),
      s_tlast => s_tlast,
      s_tready => s_tready,
      s_tvalid => s_tvalid
    );
end STRUCTURE;
