-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Thu Dec 17 09:33:32 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {d:/FPGA/Vivaldo
--               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_ethernet_encapsulati_0_0/full_ecpri_ethernet_encapsulati_0_0_sim_netlist.vhdl}
-- Design      : full_ecpri_ethernet_encapsulati_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_ecpri_ethernet_encapsulati_0_0_ethernet_encapsulation is
  port (
    m_tvalid : out STD_LOGIC;
    m_tdata : out STD_LOGIC_VECTOR ( 63 downto 0 );
    m_tlast : out STD_LOGIC;
    m_tkeep : out STD_LOGIC_VECTOR ( 0 to 0 );
    s_tready : out STD_LOGIC;
    s_tvalid : in STD_LOGIC;
    clk : in STD_LOGIC;
    s_tdata : in STD_LOGIC_VECTOR ( 63 downto 0 );
    m_tready : in STD_LOGIC;
    s_tlast : in STD_LOGIC;
    rst_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_ecpri_ethernet_encapsulati_0_0_ethernet_encapsulation : entity is "ethernet_encapsulation";
end full_ecpri_ethernet_encapsulati_0_0_ethernet_encapsulation;

architecture STRUCTURE of full_ecpri_ethernet_encapsulati_0_0_ethernet_encapsulation is
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state_reg_n_0_[0]\ : STD_LOGIC;
  signal \FSM_sequential_state_reg_n_0_[1]\ : STD_LOGIC;
  signal next_state : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \next_state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \next_state_inferred__0/i__n_0\ : STD_LOGIC;
  signal prev_data : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \prev_data0__0\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \FSM_sequential_next_state_reg[0]\ : label is "LD";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \FSM_sequential_next_state_reg[0]\ : label is "VCC:GE GND:CLR";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_next_state_reg[0]_i_1\ : label is "soft_lutpair0";
  attribute XILINX_LEGACY_PRIM of \FSM_sequential_next_state_reg[1]\ : label is "LD";
  attribute XILINX_TRANSFORM_PINMAP of \FSM_sequential_next_state_reg[1]\ : label is "VCC:GE GND:CLR";
  attribute SOFT_HLUTNM of \FSM_sequential_next_state_reg[1]_i_1\ : label is "soft_lutpair1";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "HEADER_1:01,PAYLOAD:10,TAIL:11,HEADER_0:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "HEADER_1:01,PAYLOAD:10,TAIL:11,HEADER_0:00";
  attribute SOFT_HLUTNM of \m_tdata[0]_INST_0\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \m_tdata[10]_INST_0\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \m_tdata[11]_INST_0\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \m_tdata[12]_INST_0\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \m_tdata[13]_INST_0\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \m_tdata[14]_INST_0\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \m_tdata[15]_INST_0\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \m_tdata[16]_INST_0\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \m_tdata[17]_INST_0\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \m_tdata[18]_INST_0\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \m_tdata[19]_INST_0\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \m_tdata[1]_INST_0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \m_tdata[20]_INST_0\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \m_tdata[21]_INST_0\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \m_tdata[22]_INST_0\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \m_tdata[23]_INST_0\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \m_tdata[24]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \m_tdata[25]_INST_0\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \m_tdata[26]_INST_0\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \m_tdata[27]_INST_0\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \m_tdata[28]_INST_0\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \m_tdata[29]_INST_0\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \m_tdata[2]_INST_0\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \m_tdata[30]_INST_0\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \m_tdata[31]_INST_0\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \m_tdata[32]_INST_0\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \m_tdata[33]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \m_tdata[34]_INST_0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \m_tdata[35]_INST_0\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \m_tdata[36]_INST_0\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \m_tdata[37]_INST_0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \m_tdata[38]_INST_0\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \m_tdata[39]_INST_0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \m_tdata[3]_INST_0\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \m_tdata[40]_INST_0\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \m_tdata[42]_INST_0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \m_tdata[43]_INST_0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \m_tdata[44]_INST_0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \m_tdata[45]_INST_0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \m_tdata[46]_INST_0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \m_tdata[47]_INST_0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \m_tdata[48]_INST_0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \m_tdata[49]_INST_0\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \m_tdata[4]_INST_0\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \m_tdata[50]_INST_0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \m_tdata[51]_INST_0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \m_tdata[52]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \m_tdata[53]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \m_tdata[54]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \m_tdata[55]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \m_tdata[56]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \m_tdata[57]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \m_tdata[58]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \m_tdata[59]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \m_tdata[5]_INST_0\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \m_tdata[60]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \m_tdata[61]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \m_tdata[62]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \m_tdata[63]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \m_tdata[6]_INST_0\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \m_tdata[7]_INST_0\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \m_tdata[8]_INST_0\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \m_tdata[9]_INST_0\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \m_tkeep[6]_INST_0\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of m_tlast_INST_0 : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of m_tvalid_INST_0 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \next_state_inferred__0/i_\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of s_tready_INST_0 : label is "soft_lutpair17";
begin
\FSM_sequential_next_state_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \next_state__0\(0),
      G => \next_state_inferred__0/i__n_0\,
      GE => '1',
      Q => next_state(0)
    );
\FSM_sequential_next_state_reg[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"4D08A8A8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => s_tlast,
      I2 => \FSM_sequential_state_reg_n_0_[1]\,
      I3 => s_tvalid,
      I4 => m_tready,
      O => \next_state__0\(0)
    );
\FSM_sequential_next_state_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => '0',
      D => \next_state__0\(1),
      G => \next_state_inferred__0/i__n_0\,
      GE => '1',
      Q => next_state(1)
    );
\FSM_sequential_next_state_reg[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7C"
    )
        port map (
      I0 => m_tready,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => \next_state__0\(1)
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => next_state(0),
      Q => \FSM_sequential_state_reg_n_0_[0]\
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => next_state(1),
      Q => \FSM_sequential_state_reg_n_0_[1]\
    );
\m_tdata[0]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(0),
      O => m_tdata(0)
    );
\m_tdata[10]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(10),
      O => m_tdata(10)
    );
\m_tdata[11]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(11),
      O => m_tdata(11)
    );
\m_tdata[12]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(12),
      O => m_tdata(12)
    );
\m_tdata[13]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(13),
      O => m_tdata(13)
    );
\m_tdata[14]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(14),
      O => m_tdata(14)
    );
\m_tdata[15]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(15),
      O => m_tdata(15)
    );
\m_tdata[16]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(16),
      O => m_tdata(16)
    );
\m_tdata[17]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(17),
      O => m_tdata(17)
    );
\m_tdata[18]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(18),
      O => m_tdata(18)
    );
\m_tdata[19]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(19),
      O => m_tdata(19)
    );
\m_tdata[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => prev_data(1),
      I2 => \FSM_sequential_state_reg_n_0_[1]\,
      O => m_tdata(1)
    );
\m_tdata[20]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(20),
      O => m_tdata(20)
    );
\m_tdata[21]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(21),
      O => m_tdata(21)
    );
\m_tdata[22]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(22),
      O => m_tdata(22)
    );
\m_tdata[23]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(23),
      O => m_tdata(23)
    );
\m_tdata[24]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => prev_data(24),
      O => m_tdata(24)
    );
\m_tdata[25]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(25),
      O => m_tdata(25)
    );
\m_tdata[26]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(26),
      O => m_tdata(26)
    );
\m_tdata[27]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(27),
      O => m_tdata(27)
    );
\m_tdata[28]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(28),
      O => m_tdata(28)
    );
\m_tdata[29]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(29),
      O => m_tdata(29)
    );
\m_tdata[2]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(2),
      O => m_tdata(2)
    );
\m_tdata[30]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(30),
      O => m_tdata(30)
    );
\m_tdata[31]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(31),
      O => m_tdata(31)
    );
\m_tdata[32]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(32),
      O => m_tdata(32)
    );
\m_tdata[33]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => prev_data(33),
      O => m_tdata(33)
    );
\m_tdata[34]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => prev_data(34),
      O => m_tdata(34)
    );
\m_tdata[35]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => prev_data(35),
      O => m_tdata(35)
    );
\m_tdata[36]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(36),
      O => m_tdata(36)
    );
\m_tdata[37]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => prev_data(37),
      O => m_tdata(37)
    );
\m_tdata[38]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(38),
      O => m_tdata(38)
    );
\m_tdata[39]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => prev_data(39),
      O => m_tdata(39)
    );
\m_tdata[3]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(3),
      O => m_tdata(3)
    );
\m_tdata[40]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(40),
      O => m_tdata(40)
    );
\m_tdata[41]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => prev_data(41),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      O => m_tdata(41)
    );
\m_tdata[42]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => prev_data(42),
      O => m_tdata(42)
    );
\m_tdata[43]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => prev_data(43),
      O => m_tdata(43)
    );
\m_tdata[44]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => prev_data(44),
      O => m_tdata(44)
    );
\m_tdata[45]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => prev_data(45),
      O => m_tdata(45)
    );
\m_tdata[46]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => prev_data(46),
      O => m_tdata(46)
    );
\m_tdata[47]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => prev_data(47),
      O => m_tdata(47)
    );
\m_tdata[48]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(0),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(48)
    );
\m_tdata[49]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"4D"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => s_tdata(1),
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(49)
    );
\m_tdata[4]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(4),
      O => m_tdata(4)
    );
\m_tdata[50]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(2),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(50)
    );
\m_tdata[51]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(3),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(51)
    );
\m_tdata[52]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(4),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(52)
    );
\m_tdata[53]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(5),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(53)
    );
\m_tdata[54]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(6),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(54)
    );
\m_tdata[55]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(7),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(55)
    );
\m_tdata[56]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(8),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(56)
    );
\m_tdata[57]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(9),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(57)
    );
\m_tdata[58]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(10),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(58)
    );
\m_tdata[59]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(11),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(59)
    );
\m_tdata[5]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(5),
      O => m_tdata(5)
    );
\m_tdata[60]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(12),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(60)
    );
\m_tdata[61]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(13),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(61)
    );
\m_tdata[62]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(14),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(62)
    );
\m_tdata[63]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => s_tdata(15),
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tdata(63)
    );
\m_tdata[6]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(6),
      O => m_tdata(6)
    );
\m_tdata[7]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(7),
      O => m_tdata(7)
    );
\m_tdata[8]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(8),
      O => m_tdata(8)
    );
\m_tdata[9]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => prev_data(9),
      O => m_tdata(9)
    );
\m_tkeep[6]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[1]\,
      I1 => \FSM_sequential_state_reg_n_0_[0]\,
      O => m_tkeep(0)
    );
m_tlast_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state_reg_n_0_[0]\,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      O => m_tlast
    );
m_tvalid_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EA"
    )
        port map (
      I0 => s_tvalid,
      I1 => \FSM_sequential_state_reg_n_0_[0]\,
      I2 => \FSM_sequential_state_reg_n_0_[1]\,
      O => m_tvalid
    );
\next_state_inferred__0/i_\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FBF3"
    )
        port map (
      I0 => s_tvalid,
      I1 => \FSM_sequential_state_reg_n_0_[0]\,
      I2 => \FSM_sequential_state_reg_n_0_[1]\,
      I3 => m_tready,
      O => \next_state_inferred__0/i__n_0\
    );
prev_data0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2800"
    )
        port map (
      I0 => m_tready,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      I3 => s_tvalid,
      O => \prev_data0__0\
    );
\prev_data_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(16),
      Q => prev_data(0)
    );
\prev_data_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(26),
      Q => prev_data(10)
    );
\prev_data_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(27),
      Q => prev_data(11)
    );
\prev_data_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(28),
      Q => prev_data(12)
    );
\prev_data_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(29),
      Q => prev_data(13)
    );
\prev_data_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(30),
      Q => prev_data(14)
    );
\prev_data_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(31),
      Q => prev_data(15)
    );
\prev_data_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(32),
      Q => prev_data(16)
    );
\prev_data_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(33),
      Q => prev_data(17)
    );
\prev_data_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(34),
      Q => prev_data(18)
    );
\prev_data_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(35),
      Q => prev_data(19)
    );
\prev_data_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(17),
      Q => prev_data(1)
    );
\prev_data_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(36),
      Q => prev_data(20)
    );
\prev_data_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(37),
      Q => prev_data(21)
    );
\prev_data_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(38),
      Q => prev_data(22)
    );
\prev_data_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(39),
      Q => prev_data(23)
    );
\prev_data_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(40),
      Q => prev_data(24)
    );
\prev_data_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(41),
      Q => prev_data(25)
    );
\prev_data_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(42),
      Q => prev_data(26)
    );
\prev_data_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(43),
      Q => prev_data(27)
    );
\prev_data_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(44),
      Q => prev_data(28)
    );
\prev_data_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(45),
      Q => prev_data(29)
    );
\prev_data_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(18),
      Q => prev_data(2)
    );
\prev_data_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(46),
      Q => prev_data(30)
    );
\prev_data_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(47),
      Q => prev_data(31)
    );
\prev_data_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(48),
      Q => prev_data(32)
    );
\prev_data_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(49),
      Q => prev_data(33)
    );
\prev_data_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(50),
      Q => prev_data(34)
    );
\prev_data_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(51),
      Q => prev_data(35)
    );
\prev_data_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(52),
      Q => prev_data(36)
    );
\prev_data_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(53),
      Q => prev_data(37)
    );
\prev_data_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(54),
      Q => prev_data(38)
    );
\prev_data_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(55),
      Q => prev_data(39)
    );
\prev_data_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(19),
      Q => prev_data(3)
    );
\prev_data_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(56),
      Q => prev_data(40)
    );
\prev_data_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(57),
      Q => prev_data(41)
    );
\prev_data_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(58),
      Q => prev_data(42)
    );
\prev_data_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(59),
      Q => prev_data(43)
    );
\prev_data_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(60),
      Q => prev_data(44)
    );
\prev_data_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(61),
      Q => prev_data(45)
    );
\prev_data_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(62),
      Q => prev_data(46)
    );
\prev_data_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(63),
      Q => prev_data(47)
    );
\prev_data_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(20),
      Q => prev_data(4)
    );
\prev_data_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(21),
      Q => prev_data(5)
    );
\prev_data_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(22),
      Q => prev_data(6)
    );
\prev_data_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(23),
      Q => prev_data(7)
    );
\prev_data_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(24),
      Q => prev_data(8)
    );
\prev_data_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \prev_data0__0\,
      CLR => \FSM_sequential_state[1]_i_1_n_0\,
      D => s_tdata(25),
      Q => prev_data(9)
    );
s_tready_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => m_tready,
      I1 => \FSM_sequential_state_reg_n_0_[1]\,
      I2 => \FSM_sequential_state_reg_n_0_[0]\,
      O => s_tready
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_ecpri_ethernet_encapsulati_0_0 is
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
    m_tready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of full_ecpri_ethernet_encapsulati_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of full_ecpri_ethernet_encapsulati_0_0 : entity is "full_ecpri_ethernet_encapsulati_0_0,ethernet_encapsulation,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of full_ecpri_ethernet_encapsulati_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of full_ecpri_ethernet_encapsulati_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of full_ecpri_ethernet_encapsulati_0_0 : entity is "ethernet_encapsulation,Vivado 2022.2";
end full_ecpri_ethernet_encapsulati_0_0;

architecture STRUCTURE of full_ecpri_ethernet_encapsulati_0_0 is
  signal \<const1>\ : STD_LOGIC;
  signal \^m_tkeep\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m:s, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_ecpri_clk, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_tlast : signal is "xilinx.com:interface:axis:1.0 m TLAST";
  attribute X_INTERFACE_INFO of m_tready : signal is "xilinx.com:interface:axis:1.0 m TREADY";
  attribute X_INTERFACE_PARAMETER of m_tready : signal is "XIL_INTERFACENAME m, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 156250000, PHASE 0.0, CLK_DOMAIN full_ecpri_clk, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_tvalid : signal is "xilinx.com:interface:axis:1.0 m TVALID";
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_tlast : signal is "xilinx.com:interface:axis:1.0 s TLAST";
  attribute X_INTERFACE_INFO of s_tready : signal is "xilinx.com:interface:axis:1.0 s TREADY";
  attribute X_INTERFACE_PARAMETER of s_tready : signal is "XIL_INTERFACENAME s, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 156250000, PHASE 0.0, CLK_DOMAIN full_ecpri_clk, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_tvalid : signal is "xilinx.com:interface:axis:1.0 s TVALID";
  attribute X_INTERFACE_INFO of m_tdata : signal is "xilinx.com:interface:axis:1.0 m TDATA";
  attribute X_INTERFACE_INFO of m_tkeep : signal is "xilinx.com:interface:axis:1.0 m TKEEP";
  attribute X_INTERFACE_INFO of s_tdata : signal is "xilinx.com:interface:axis:1.0 s TDATA";
  attribute X_INTERFACE_INFO of s_tkeep : signal is "xilinx.com:interface:axis:1.0 s TKEEP";
begin
  m_tkeep(7) <= \^m_tkeep\(7);
  m_tkeep(6) <= \^m_tkeep\(7);
  m_tkeep(5) <= \<const1>\;
  m_tkeep(4) <= \<const1>\;
  m_tkeep(3) <= \<const1>\;
  m_tkeep(2) <= \<const1>\;
  m_tkeep(1) <= \<const1>\;
  m_tkeep(0) <= \<const1>\;
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
inst: entity work.full_ecpri_ethernet_encapsulati_0_0_ethernet_encapsulation
     port map (
      clk => clk,
      m_tdata(63 downto 0) => m_tdata(63 downto 0),
      m_tkeep(0) => \^m_tkeep\(7),
      m_tlast => m_tlast,
      m_tready => m_tready,
      m_tvalid => m_tvalid,
      rst_n => rst_n,
      s_tdata(63 downto 0) => s_tdata(63 downto 0),
      s_tlast => s_tlast,
      s_tready => s_tready,
      s_tvalid => s_tvalid
    );
end STRUCTURE;
