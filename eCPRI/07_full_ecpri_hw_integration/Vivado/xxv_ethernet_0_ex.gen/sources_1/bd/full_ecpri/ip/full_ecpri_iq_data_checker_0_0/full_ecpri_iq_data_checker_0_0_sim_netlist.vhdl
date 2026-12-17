-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Thu Dec 17 09:33:32 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {d:/FPGA/Vivaldo
--               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_iq_data_checker_0_0/full_ecpri_iq_data_checker_0_0_sim_netlist.vhdl}
-- Design      : full_ecpri_iq_data_checker_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_ecpri_iq_data_checker_0_0_iq_data_checker is
  port (
    sample_count : out STD_LOGIC_VECTOR ( 30 downto 0 );
    error_count : out STD_LOGIC_VECTOR ( 31 downto 0 );
    q0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    i1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    q1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    clk : in STD_LOGIC;
    iq_valid : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    i0 : in STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_ecpri_iq_data_checker_0_0_iq_data_checker : entity is "iq_data_checker";
end full_ecpri_iq_data_checker_0_0_iq_data_checker;

architecture STRUCTURE of full_ecpri_iq_data_checker_0_0_iq_data_checker is
  signal \^error_count\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \error_count1__29\ : STD_LOGIC;
  signal error_count20_out : STD_LOGIC;
  signal \error_count3__60\ : STD_LOGIC;
  signal \error_count[31]_i_10_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_11_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_12_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_13_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_14_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_15_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_16_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_17_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_18_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_19_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_1_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_20_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_21_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_22_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_23_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_24_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_25_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_26_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_27_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_28_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_29_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_5_n_0\ : STD_LOGIC;
  signal \error_count[31]_i_6_n_0\ : STD_LOGIC;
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
  signal \^sample_count\ : STD_LOGIC_VECTOR ( 30 downto 0 );
  signal \sample_count[31]_i_1_n_0\ : STD_LOGIC;
  signal \sample_count[31]_i_3_n_0\ : STD_LOGIC;
  signal \sample_count[8]_i_2_n_0\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_10\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_11\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_12\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_13\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_14\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_15\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_8\ : STD_LOGIC;
  signal \sample_count_reg[16]_i_1_n_9\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_10\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_11\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_12\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_13\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_14\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_15\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_8\ : STD_LOGIC;
  signal \sample_count_reg[24]_i_1_n_9\ : STD_LOGIC;
  signal \sample_count_reg[31]_i_2_n_10\ : STD_LOGIC;
  signal \sample_count_reg[31]_i_2_n_11\ : STD_LOGIC;
  signal \sample_count_reg[31]_i_2_n_12\ : STD_LOGIC;
  signal \sample_count_reg[31]_i_2_n_13\ : STD_LOGIC;
  signal \sample_count_reg[31]_i_2_n_14\ : STD_LOGIC;
  signal \sample_count_reg[31]_i_2_n_15\ : STD_LOGIC;
  signal \sample_count_reg[31]_i_2_n_2\ : STD_LOGIC;
  signal \sample_count_reg[31]_i_2_n_3\ : STD_LOGIC;
  signal \sample_count_reg[31]_i_2_n_4\ : STD_LOGIC;
  signal \sample_count_reg[31]_i_2_n_5\ : STD_LOGIC;
  signal \sample_count_reg[31]_i_2_n_6\ : STD_LOGIC;
  signal \sample_count_reg[31]_i_2_n_7\ : STD_LOGIC;
  signal \sample_count_reg[31]_i_2_n_9\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_10\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_11\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_12\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_13\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_14\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_15\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_8\ : STD_LOGIC;
  signal \sample_count_reg[8]_i_1_n_9\ : STD_LOGIC;
  signal \NLW_error_count_reg[31]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \NLW_sample_count_reg[31]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal \NLW_sample_count_reg[31]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \error_count[31]_i_19\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \error_count[31]_i_29\ : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \error_count_reg[15]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \error_count_reg[23]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \error_count_reg[31]_i_2\ : label is 16;
  attribute ADDER_THRESHOLD of \error_count_reg[7]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \sample_count_reg[16]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \sample_count_reg[24]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \sample_count_reg[31]_i_2\ : label is 16;
  attribute ADDER_THRESHOLD of \sample_count_reg[8]_i_1\ : label is 16;
begin
  error_count(31 downto 0) <= \^error_count\(31 downto 0);
  sample_count(30 downto 0) <= \^sample_count\(30 downto 0);
\error_count[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAAAA8"
    )
        port map (
      I0 => \sample_count[31]_i_1_n_0\,
      I1 => error_count20_out,
      I2 => \error_count3__60\,
      I3 => \error_count[31]_i_5_n_0\,
      I4 => \error_count[31]_i_6_n_0\,
      I5 => \error_count1__29\,
      O => \error_count[31]_i_1_n_0\
    );
\error_count[31]_i_10\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6FF6FFFF"
    )
        port map (
      I0 => \^sample_count\(1),
      I1 => i1(2),
      I2 => \^sample_count\(0),
      I3 => i1(1),
      I4 => i1(0),
      O => \error_count[31]_i_10_n_0\
    );
\error_count[31]_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6FF6FFFFFFFF6FF6"
    )
        port map (
      I0 => i1(9),
      I1 => \^sample_count\(8),
      I2 => \^sample_count\(10),
      I3 => i1(11),
      I4 => \^sample_count\(9),
      I5 => i1(10),
      O => \error_count[31]_i_11_n_0\
    );
\error_count[31]_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6FF6FFFFFFFF6FF6"
    )
        port map (
      I0 => i1(6),
      I1 => \^sample_count\(5),
      I2 => \^sample_count\(7),
      I3 => i1(8),
      I4 => \^sample_count\(6),
      I5 => i1(7),
      O => \error_count[31]_i_12_n_0\
    );
\error_count[31]_i_13\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^sample_count\(14),
      I1 => i1(15),
      O => \error_count[31]_i_13_n_0\
    );
\error_count[31]_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF99FF99FFFFF"
    )
        port map (
      I0 => q0(12),
      I1 => \^sample_count\(11),
      I2 => \^sample_count\(13),
      I3 => q0(14),
      I4 => \^sample_count\(12),
      I5 => q0(13),
      O => \error_count[31]_i_14_n_0\
    );
\error_count[31]_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF99FF99FFFFF"
    )
        port map (
      I0 => q0(3),
      I1 => \^sample_count\(2),
      I2 => \^sample_count\(4),
      I3 => q0(5),
      I4 => \^sample_count\(3),
      I5 => q0(4),
      O => \error_count[31]_i_15_n_0\
    );
\error_count[31]_i_16\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F99FFFFF"
    )
        port map (
      I0 => \^sample_count\(1),
      I1 => q0(2),
      I2 => \^sample_count\(0),
      I3 => q0(1),
      I4 => q0(0),
      O => \error_count[31]_i_16_n_0\
    );
\error_count[31]_i_17\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF99FF99FFFFF"
    )
        port map (
      I0 => q0(9),
      I1 => \^sample_count\(8),
      I2 => \^sample_count\(10),
      I3 => q0(11),
      I4 => \^sample_count\(9),
      I5 => q0(10),
      O => \error_count[31]_i_17_n_0\
    );
\error_count[31]_i_18\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF99FF99FFFFF"
    )
        port map (
      I0 => q0(6),
      I1 => \^sample_count\(5),
      I2 => \^sample_count\(7),
      I3 => q0(8),
      I4 => \^sample_count\(6),
      I5 => q0(7),
      O => \error_count[31]_i_18_n_0\
    );
\error_count[31]_i_19\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^sample_count\(14),
      I1 => q0(15),
      O => \error_count[31]_i_19_n_0\
    );
\error_count[31]_i_20\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6FF6FFFFFFFF6FF6"
    )
        port map (
      I0 => i0(6),
      I1 => \^sample_count\(5),
      I2 => \^sample_count\(7),
      I3 => i0(8),
      I4 => \^sample_count\(6),
      I5 => i0(7),
      O => \error_count[31]_i_20_n_0\
    );
\error_count[31]_i_21\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6FF6FFFFFFFF6FF6"
    )
        port map (
      I0 => i0(9),
      I1 => \^sample_count\(8),
      I2 => \^sample_count\(10),
      I3 => i0(11),
      I4 => \^sample_count\(9),
      I5 => i0(10),
      O => \error_count[31]_i_21_n_0\
    );
\error_count[31]_i_22\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BEFFFFBE"
    )
        port map (
      I0 => i0(0),
      I1 => \^sample_count\(1),
      I2 => i0(2),
      I3 => \^sample_count\(0),
      I4 => i0(1),
      O => \error_count[31]_i_22_n_0\
    );
\error_count[31]_i_23\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6FF6FFFFFFFF6FF6"
    )
        port map (
      I0 => i0(3),
      I1 => \^sample_count\(2),
      I2 => \^sample_count\(4),
      I3 => i0(5),
      I4 => \^sample_count\(3),
      I5 => i0(4),
      O => \error_count[31]_i_23_n_0\
    );
\error_count[31]_i_24\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF99FF99FFFFF"
    )
        port map (
      I0 => q1(12),
      I1 => \^sample_count\(11),
      I2 => \^sample_count\(13),
      I3 => q1(14),
      I4 => \^sample_count\(12),
      I5 => q1(13),
      O => \error_count[31]_i_24_n_0\
    );
\error_count[31]_i_25\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF99FF99FFFFF"
    )
        port map (
      I0 => q1(3),
      I1 => \^sample_count\(2),
      I2 => \^sample_count\(4),
      I3 => q1(5),
      I4 => \^sample_count\(3),
      I5 => q1(4),
      O => \error_count[31]_i_25_n_0\
    );
\error_count[31]_i_26\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEBEBFF"
    )
        port map (
      I0 => q1(0),
      I1 => \^sample_count\(1),
      I2 => q1(2),
      I3 => \^sample_count\(0),
      I4 => q1(1),
      O => \error_count[31]_i_26_n_0\
    );
\error_count[31]_i_27\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF99FF99FFFFF"
    )
        port map (
      I0 => q1(9),
      I1 => \^sample_count\(8),
      I2 => \^sample_count\(10),
      I3 => q1(11),
      I4 => \^sample_count\(9),
      I5 => q1(10),
      O => \error_count[31]_i_27_n_0\
    );
\error_count[31]_i_28\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF99FF99FFFFF"
    )
        port map (
      I0 => q1(6),
      I1 => \^sample_count\(5),
      I2 => \^sample_count\(7),
      I3 => q1(8),
      I4 => \^sample_count\(6),
      I5 => q1(7),
      O => \error_count[31]_i_28_n_0\
    );
\error_count[31]_i_29\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^sample_count\(14),
      I1 => q1(15),
      O => \error_count[31]_i_29_n_0\
    );
\error_count[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \error_count[31]_i_8_n_0\,
      I1 => \error_count[31]_i_9_n_0\,
      I2 => \error_count[31]_i_10_n_0\,
      I3 => \error_count[31]_i_11_n_0\,
      I4 => \error_count[31]_i_12_n_0\,
      I5 => \error_count[31]_i_13_n_0\,
      O => error_count20_out
    );
\error_count[31]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \error_count[31]_i_14_n_0\,
      I1 => \error_count[31]_i_15_n_0\,
      I2 => \error_count[31]_i_16_n_0\,
      I3 => \error_count[31]_i_17_n_0\,
      I4 => \error_count[31]_i_18_n_0\,
      I5 => \error_count[31]_i_19_n_0\,
      O => \error_count3__60\
    );
\error_count[31]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFF6"
    )
        port map (
      I0 => i0(15),
      I1 => \^sample_count\(14),
      I2 => \error_count[31]_i_20_n_0\,
      I3 => \error_count[31]_i_21_n_0\,
      I4 => \error_count[31]_i_22_n_0\,
      I5 => \error_count[31]_i_23_n_0\,
      O => \error_count[31]_i_5_n_0\
    );
\error_count[31]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6FF6FFFFFFFF6FF6"
    )
        port map (
      I0 => i0(12),
      I1 => \^sample_count\(11),
      I2 => \^sample_count\(13),
      I3 => i0(14),
      I4 => \^sample_count\(12),
      I5 => i0(13),
      O => \error_count[31]_i_6_n_0\
    );
\error_count[31]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \error_count[31]_i_24_n_0\,
      I1 => \error_count[31]_i_25_n_0\,
      I2 => \error_count[31]_i_26_n_0\,
      I3 => \error_count[31]_i_27_n_0\,
      I4 => \error_count[31]_i_28_n_0\,
      I5 => \error_count[31]_i_29_n_0\,
      O => \error_count1__29\
    );
\error_count[31]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6FF6FFFFFFFF6FF6"
    )
        port map (
      I0 => i1(12),
      I1 => \^sample_count\(11),
      I2 => \^sample_count\(13),
      I3 => i1(14),
      I4 => \^sample_count\(12),
      I5 => i1(13),
      O => \error_count[31]_i_8_n_0\
    );
\error_count[31]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6FF6FFFFFFFF6FF6"
    )
        port map (
      I0 => i1(3),
      I1 => \^sample_count\(2),
      I2 => \^sample_count\(4),
      I3 => i1(5),
      I4 => \^sample_count\(3),
      I5 => i1(4),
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
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[7]_i_1_n_15\,
      Q => \^error_count\(0)
    );
\error_count_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[15]_i_1_n_13\,
      Q => \^error_count\(10)
    );
\error_count_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[15]_i_1_n_12\,
      Q => \^error_count\(11)
    );
\error_count_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[15]_i_1_n_11\,
      Q => \^error_count\(12)
    );
\error_count_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[15]_i_1_n_10\,
      Q => \^error_count\(13)
    );
\error_count_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[15]_i_1_n_9\,
      Q => \^error_count\(14)
    );
\error_count_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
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
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[23]_i_1_n_15\,
      Q => \^error_count\(16)
    );
\error_count_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[23]_i_1_n_14\,
      Q => \^error_count\(17)
    );
\error_count_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[23]_i_1_n_13\,
      Q => \^error_count\(18)
    );
\error_count_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[23]_i_1_n_12\,
      Q => \^error_count\(19)
    );
\error_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[7]_i_1_n_14\,
      Q => \^error_count\(1)
    );
\error_count_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[23]_i_1_n_11\,
      Q => \^error_count\(20)
    );
\error_count_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[23]_i_1_n_10\,
      Q => \^error_count\(21)
    );
\error_count_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[23]_i_1_n_9\,
      Q => \^error_count\(22)
    );
\error_count_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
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
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[31]_i_2_n_15\,
      Q => \^error_count\(24)
    );
\error_count_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[31]_i_2_n_14\,
      Q => \^error_count\(25)
    );
\error_count_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[31]_i_2_n_13\,
      Q => \^error_count\(26)
    );
\error_count_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[31]_i_2_n_12\,
      Q => \^error_count\(27)
    );
\error_count_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[31]_i_2_n_11\,
      Q => \^error_count\(28)
    );
\error_count_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[31]_i_2_n_10\,
      Q => \^error_count\(29)
    );
\error_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[7]_i_1_n_13\,
      Q => \^error_count\(2)
    );
\error_count_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[31]_i_2_n_9\,
      Q => \^error_count\(30)
    );
\error_count_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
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
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[7]_i_1_n_12\,
      Q => \^error_count\(3)
    );
\error_count_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[7]_i_1_n_11\,
      Q => \^error_count\(4)
    );
\error_count_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[7]_i_1_n_10\,
      Q => \^error_count\(5)
    );
\error_count_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[7]_i_1_n_9\,
      Q => \^error_count\(6)
    );
\error_count_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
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
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[15]_i_1_n_15\,
      Q => \^error_count\(8)
    );
\error_count_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \error_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \error_count_reg[15]_i_1_n_14\,
      Q => \^error_count\(9)
    );
\sample_count[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => iq_valid,
      I1 => rst_n,
      O => \sample_count[31]_i_1_n_0\
    );
\sample_count[31]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => \sample_count[31]_i_3_n_0\
    );
\sample_count[8]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^sample_count\(0),
      O => \sample_count[8]_i_2_n_0\
    );
\sample_count_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[16]_i_1_n_14\,
      Q => \^sample_count\(9)
    );
\sample_count_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[16]_i_1_n_13\,
      Q => \^sample_count\(10)
    );
\sample_count_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[16]_i_1_n_12\,
      Q => \^sample_count\(11)
    );
\sample_count_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[16]_i_1_n_11\,
      Q => \^sample_count\(12)
    );
\sample_count_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[16]_i_1_n_10\,
      Q => \^sample_count\(13)
    );
\sample_count_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[16]_i_1_n_9\,
      Q => \^sample_count\(14)
    );
\sample_count_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[16]_i_1_n_8\,
      Q => \^sample_count\(15)
    );
\sample_count_reg[16]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \sample_count_reg[8]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \sample_count_reg[16]_i_1_n_0\,
      CO(6) => \sample_count_reg[16]_i_1_n_1\,
      CO(5) => \sample_count_reg[16]_i_1_n_2\,
      CO(4) => \sample_count_reg[16]_i_1_n_3\,
      CO(3) => \sample_count_reg[16]_i_1_n_4\,
      CO(2) => \sample_count_reg[16]_i_1_n_5\,
      CO(1) => \sample_count_reg[16]_i_1_n_6\,
      CO(0) => \sample_count_reg[16]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \sample_count_reg[16]_i_1_n_8\,
      O(6) => \sample_count_reg[16]_i_1_n_9\,
      O(5) => \sample_count_reg[16]_i_1_n_10\,
      O(4) => \sample_count_reg[16]_i_1_n_11\,
      O(3) => \sample_count_reg[16]_i_1_n_12\,
      O(2) => \sample_count_reg[16]_i_1_n_13\,
      O(1) => \sample_count_reg[16]_i_1_n_14\,
      O(0) => \sample_count_reg[16]_i_1_n_15\,
      S(7 downto 0) => \^sample_count\(15 downto 8)
    );
\sample_count_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[24]_i_1_n_15\,
      Q => \^sample_count\(16)
    );
\sample_count_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[24]_i_1_n_14\,
      Q => \^sample_count\(17)
    );
\sample_count_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[24]_i_1_n_13\,
      Q => \^sample_count\(18)
    );
\sample_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[8]_i_1_n_15\,
      Q => \^sample_count\(0)
    );
\sample_count_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[24]_i_1_n_12\,
      Q => \^sample_count\(19)
    );
\sample_count_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[24]_i_1_n_11\,
      Q => \^sample_count\(20)
    );
\sample_count_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[24]_i_1_n_10\,
      Q => \^sample_count\(21)
    );
\sample_count_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[24]_i_1_n_9\,
      Q => \^sample_count\(22)
    );
\sample_count_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[24]_i_1_n_8\,
      Q => \^sample_count\(23)
    );
\sample_count_reg[24]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \sample_count_reg[16]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \sample_count_reg[24]_i_1_n_0\,
      CO(6) => \sample_count_reg[24]_i_1_n_1\,
      CO(5) => \sample_count_reg[24]_i_1_n_2\,
      CO(4) => \sample_count_reg[24]_i_1_n_3\,
      CO(3) => \sample_count_reg[24]_i_1_n_4\,
      CO(2) => \sample_count_reg[24]_i_1_n_5\,
      CO(1) => \sample_count_reg[24]_i_1_n_6\,
      CO(0) => \sample_count_reg[24]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \sample_count_reg[24]_i_1_n_8\,
      O(6) => \sample_count_reg[24]_i_1_n_9\,
      O(5) => \sample_count_reg[24]_i_1_n_10\,
      O(4) => \sample_count_reg[24]_i_1_n_11\,
      O(3) => \sample_count_reg[24]_i_1_n_12\,
      O(2) => \sample_count_reg[24]_i_1_n_13\,
      O(1) => \sample_count_reg[24]_i_1_n_14\,
      O(0) => \sample_count_reg[24]_i_1_n_15\,
      S(7 downto 0) => \^sample_count\(23 downto 16)
    );
\sample_count_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[31]_i_2_n_15\,
      Q => \^sample_count\(24)
    );
\sample_count_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[31]_i_2_n_14\,
      Q => \^sample_count\(25)
    );
\sample_count_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[31]_i_2_n_13\,
      Q => \^sample_count\(26)
    );
\sample_count_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[31]_i_2_n_12\,
      Q => \^sample_count\(27)
    );
\sample_count_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[31]_i_2_n_11\,
      Q => \^sample_count\(28)
    );
\sample_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[8]_i_1_n_14\,
      Q => \^sample_count\(1)
    );
\sample_count_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[31]_i_2_n_10\,
      Q => \^sample_count\(29)
    );
\sample_count_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[31]_i_2_n_9\,
      Q => \^sample_count\(30)
    );
\sample_count_reg[31]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => \sample_count_reg[24]_i_1_n_0\,
      CI_TOP => '0',
      CO(7 downto 6) => \NLW_sample_count_reg[31]_i_2_CO_UNCONNECTED\(7 downto 6),
      CO(5) => \sample_count_reg[31]_i_2_n_2\,
      CO(4) => \sample_count_reg[31]_i_2_n_3\,
      CO(3) => \sample_count_reg[31]_i_2_n_4\,
      CO(2) => \sample_count_reg[31]_i_2_n_5\,
      CO(1) => \sample_count_reg[31]_i_2_n_6\,
      CO(0) => \sample_count_reg[31]_i_2_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \NLW_sample_count_reg[31]_i_2_O_UNCONNECTED\(7),
      O(6) => \sample_count_reg[31]_i_2_n_9\,
      O(5) => \sample_count_reg[31]_i_2_n_10\,
      O(4) => \sample_count_reg[31]_i_2_n_11\,
      O(3) => \sample_count_reg[31]_i_2_n_12\,
      O(2) => \sample_count_reg[31]_i_2_n_13\,
      O(1) => \sample_count_reg[31]_i_2_n_14\,
      O(0) => \sample_count_reg[31]_i_2_n_15\,
      S(7) => '0',
      S(6 downto 0) => \^sample_count\(30 downto 24)
    );
\sample_count_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[8]_i_1_n_13\,
      Q => \^sample_count\(2)
    );
\sample_count_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[8]_i_1_n_12\,
      Q => \^sample_count\(3)
    );
\sample_count_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[8]_i_1_n_11\,
      Q => \^sample_count\(4)
    );
\sample_count_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[8]_i_1_n_10\,
      Q => \^sample_count\(5)
    );
\sample_count_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[8]_i_1_n_9\,
      Q => \^sample_count\(6)
    );
\sample_count_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[8]_i_1_n_8\,
      Q => \^sample_count\(7)
    );
\sample_count_reg[8]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \sample_count_reg[8]_i_1_n_0\,
      CO(6) => \sample_count_reg[8]_i_1_n_1\,
      CO(5) => \sample_count_reg[8]_i_1_n_2\,
      CO(4) => \sample_count_reg[8]_i_1_n_3\,
      CO(3) => \sample_count_reg[8]_i_1_n_4\,
      CO(2) => \sample_count_reg[8]_i_1_n_5\,
      CO(1) => \sample_count_reg[8]_i_1_n_6\,
      CO(0) => \sample_count_reg[8]_i_1_n_7\,
      DI(7 downto 0) => B"00000001",
      O(7) => \sample_count_reg[8]_i_1_n_8\,
      O(6) => \sample_count_reg[8]_i_1_n_9\,
      O(5) => \sample_count_reg[8]_i_1_n_10\,
      O(4) => \sample_count_reg[8]_i_1_n_11\,
      O(3) => \sample_count_reg[8]_i_1_n_12\,
      O(2) => \sample_count_reg[8]_i_1_n_13\,
      O(1) => \sample_count_reg[8]_i_1_n_14\,
      O(0) => \sample_count_reg[8]_i_1_n_15\,
      S(7 downto 1) => \^sample_count\(7 downto 1),
      S(0) => \sample_count[8]_i_2_n_0\
    );
\sample_count_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[31]_i_1_n_0\,
      CLR => \sample_count[31]_i_3_n_0\,
      D => \sample_count_reg[16]_i_1_n_15\,
      Q => \^sample_count\(8)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_ecpri_iq_data_checker_0_0 is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    i0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    q0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    i1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    q1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    iq_valid : in STD_LOGIC;
    iq_ready : out STD_LOGIC;
    sample_count : out STD_LOGIC_VECTOR ( 31 downto 0 );
    error_count : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of full_ecpri_iq_data_checker_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of full_ecpri_iq_data_checker_0_0 : entity is "full_ecpri_iq_data_checker_0_0,iq_data_checker,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of full_ecpri_iq_data_checker_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of full_ecpri_iq_data_checker_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of full_ecpri_iq_data_checker_0_0 : entity is "iq_data_checker,Vivado 2022.2";
end full_ecpri_iq_data_checker_0_0;

architecture STRUCTURE of full_ecpri_iq_data_checker_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^rst_n\ : STD_LOGIC;
  signal \^sample_count\ : STD_LOGIC_VECTOR ( 31 downto 1 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_ecpri_clk_rx, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  \^rst_n\ <= rst_n;
  iq_ready <= \^rst_n\;
  sample_count(31 downto 1) <= \^sample_count\(31 downto 1);
  sample_count(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.full_ecpri_iq_data_checker_0_0_iq_data_checker
     port map (
      clk => clk,
      error_count(31 downto 0) => error_count(31 downto 0),
      i0(15 downto 0) => i0(15 downto 0),
      i1(15 downto 0) => i1(15 downto 0),
      iq_valid => iq_valid,
      q0(15 downto 0) => q0(15 downto 0),
      q1(15 downto 0) => q1(15 downto 0),
      rst_n => \^rst_n\,
      sample_count(30 downto 0) => \^sample_count\(31 downto 1)
    );
end STRUCTURE;
