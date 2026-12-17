-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Thu Dec 17 09:33:32 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {d:/FPGA/Vivaldo
--               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_ecpri_packet_parser_0_0/full_ecpri_ecpri_packet_parser_0_0_sim_netlist.vhdl}
-- Design      : full_ecpri_ecpri_packet_parser_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_ecpri_ecpri_packet_parser_0_0_ecpri_packet_parser is
  port (
    pc_id : out STD_LOGIC_VECTOR ( 15 downto 0 );
    seq_id : out STD_LOGIC_VECTOR ( 15 downto 0 );
    packet_done : out STD_LOGIC;
    packet_count : out STD_LOGIC_VECTOR ( 31 downto 0 );
    packet_error_count : out STD_LOGIC_VECTOR ( 31 downto 0 );
    iq_valid : out STD_LOGIC;
    tready : out STD_LOGIC;
    iq_ready : in STD_LOGIC;
    tlast : in STD_LOGIC;
    tvalid : in STD_LOGIC;
    clk : in STD_LOGIC;
    tdata : in STD_LOGIC_VECTOR ( 63 downto 0 );
    tkeep : in STD_LOGIC_VECTOR ( 7 downto 0 );
    rst_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_ecpri_ecpri_packet_parser_0_0_ecpri_packet_parser : entity is "ecpri_packet_parser";
end full_ecpri_ecpri_packet_parser_0_0_ecpri_packet_parser;

architecture STRUCTURE of full_ecpri_ecpri_packet_parser_0_0_ecpri_packet_parser is
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_3_n_0\ : STD_LOGIC;
  signal beat_index : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \beat_index[3]_i_1_n_0\ : STD_LOGIC;
  signal \beat_index[3]_i_3_n_0\ : STD_LOGIC;
  signal beat_index_0 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal iq_valid_INST_0_i_1_n_0 : STD_LOGIC;
  signal \^packet_count\ : STD_LOGIC_VECTOR ( 31 downto 0 );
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
  signal \packet_count_reg[31]_i_1_n_1\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_10\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_11\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_12\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_13\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_14\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_15\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_2\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_3\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_4\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_5\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_6\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_7\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_8\ : STD_LOGIC;
  signal \packet_count_reg[31]_i_1_n_9\ : STD_LOGIC;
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
  signal packet_done1_out : STD_LOGIC;
  signal \^packet_error_count\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \packet_error_count[31]_i_1_n_0\ : STD_LOGIC;
  signal \packet_error_count[7]_i_2_n_0\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_10\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_11\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_12\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_13\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_14\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_15\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_8\ : STD_LOGIC;
  signal \packet_error_count_reg[15]_i_1_n_9\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_1\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_10\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_11\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_12\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_13\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_14\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_15\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_2\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_3\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_4\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_5\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_6\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_7\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_8\ : STD_LOGIC;
  signal \packet_error_count_reg[23]_i_1_n_9\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_1\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_10\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_11\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_12\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_13\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_14\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_15\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_2\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_3\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_4\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_5\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_6\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_7\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_8\ : STD_LOGIC;
  signal \packet_error_count_reg[31]_i_2_n_9\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_10\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_11\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_12\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_13\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_14\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_15\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_8\ : STD_LOGIC;
  signal \packet_error_count_reg[7]_i_1_n_9\ : STD_LOGIC;
  signal \pc_id[15]_i_10_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_11_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_12_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_13_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_14_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_15_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_16_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_1_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_2_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_3_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_4_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_5_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_6_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_7_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_8_n_0\ : STD_LOGIC;
  signal \pc_id[15]_i_9_n_0\ : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \state__1\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal tready_INST_0_i_1_n_0 : STD_LOGIC;
  signal tready_INST_0_i_2_n_0 : STD_LOGIC;
  signal tready_INST_0_i_3_n_0 : STD_LOGIC;
  signal \NLW_packet_count_reg[31]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \NLW_packet_error_count_reg[31]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_2\ : label is "soft_lutpair1";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "PAYLOAD:01,DROP:10,HEADER:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "PAYLOAD:01,DROP:10,HEADER:00";
  attribute SOFT_HLUTNM of \beat_index[1]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \beat_index[3]_i_3\ : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \packet_count_reg[15]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \packet_count_reg[23]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \packet_count_reg[31]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \packet_count_reg[7]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \packet_error_count_reg[15]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \packet_error_count_reg[23]_i_1\ : label is 16;
  attribute ADDER_THRESHOLD of \packet_error_count_reg[31]_i_2\ : label is 16;
  attribute ADDER_THRESHOLD of \packet_error_count_reg[7]_i_1\ : label is 16;
begin
  packet_count(31 downto 0) <= \^packet_count\(31 downto 0);
  packet_error_count(31 downto 0) <= \^packet_error_count\(31 downto 0);
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => \state__0\(1),
      I1 => \state__0\(0),
      I2 => \pc_id[15]_i_3_n_0\,
      O => \state__1\(0)
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"50505000D0D0D0D0"
    )
        port map (
      I0 => \state__0\(1),
      I1 => tlast,
      I2 => \FSM_sequential_state[1]_i_3_n_0\,
      I3 => tready_INST_0_i_1_n_0,
      I4 => iq_valid_INST_0_i_1_n_0,
      I5 => \state__0\(0),
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00400045"
    )
        port map (
      I0 => tlast,
      I1 => iq_valid_INST_0_i_1_n_0,
      I2 => \state__0\(0),
      I3 => \state__0\(1),
      I4 => \pc_id[15]_i_3_n_0\,
      O => \state__1\(1)
    );
\FSM_sequential_state[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEFFFFFE00000000"
    )
        port map (
      I0 => iq_ready,
      I1 => \beat_index[3]_i_3_n_0\,
      I2 => tready_INST_0_i_2_n_0,
      I3 => tready_INST_0_i_1_n_0,
      I4 => tlast,
      I5 => tvalid,
      O => \FSM_sequential_state[1]_i_3_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \FSM_sequential_state[1]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \state__1\(0),
      Q => \state__0\(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \FSM_sequential_state[1]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \state__1\(1),
      Q => \state__0\(1)
    );
\beat_index[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"05050507"
    )
        port map (
      I0 => \state__0\(0),
      I1 => beat_index(0),
      I2 => \state__0\(1),
      I3 => tready_INST_0_i_1_n_0,
      I4 => iq_valid_INST_0_i_1_n_0,
      O => beat_index_0(0)
    );
\beat_index[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000440"
    )
        port map (
      I0 => \state__0\(1),
      I1 => \state__0\(0),
      I2 => beat_index(0),
      I3 => beat_index(1),
      I4 => iq_valid_INST_0_i_1_n_0,
      O => beat_index_0(1)
    );
\beat_index[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000006A0000"
    )
        port map (
      I0 => beat_index(2),
      I1 => beat_index(1),
      I2 => beat_index(0),
      I3 => \state__0\(1),
      I4 => \state__0\(0),
      I5 => iq_valid_INST_0_i_1_n_0,
      O => beat_index_0(2)
    );
\beat_index[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08CC08C0"
    )
        port map (
      I0 => tlast,
      I1 => \FSM_sequential_state[1]_i_3_n_0\,
      I2 => \state__0\(0),
      I3 => \state__0\(1),
      I4 => \pc_id[15]_i_3_n_0\,
      O => \beat_index[3]_i_1_n_0\
    );
\beat_index[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000014444440"
    )
        port map (
      I0 => iq_valid_INST_0_i_1_n_0,
      I1 => beat_index(3),
      I2 => beat_index(2),
      I3 => beat_index(0),
      I4 => beat_index(1),
      I5 => \beat_index[3]_i_3_n_0\,
      O => beat_index_0(3)
    );
\beat_index[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \state__0\(1),
      I1 => \state__0\(0),
      O => \beat_index[3]_i_3_n_0\
    );
\beat_index_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \beat_index[3]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => beat_index_0(0),
      Q => beat_index(0)
    );
\beat_index_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \beat_index[3]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => beat_index_0(1),
      Q => beat_index(1)
    );
\beat_index_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \beat_index[3]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => beat_index_0(2),
      Q => beat_index(2)
    );
\beat_index_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \beat_index[3]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => beat_index_0(3),
      Q => beat_index(3)
    );
iq_valid_INST_0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0040"
    )
        port map (
      I0 => \state__0\(1),
      I1 => \state__0\(0),
      I2 => tvalid,
      I3 => iq_valid_INST_0_i_1_n_0,
      O => iq_valid
    );
iq_valid_INST_0_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFEFFAAAAABAA"
    )
        port map (
      I0 => tready_INST_0_i_2_n_0,
      I1 => beat_index(1),
      I2 => beat_index(0),
      I3 => beat_index(3),
      I4 => beat_index(2),
      I5 => tlast,
      O => iq_valid_INST_0_i_1_n_0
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
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_15\,
      Q => \^packet_count\(0)
    );
\packet_count_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_13\,
      Q => \^packet_count\(10)
    );
\packet_count_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_12\,
      Q => \^packet_count\(11)
    );
\packet_count_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_11\,
      Q => \^packet_count\(12)
    );
\packet_count_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_10\,
      Q => \^packet_count\(13)
    );
\packet_count_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_9\,
      Q => \^packet_count\(14)
    );
\packet_count_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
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
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_15\,
      Q => \^packet_count\(16)
    );
\packet_count_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_14\,
      Q => \^packet_count\(17)
    );
\packet_count_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_13\,
      Q => \^packet_count\(18)
    );
\packet_count_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_12\,
      Q => \^packet_count\(19)
    );
\packet_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_14\,
      Q => \^packet_count\(1)
    );
\packet_count_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_11\,
      Q => \^packet_count\(20)
    );
\packet_count_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_10\,
      Q => \^packet_count\(21)
    );
\packet_count_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[23]_i_1_n_9\,
      Q => \^packet_count\(22)
    );
\packet_count_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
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
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_1_n_15\,
      Q => \^packet_count\(24)
    );
\packet_count_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_1_n_14\,
      Q => \^packet_count\(25)
    );
\packet_count_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_1_n_13\,
      Q => \^packet_count\(26)
    );
\packet_count_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_1_n_12\,
      Q => \^packet_count\(27)
    );
\packet_count_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_1_n_11\,
      Q => \^packet_count\(28)
    );
\packet_count_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_1_n_10\,
      Q => \^packet_count\(29)
    );
\packet_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_13\,
      Q => \^packet_count\(2)
    );
\packet_count_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_1_n_9\,
      Q => \^packet_count\(30)
    );
\packet_count_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[31]_i_1_n_8\,
      Q => \^packet_count\(31)
    );
\packet_count_reg[31]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \packet_count_reg[23]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_packet_count_reg[31]_i_1_CO_UNCONNECTED\(7),
      CO(6) => \packet_count_reg[31]_i_1_n_1\,
      CO(5) => \packet_count_reg[31]_i_1_n_2\,
      CO(4) => \packet_count_reg[31]_i_1_n_3\,
      CO(3) => \packet_count_reg[31]_i_1_n_4\,
      CO(2) => \packet_count_reg[31]_i_1_n_5\,
      CO(1) => \packet_count_reg[31]_i_1_n_6\,
      CO(0) => \packet_count_reg[31]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \packet_count_reg[31]_i_1_n_8\,
      O(6) => \packet_count_reg[31]_i_1_n_9\,
      O(5) => \packet_count_reg[31]_i_1_n_10\,
      O(4) => \packet_count_reg[31]_i_1_n_11\,
      O(3) => \packet_count_reg[31]_i_1_n_12\,
      O(2) => \packet_count_reg[31]_i_1_n_13\,
      O(1) => \packet_count_reg[31]_i_1_n_14\,
      O(0) => \packet_count_reg[31]_i_1_n_15\,
      S(7 downto 0) => \^packet_count\(31 downto 24)
    );
\packet_count_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_12\,
      Q => \^packet_count\(3)
    );
\packet_count_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_11\,
      Q => \^packet_count\(4)
    );
\packet_count_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_10\,
      Q => \^packet_count\(5)
    );
\packet_count_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[7]_i_1_n_9\,
      Q => \^packet_count\(6)
    );
\packet_count_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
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
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_15\,
      Q => \^packet_count\(8)
    );
\packet_count_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => packet_done1_out,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_count_reg[15]_i_1_n_14\,
      Q => \^packet_count\(9)
    );
packet_done_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000400000000000"
    )
        port map (
      I0 => iq_valid_INST_0_i_1_n_0,
      I1 => tvalid,
      I2 => iq_ready,
      I3 => \state__0\(0),
      I4 => \state__0\(1),
      I5 => tready_INST_0_i_1_n_0,
      O => packet_done1_out
    );
packet_done_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \pc_id[15]_i_2_n_0\,
      D => packet_done1_out,
      Q => packet_done
    );
\packet_error_count[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0080008A"
    )
        port map (
      I0 => tvalid,
      I1 => iq_valid_INST_0_i_1_n_0,
      I2 => \state__0\(0),
      I3 => \state__0\(1),
      I4 => \pc_id[15]_i_3_n_0\,
      O => \packet_error_count[31]_i_1_n_0\
    );
\packet_error_count[7]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^packet_error_count\(0),
      O => \packet_error_count[7]_i_2_n_0\
    );
\packet_error_count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[7]_i_1_n_15\,
      Q => \^packet_error_count\(0)
    );
\packet_error_count_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[15]_i_1_n_13\,
      Q => \^packet_error_count\(10)
    );
\packet_error_count_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[15]_i_1_n_12\,
      Q => \^packet_error_count\(11)
    );
\packet_error_count_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[15]_i_1_n_11\,
      Q => \^packet_error_count\(12)
    );
\packet_error_count_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[15]_i_1_n_10\,
      Q => \^packet_error_count\(13)
    );
\packet_error_count_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[15]_i_1_n_9\,
      Q => \^packet_error_count\(14)
    );
\packet_error_count_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[15]_i_1_n_8\,
      Q => \^packet_error_count\(15)
    );
\packet_error_count_reg[15]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \packet_error_count_reg[7]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \packet_error_count_reg[15]_i_1_n_0\,
      CO(6) => \packet_error_count_reg[15]_i_1_n_1\,
      CO(5) => \packet_error_count_reg[15]_i_1_n_2\,
      CO(4) => \packet_error_count_reg[15]_i_1_n_3\,
      CO(3) => \packet_error_count_reg[15]_i_1_n_4\,
      CO(2) => \packet_error_count_reg[15]_i_1_n_5\,
      CO(1) => \packet_error_count_reg[15]_i_1_n_6\,
      CO(0) => \packet_error_count_reg[15]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \packet_error_count_reg[15]_i_1_n_8\,
      O(6) => \packet_error_count_reg[15]_i_1_n_9\,
      O(5) => \packet_error_count_reg[15]_i_1_n_10\,
      O(4) => \packet_error_count_reg[15]_i_1_n_11\,
      O(3) => \packet_error_count_reg[15]_i_1_n_12\,
      O(2) => \packet_error_count_reg[15]_i_1_n_13\,
      O(1) => \packet_error_count_reg[15]_i_1_n_14\,
      O(0) => \packet_error_count_reg[15]_i_1_n_15\,
      S(7 downto 0) => \^packet_error_count\(15 downto 8)
    );
\packet_error_count_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[23]_i_1_n_15\,
      Q => \^packet_error_count\(16)
    );
\packet_error_count_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[23]_i_1_n_14\,
      Q => \^packet_error_count\(17)
    );
\packet_error_count_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[23]_i_1_n_13\,
      Q => \^packet_error_count\(18)
    );
\packet_error_count_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[23]_i_1_n_12\,
      Q => \^packet_error_count\(19)
    );
\packet_error_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[7]_i_1_n_14\,
      Q => \^packet_error_count\(1)
    );
\packet_error_count_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[23]_i_1_n_11\,
      Q => \^packet_error_count\(20)
    );
\packet_error_count_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[23]_i_1_n_10\,
      Q => \^packet_error_count\(21)
    );
\packet_error_count_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[23]_i_1_n_9\,
      Q => \^packet_error_count\(22)
    );
\packet_error_count_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[23]_i_1_n_8\,
      Q => \^packet_error_count\(23)
    );
\packet_error_count_reg[23]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \packet_error_count_reg[15]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \packet_error_count_reg[23]_i_1_n_0\,
      CO(6) => \packet_error_count_reg[23]_i_1_n_1\,
      CO(5) => \packet_error_count_reg[23]_i_1_n_2\,
      CO(4) => \packet_error_count_reg[23]_i_1_n_3\,
      CO(3) => \packet_error_count_reg[23]_i_1_n_4\,
      CO(2) => \packet_error_count_reg[23]_i_1_n_5\,
      CO(1) => \packet_error_count_reg[23]_i_1_n_6\,
      CO(0) => \packet_error_count_reg[23]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \packet_error_count_reg[23]_i_1_n_8\,
      O(6) => \packet_error_count_reg[23]_i_1_n_9\,
      O(5) => \packet_error_count_reg[23]_i_1_n_10\,
      O(4) => \packet_error_count_reg[23]_i_1_n_11\,
      O(3) => \packet_error_count_reg[23]_i_1_n_12\,
      O(2) => \packet_error_count_reg[23]_i_1_n_13\,
      O(1) => \packet_error_count_reg[23]_i_1_n_14\,
      O(0) => \packet_error_count_reg[23]_i_1_n_15\,
      S(7 downto 0) => \^packet_error_count\(23 downto 16)
    );
\packet_error_count_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[31]_i_2_n_15\,
      Q => \^packet_error_count\(24)
    );
\packet_error_count_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[31]_i_2_n_14\,
      Q => \^packet_error_count\(25)
    );
\packet_error_count_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[31]_i_2_n_13\,
      Q => \^packet_error_count\(26)
    );
\packet_error_count_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[31]_i_2_n_12\,
      Q => \^packet_error_count\(27)
    );
\packet_error_count_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[31]_i_2_n_11\,
      Q => \^packet_error_count\(28)
    );
\packet_error_count_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[31]_i_2_n_10\,
      Q => \^packet_error_count\(29)
    );
\packet_error_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[7]_i_1_n_13\,
      Q => \^packet_error_count\(2)
    );
\packet_error_count_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[31]_i_2_n_9\,
      Q => \^packet_error_count\(30)
    );
\packet_error_count_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[31]_i_2_n_8\,
      Q => \^packet_error_count\(31)
    );
\packet_error_count_reg[31]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => \packet_error_count_reg[23]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_packet_error_count_reg[31]_i_2_CO_UNCONNECTED\(7),
      CO(6) => \packet_error_count_reg[31]_i_2_n_1\,
      CO(5) => \packet_error_count_reg[31]_i_2_n_2\,
      CO(4) => \packet_error_count_reg[31]_i_2_n_3\,
      CO(3) => \packet_error_count_reg[31]_i_2_n_4\,
      CO(2) => \packet_error_count_reg[31]_i_2_n_5\,
      CO(1) => \packet_error_count_reg[31]_i_2_n_6\,
      CO(0) => \packet_error_count_reg[31]_i_2_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \packet_error_count_reg[31]_i_2_n_8\,
      O(6) => \packet_error_count_reg[31]_i_2_n_9\,
      O(5) => \packet_error_count_reg[31]_i_2_n_10\,
      O(4) => \packet_error_count_reg[31]_i_2_n_11\,
      O(3) => \packet_error_count_reg[31]_i_2_n_12\,
      O(2) => \packet_error_count_reg[31]_i_2_n_13\,
      O(1) => \packet_error_count_reg[31]_i_2_n_14\,
      O(0) => \packet_error_count_reg[31]_i_2_n_15\,
      S(7 downto 0) => \^packet_error_count\(31 downto 24)
    );
\packet_error_count_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[7]_i_1_n_12\,
      Q => \^packet_error_count\(3)
    );
\packet_error_count_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[7]_i_1_n_11\,
      Q => \^packet_error_count\(4)
    );
\packet_error_count_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[7]_i_1_n_10\,
      Q => \^packet_error_count\(5)
    );
\packet_error_count_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[7]_i_1_n_9\,
      Q => \^packet_error_count\(6)
    );
\packet_error_count_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[7]_i_1_n_8\,
      Q => \^packet_error_count\(7)
    );
\packet_error_count_reg[7]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \packet_error_count_reg[7]_i_1_n_0\,
      CO(6) => \packet_error_count_reg[7]_i_1_n_1\,
      CO(5) => \packet_error_count_reg[7]_i_1_n_2\,
      CO(4) => \packet_error_count_reg[7]_i_1_n_3\,
      CO(3) => \packet_error_count_reg[7]_i_1_n_4\,
      CO(2) => \packet_error_count_reg[7]_i_1_n_5\,
      CO(1) => \packet_error_count_reg[7]_i_1_n_6\,
      CO(0) => \packet_error_count_reg[7]_i_1_n_7\,
      DI(7 downto 0) => B"00000001",
      O(7) => \packet_error_count_reg[7]_i_1_n_8\,
      O(6) => \packet_error_count_reg[7]_i_1_n_9\,
      O(5) => \packet_error_count_reg[7]_i_1_n_10\,
      O(4) => \packet_error_count_reg[7]_i_1_n_11\,
      O(3) => \packet_error_count_reg[7]_i_1_n_12\,
      O(2) => \packet_error_count_reg[7]_i_1_n_13\,
      O(1) => \packet_error_count_reg[7]_i_1_n_14\,
      O(0) => \packet_error_count_reg[7]_i_1_n_15\,
      S(7 downto 1) => \^packet_error_count\(7 downto 1),
      S(0) => \packet_error_count[7]_i_2_n_0\
    );
\packet_error_count_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[15]_i_1_n_15\,
      Q => \^packet_error_count\(8)
    );
\packet_error_count_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \packet_error_count[31]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => \packet_error_count_reg[15]_i_1_n_14\,
      Q => \^packet_error_count\(9)
    );
\pc_id[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => tvalid,
      I1 => \pc_id[15]_i_3_n_0\,
      I2 => \state__0\(0),
      I3 => \state__0\(1),
      O => \pc_id[15]_i_1_n_0\
    );
\pc_id[15]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => tdata(20),
      I1 => tdata(31),
      I2 => tdata(7),
      I3 => tdata(42),
      O => \pc_id[15]_i_10_n_0\
    );
\pc_id[15]_i_11\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => tdata(36),
      I1 => tdata(34),
      I2 => tdata(24),
      I3 => tdata(12),
      O => \pc_id[15]_i_11_n_0\
    );
\pc_id[15]_i_12\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => tdata(17),
      I1 => tdata(10),
      I2 => tdata(47),
      I3 => tdata(29),
      O => \pc_id[15]_i_12_n_0\
    );
\pc_id[15]_i_13\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFEF"
    )
        port map (
      I0 => tdata(41),
      I1 => tdata(1),
      I2 => tdata(4),
      I3 => tdata(15),
      O => \pc_id[15]_i_13_n_0\
    );
\pc_id[15]_i_14\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => tdata(18),
      I1 => tdata(14),
      I2 => tdata(6),
      I3 => tdata(8),
      O => \pc_id[15]_i_14_n_0\
    );
\pc_id[15]_i_15\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => tdata(32),
      I1 => tdata(19),
      I2 => tdata(21),
      I3 => tdata(28),
      O => \pc_id[15]_i_15_n_0\
    );
\pc_id[15]_i_16\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => tdata(38),
      I1 => tdata(27),
      I2 => tdata(45),
      I3 => tdata(43),
      O => \pc_id[15]_i_16_n_0\
    );
\pc_id[15]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => \pc_id[15]_i_2_n_0\
    );
\pc_id[15]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000010"
    )
        port map (
      I0 => tready_INST_0_i_2_n_0,
      I1 => \pc_id[15]_i_4_n_0\,
      I2 => \pc_id[15]_i_5_n_0\,
      I3 => \pc_id[15]_i_6_n_0\,
      I4 => \pc_id[15]_i_7_n_0\,
      I5 => \pc_id[15]_i_8_n_0\,
      O => \pc_id[15]_i_3_n_0\
    );
\pc_id[15]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFD"
    )
        port map (
      I0 => tdata(30),
      I1 => tdata(37),
      I2 => tdata(16),
      I3 => tdata(0),
      I4 => tdata(3),
      I5 => tdata(39),
      O => \pc_id[15]_i_4_n_0\
    );
\pc_id[15]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => tlast,
      I1 => tdata(46),
      I2 => tdata(13),
      I3 => tdata(33),
      I4 => \pc_id[15]_i_9_n_0\,
      O => \pc_id[15]_i_5_n_0\
    );
\pc_id[15]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFEFF"
    )
        port map (
      I0 => tdata(23),
      I1 => tdata(44),
      I2 => tdata(2),
      I3 => tdata(26),
      I4 => \pc_id[15]_i_10_n_0\,
      O => \pc_id[15]_i_6_n_0\
    );
\pc_id[15]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \pc_id[15]_i_11_n_0\,
      I1 => \pc_id[15]_i_12_n_0\,
      I2 => \pc_id[15]_i_13_n_0\,
      I3 => \pc_id[15]_i_14_n_0\,
      O => \pc_id[15]_i_7_n_0\
    );
\pc_id[15]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFB"
    )
        port map (
      I0 => tdata(25),
      I1 => tdata(40),
      I2 => tdata(11),
      I3 => \pc_id[15]_i_15_n_0\,
      I4 => \pc_id[15]_i_16_n_0\,
      O => \pc_id[15]_i_8_n_0\
    );
\pc_id[15]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => tdata(22),
      I1 => tdata(9),
      I2 => tdata(5),
      I3 => tdata(35),
      O => \pc_id[15]_i_9_n_0\
    );
\pc_id_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(40),
      Q => pc_id(0)
    );
\pc_id_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(34),
      Q => pc_id(10)
    );
\pc_id_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(35),
      Q => pc_id(11)
    );
\pc_id_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(36),
      Q => pc_id(12)
    );
\pc_id_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(37),
      Q => pc_id(13)
    );
\pc_id_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(38),
      Q => pc_id(14)
    );
\pc_id_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(39),
      Q => pc_id(15)
    );
\pc_id_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(41),
      Q => pc_id(1)
    );
\pc_id_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(42),
      Q => pc_id(2)
    );
\pc_id_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(43),
      Q => pc_id(3)
    );
\pc_id_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(44),
      Q => pc_id(4)
    );
\pc_id_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(45),
      Q => pc_id(5)
    );
\pc_id_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(46),
      Q => pc_id(6)
    );
\pc_id_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(47),
      Q => pc_id(7)
    );
\pc_id_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(32),
      Q => pc_id(8)
    );
\pc_id_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(33),
      Q => pc_id(9)
    );
\seq_id_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(56),
      Q => seq_id(0)
    );
\seq_id_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(50),
      Q => seq_id(10)
    );
\seq_id_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(51),
      Q => seq_id(11)
    );
\seq_id_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(52),
      Q => seq_id(12)
    );
\seq_id_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(53),
      Q => seq_id(13)
    );
\seq_id_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(54),
      Q => seq_id(14)
    );
\seq_id_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(55),
      Q => seq_id(15)
    );
\seq_id_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(57),
      Q => seq_id(1)
    );
\seq_id_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(58),
      Q => seq_id(2)
    );
\seq_id_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(59),
      Q => seq_id(3)
    );
\seq_id_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(60),
      Q => seq_id(4)
    );
\seq_id_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(61),
      Q => seq_id(5)
    );
\seq_id_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(62),
      Q => seq_id(6)
    );
\seq_id_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(63),
      Q => seq_id(7)
    );
\seq_id_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(48),
      Q => seq_id(8)
    );
\seq_id_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \pc_id[15]_i_1_n_0\,
      CLR => \pc_id[15]_i_2_n_0\,
      D => tdata(49),
      Q => seq_id(9)
    );
tready_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFF6FFFF"
    )
        port map (
      I0 => tlast,
      I1 => tready_INST_0_i_1_n_0,
      I2 => tready_INST_0_i_2_n_0,
      I3 => \state__0\(1),
      I4 => \state__0\(0),
      I5 => iq_ready,
      O => tready
    );
tready_INST_0_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0010"
    )
        port map (
      I0 => beat_index(1),
      I1 => beat_index(0),
      I2 => beat_index(3),
      I3 => beat_index(2),
      O => tready_INST_0_i_1_n_0
    );
tready_INST_0_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => tkeep(3),
      I1 => tkeep(1),
      I2 => tkeep(7),
      I3 => tkeep(4),
      I4 => tready_INST_0_i_3_n_0,
      O => tready_INST_0_i_2_n_0
    );
tready_INST_0_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => tkeep(0),
      I1 => tkeep(2),
      I2 => tkeep(5),
      I3 => tkeep(6),
      O => tready_INST_0_i_3_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_ecpri_ecpri_packet_parser_0_0 is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    tdata : in STD_LOGIC_VECTOR ( 63 downto 0 );
    tkeep : in STD_LOGIC_VECTOR ( 7 downto 0 );
    tvalid : in STD_LOGIC;
    tlast : in STD_LOGIC;
    tready : out STD_LOGIC;
    iq_ready : in STD_LOGIC;
    iq_valid : out STD_LOGIC;
    pc_id : out STD_LOGIC_VECTOR ( 15 downto 0 );
    seq_id : out STD_LOGIC_VECTOR ( 15 downto 0 );
    i0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    i1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    packet_done : out STD_LOGIC;
    packet_count : out STD_LOGIC_VECTOR ( 31 downto 0 );
    packet_error_count : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of full_ecpri_ecpri_packet_parser_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of full_ecpri_ecpri_packet_parser_0_0 : entity is "full_ecpri_ecpri_packet_parser_0_0,ecpri_packet_parser,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of full_ecpri_ecpri_packet_parser_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of full_ecpri_ecpri_packet_parser_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of full_ecpri_ecpri_packet_parser_0_0 : entity is "ecpri_packet_parser,Vivado 2022.2";
end full_ecpri_ecpri_packet_parser_0_0;

architecture STRUCTURE of full_ecpri_ecpri_packet_parser_0_0 is
  signal \^tdata\ : STD_LOGIC_VECTOR ( 63 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF interface_axis, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_ecpri_clk_rx, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tlast : signal is "xilinx.com:interface:axis:1.0 interface_axis TLAST";
  attribute X_INTERFACE_INFO of tready : signal is "xilinx.com:interface:axis:1.0 interface_axis TREADY";
  attribute X_INTERFACE_PARAMETER of tready : signal is "XIL_INTERFACENAME interface_axis, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 156250000, PHASE 0.0, CLK_DOMAIN full_ecpri_clk_rx, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tvalid : signal is "xilinx.com:interface:axis:1.0 interface_axis TVALID";
  attribute X_INTERFACE_INFO of tdata : signal is "xilinx.com:interface:axis:1.0 interface_axis TDATA";
  attribute X_INTERFACE_INFO of tkeep : signal is "xilinx.com:interface:axis:1.0 interface_axis TKEEP";
begin
  \^tdata\(63 downto 0) <= tdata(63 downto 0);
  i0(15 downto 8) <= \^tdata\(7 downto 0);
  i0(7 downto 0) <= \^tdata\(15 downto 8);
  i1(15 downto 8) <= \^tdata\(39 downto 32);
  i1(7 downto 0) <= \^tdata\(47 downto 40);
  q0(15 downto 8) <= \^tdata\(23 downto 16);
  q0(7 downto 0) <= \^tdata\(31 downto 24);
  q1(15 downto 8) <= \^tdata\(55 downto 48);
  q1(7 downto 0) <= \^tdata\(63 downto 56);
inst: entity work.full_ecpri_ecpri_packet_parser_0_0_ecpri_packet_parser
     port map (
      clk => clk,
      iq_ready => iq_ready,
      iq_valid => iq_valid,
      packet_count(31 downto 0) => packet_count(31 downto 0),
      packet_done => packet_done,
      packet_error_count(31 downto 0) => packet_error_count(31 downto 0),
      pc_id(15 downto 0) => pc_id(15 downto 0),
      rst_n => rst_n,
      seq_id(15 downto 0) => seq_id(15 downto 0),
      tdata(63 downto 0) => \^tdata\(63 downto 0),
      tkeep(7 downto 0) => tkeep(7 downto 0),
      tlast => tlast,
      tready => tready,
      tvalid => tvalid
    );
end STRUCTURE;
