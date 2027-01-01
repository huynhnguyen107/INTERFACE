-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Fri Jan  1 14:20:17 2027
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {d:/FPGA/Vivaldo
--               Project/INTERFACE/PCIe_XDMA/06_PCIe_XDMA_MSI_User_Interrupt/Vivado/06_xdma_irq.gen/sources_1/bd/xdma_interrupt/ip/xdma_interrupt_irq_timer_0_0/xdma_interrupt_irq_timer_0_0_sim_netlist.vhdl}
-- Design      : xdma_interrupt_irq_timer_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xcku5p-ffvb676-2-i
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity xdma_interrupt_irq_timer_0_0_irq_timer is
  port (
    pending_reg_0 : out STD_LOGIC;
    status : out STD_LOGIC_VECTOR ( 1 downto 0 );
    control : in STD_LOGIC_VECTOR ( 1 downto 0 );
    clk : in STD_LOGIC;
    resetn : in STD_LOGIC;
    usr_irq_ack : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of xdma_interrupt_irq_timer_0_0_irq_timer : entity is "irq_timer";
end xdma_interrupt_irq_timer_0_0_irq_timer;

architecture STRUCTURE of xdma_interrupt_irq_timer_0_0_irq_timer is
  signal ack_seen_i_1_n_0 : STD_LOGIC;
  signal pending_i_1_n_0 : STD_LOGIC;
  signal pending_i_2_n_0 : STD_LOGIC;
  signal pending_i_3_n_0 : STD_LOGIC;
  signal \^pending_reg_0\ : STD_LOGIC;
  signal remaining0 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \remaining0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \remaining0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \remaining0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \remaining0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \remaining0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \remaining0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \remaining0_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \remaining0_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \remaining0_carry__0_n_0\ : STD_LOGIC;
  signal \remaining0_carry__0_n_1\ : STD_LOGIC;
  signal \remaining0_carry__0_n_2\ : STD_LOGIC;
  signal \remaining0_carry__0_n_3\ : STD_LOGIC;
  signal \remaining0_carry__0_n_4\ : STD_LOGIC;
  signal \remaining0_carry__0_n_5\ : STD_LOGIC;
  signal \remaining0_carry__0_n_6\ : STD_LOGIC;
  signal \remaining0_carry__0_n_7\ : STD_LOGIC;
  signal \remaining0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \remaining0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \remaining0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \remaining0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \remaining0_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \remaining0_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \remaining0_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \remaining0_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \remaining0_carry__1_n_0\ : STD_LOGIC;
  signal \remaining0_carry__1_n_1\ : STD_LOGIC;
  signal \remaining0_carry__1_n_2\ : STD_LOGIC;
  signal \remaining0_carry__1_n_3\ : STD_LOGIC;
  signal \remaining0_carry__1_n_4\ : STD_LOGIC;
  signal \remaining0_carry__1_n_5\ : STD_LOGIC;
  signal \remaining0_carry__1_n_6\ : STD_LOGIC;
  signal \remaining0_carry__1_n_7\ : STD_LOGIC;
  signal \remaining0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \remaining0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \remaining0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \remaining0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \remaining0_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \remaining0_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \remaining0_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \remaining0_carry__2_n_2\ : STD_LOGIC;
  signal \remaining0_carry__2_n_3\ : STD_LOGIC;
  signal \remaining0_carry__2_n_4\ : STD_LOGIC;
  signal \remaining0_carry__2_n_5\ : STD_LOGIC;
  signal \remaining0_carry__2_n_6\ : STD_LOGIC;
  signal \remaining0_carry__2_n_7\ : STD_LOGIC;
  signal remaining0_carry_i_1_n_0 : STD_LOGIC;
  signal remaining0_carry_i_2_n_0 : STD_LOGIC;
  signal remaining0_carry_i_3_n_0 : STD_LOGIC;
  signal remaining0_carry_i_4_n_0 : STD_LOGIC;
  signal remaining0_carry_i_5_n_0 : STD_LOGIC;
  signal remaining0_carry_i_6_n_0 : STD_LOGIC;
  signal remaining0_carry_i_7_n_0 : STD_LOGIC;
  signal remaining0_carry_i_8_n_0 : STD_LOGIC;
  signal remaining0_carry_n_0 : STD_LOGIC;
  signal remaining0_carry_n_1 : STD_LOGIC;
  signal remaining0_carry_n_2 : STD_LOGIC;
  signal remaining0_carry_n_3 : STD_LOGIC;
  signal remaining0_carry_n_4 : STD_LOGIC;
  signal remaining0_carry_n_5 : STD_LOGIC;
  signal remaining0_carry_n_6 : STD_LOGIC;
  signal remaining0_carry_n_7 : STD_LOGIC;
  signal \remaining[14]_i_1_n_0\ : STD_LOGIC;
  signal \remaining[16]_i_1_n_0\ : STD_LOGIC;
  signal \remaining[17]_i_1_n_0\ : STD_LOGIC;
  signal \remaining[18]_i_1_n_0\ : STD_LOGIC;
  signal \remaining[19]_i_1_n_0\ : STD_LOGIC;
  signal \remaining[19]_i_2_n_0\ : STD_LOGIC;
  signal \remaining[31]_i_1_n_0\ : STD_LOGIC;
  signal \remaining[31]_i_2_n_0\ : STD_LOGIC;
  signal \remaining[31]_i_3_n_0\ : STD_LOGIC;
  signal \remaining[6]_i_1_n_0\ : STD_LOGIC;
  signal \remaining[9]_i_1_n_0\ : STD_LOGIC;
  signal \remaining_reg_n_0_[0]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[10]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[11]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[12]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[13]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[14]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[15]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[16]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[17]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[18]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[19]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[1]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[20]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[21]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[22]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[23]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[24]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[25]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[26]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[27]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[28]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[29]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[2]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[30]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[31]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[3]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[4]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[5]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[6]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[7]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[8]\ : STD_LOGIC;
  signal \remaining_reg_n_0_[9]\ : STD_LOGIC;
  signal start_d : STD_LOGIC;
  signal \^status\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \status[0]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \status[0]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \status[0]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \status[0]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \status[0]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \status[0]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \status[0]_INST_0_i_7_n_0\ : STD_LOGIC;
  signal \status[0]_INST_0_i_8_n_0\ : STD_LOGIC;
  signal \NLW_remaining0_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal \NLW_remaining0_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of ack_seen_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of pending_i_3 : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of remaining0_carry : label is 35;
  attribute ADDER_THRESHOLD of \remaining0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \remaining0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \remaining0_carry__2\ : label is 35;
  attribute SOFT_HLUTNM of \remaining[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \status[0]_INST_0\ : label is "soft_lutpair1";
begin
  pending_reg_0 <= \^pending_reg_0\;
  status(1 downto 0) <= \^status\(1 downto 0);
ack_seen_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00A88888"
    )
        port map (
      I0 => resetn,
      I1 => \^status\(1),
      I2 => usr_irq_ack(0),
      I3 => control(1),
      I4 => \^pending_reg_0\,
      O => ack_seen_i_1_n_0
    );
ack_seen_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => ack_seen_i_1_n_0,
      Q => \^status\(1),
      R => '0'
    );
pending_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => resetn,
      O => pending_i_1_n_0
    );
pending_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF01000000FFFE"
    )
        port map (
      I0 => \status[0]_INST_0_i_3_n_0\,
      I1 => \status[0]_INST_0_i_2_n_0\,
      I2 => \status[0]_INST_0_i_1_n_0\,
      I3 => \remaining_reg_n_0_[0]\,
      I4 => \^pending_reg_0\,
      I5 => pending_i_3_n_0,
      O => pending_i_2_n_0
    );
pending_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"777F"
    )
        port map (
      I0 => \^pending_reg_0\,
      I1 => control(1),
      I2 => usr_irq_ack(0),
      I3 => \^status\(1),
      O => pending_i_3_n_0
    );
pending_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => pending_i_2_n_0,
      Q => \^pending_reg_0\,
      R => pending_i_1_n_0
    );
remaining0_carry: unisim.vcomponents.CARRY8
     port map (
      CI => \remaining_reg_n_0_[0]\,
      CI_TOP => '0',
      CO(7) => remaining0_carry_n_0,
      CO(6) => remaining0_carry_n_1,
      CO(5) => remaining0_carry_n_2,
      CO(4) => remaining0_carry_n_3,
      CO(3) => remaining0_carry_n_4,
      CO(2) => remaining0_carry_n_5,
      CO(1) => remaining0_carry_n_6,
      CO(0) => remaining0_carry_n_7,
      DI(7) => \remaining_reg_n_0_[8]\,
      DI(6) => \remaining_reg_n_0_[7]\,
      DI(5) => \remaining_reg_n_0_[6]\,
      DI(4) => \remaining_reg_n_0_[5]\,
      DI(3) => \remaining_reg_n_0_[4]\,
      DI(2) => \remaining_reg_n_0_[3]\,
      DI(1) => \remaining_reg_n_0_[2]\,
      DI(0) => \remaining_reg_n_0_[1]\,
      O(7 downto 0) => remaining0(8 downto 1),
      S(7) => remaining0_carry_i_1_n_0,
      S(6) => remaining0_carry_i_2_n_0,
      S(5) => remaining0_carry_i_3_n_0,
      S(4) => remaining0_carry_i_4_n_0,
      S(3) => remaining0_carry_i_5_n_0,
      S(2) => remaining0_carry_i_6_n_0,
      S(1) => remaining0_carry_i_7_n_0,
      S(0) => remaining0_carry_i_8_n_0
    );
\remaining0_carry__0\: unisim.vcomponents.CARRY8
     port map (
      CI => remaining0_carry_n_0,
      CI_TOP => '0',
      CO(7) => \remaining0_carry__0_n_0\,
      CO(6) => \remaining0_carry__0_n_1\,
      CO(5) => \remaining0_carry__0_n_2\,
      CO(4) => \remaining0_carry__0_n_3\,
      CO(3) => \remaining0_carry__0_n_4\,
      CO(2) => \remaining0_carry__0_n_5\,
      CO(1) => \remaining0_carry__0_n_6\,
      CO(0) => \remaining0_carry__0_n_7\,
      DI(7) => \remaining_reg_n_0_[16]\,
      DI(6) => \remaining_reg_n_0_[15]\,
      DI(5) => \remaining_reg_n_0_[14]\,
      DI(4) => \remaining_reg_n_0_[13]\,
      DI(3) => \remaining_reg_n_0_[12]\,
      DI(2) => \remaining_reg_n_0_[11]\,
      DI(1) => \remaining_reg_n_0_[10]\,
      DI(0) => \remaining_reg_n_0_[9]\,
      O(7 downto 0) => remaining0(16 downto 9),
      S(7) => \remaining0_carry__0_i_1_n_0\,
      S(6) => \remaining0_carry__0_i_2_n_0\,
      S(5) => \remaining0_carry__0_i_3_n_0\,
      S(4) => \remaining0_carry__0_i_4_n_0\,
      S(3) => \remaining0_carry__0_i_5_n_0\,
      S(2) => \remaining0_carry__0_i_6_n_0\,
      S(1) => \remaining0_carry__0_i_7_n_0\,
      S(0) => \remaining0_carry__0_i_8_n_0\
    );
\remaining0_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[16]\,
      O => \remaining0_carry__0_i_1_n_0\
    );
\remaining0_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[15]\,
      O => \remaining0_carry__0_i_2_n_0\
    );
\remaining0_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[14]\,
      O => \remaining0_carry__0_i_3_n_0\
    );
\remaining0_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[13]\,
      O => \remaining0_carry__0_i_4_n_0\
    );
\remaining0_carry__0_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[12]\,
      O => \remaining0_carry__0_i_5_n_0\
    );
\remaining0_carry__0_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[11]\,
      O => \remaining0_carry__0_i_6_n_0\
    );
\remaining0_carry__0_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[10]\,
      O => \remaining0_carry__0_i_7_n_0\
    );
\remaining0_carry__0_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[9]\,
      O => \remaining0_carry__0_i_8_n_0\
    );
\remaining0_carry__1\: unisim.vcomponents.CARRY8
     port map (
      CI => \remaining0_carry__0_n_0\,
      CI_TOP => '0',
      CO(7) => \remaining0_carry__1_n_0\,
      CO(6) => \remaining0_carry__1_n_1\,
      CO(5) => \remaining0_carry__1_n_2\,
      CO(4) => \remaining0_carry__1_n_3\,
      CO(3) => \remaining0_carry__1_n_4\,
      CO(2) => \remaining0_carry__1_n_5\,
      CO(1) => \remaining0_carry__1_n_6\,
      CO(0) => \remaining0_carry__1_n_7\,
      DI(7) => \remaining_reg_n_0_[24]\,
      DI(6) => \remaining_reg_n_0_[23]\,
      DI(5) => \remaining_reg_n_0_[22]\,
      DI(4) => \remaining_reg_n_0_[21]\,
      DI(3) => \remaining_reg_n_0_[20]\,
      DI(2) => \remaining_reg_n_0_[19]\,
      DI(1) => \remaining_reg_n_0_[18]\,
      DI(0) => \remaining_reg_n_0_[17]\,
      O(7 downto 0) => remaining0(24 downto 17),
      S(7) => \remaining0_carry__1_i_1_n_0\,
      S(6) => \remaining0_carry__1_i_2_n_0\,
      S(5) => \remaining0_carry__1_i_3_n_0\,
      S(4) => \remaining0_carry__1_i_4_n_0\,
      S(3) => \remaining0_carry__1_i_5_n_0\,
      S(2) => \remaining0_carry__1_i_6_n_0\,
      S(1) => \remaining0_carry__1_i_7_n_0\,
      S(0) => \remaining0_carry__1_i_8_n_0\
    );
\remaining0_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[24]\,
      O => \remaining0_carry__1_i_1_n_0\
    );
\remaining0_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[23]\,
      O => \remaining0_carry__1_i_2_n_0\
    );
\remaining0_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[22]\,
      O => \remaining0_carry__1_i_3_n_0\
    );
\remaining0_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[21]\,
      O => \remaining0_carry__1_i_4_n_0\
    );
\remaining0_carry__1_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[20]\,
      O => \remaining0_carry__1_i_5_n_0\
    );
\remaining0_carry__1_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[19]\,
      O => \remaining0_carry__1_i_6_n_0\
    );
\remaining0_carry__1_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[18]\,
      O => \remaining0_carry__1_i_7_n_0\
    );
\remaining0_carry__1_i_8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[17]\,
      O => \remaining0_carry__1_i_8_n_0\
    );
\remaining0_carry__2\: unisim.vcomponents.CARRY8
     port map (
      CI => \remaining0_carry__1_n_0\,
      CI_TOP => '0',
      CO(7 downto 6) => \NLW_remaining0_carry__2_CO_UNCONNECTED\(7 downto 6),
      CO(5) => \remaining0_carry__2_n_2\,
      CO(4) => \remaining0_carry__2_n_3\,
      CO(3) => \remaining0_carry__2_n_4\,
      CO(2) => \remaining0_carry__2_n_5\,
      CO(1) => \remaining0_carry__2_n_6\,
      CO(0) => \remaining0_carry__2_n_7\,
      DI(7 downto 6) => B"00",
      DI(5) => \remaining_reg_n_0_[30]\,
      DI(4) => \remaining_reg_n_0_[29]\,
      DI(3) => \remaining_reg_n_0_[28]\,
      DI(2) => \remaining_reg_n_0_[27]\,
      DI(1) => \remaining_reg_n_0_[26]\,
      DI(0) => \remaining_reg_n_0_[25]\,
      O(7) => \NLW_remaining0_carry__2_O_UNCONNECTED\(7),
      O(6 downto 0) => remaining0(31 downto 25),
      S(7) => '0',
      S(6) => \remaining0_carry__2_i_1_n_0\,
      S(5) => \remaining0_carry__2_i_2_n_0\,
      S(4) => \remaining0_carry__2_i_3_n_0\,
      S(3) => \remaining0_carry__2_i_4_n_0\,
      S(2) => \remaining0_carry__2_i_5_n_0\,
      S(1) => \remaining0_carry__2_i_6_n_0\,
      S(0) => \remaining0_carry__2_i_7_n_0\
    );
\remaining0_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[31]\,
      O => \remaining0_carry__2_i_1_n_0\
    );
\remaining0_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[30]\,
      O => \remaining0_carry__2_i_2_n_0\
    );
\remaining0_carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[29]\,
      O => \remaining0_carry__2_i_3_n_0\
    );
\remaining0_carry__2_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[28]\,
      O => \remaining0_carry__2_i_4_n_0\
    );
\remaining0_carry__2_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[27]\,
      O => \remaining0_carry__2_i_5_n_0\
    );
\remaining0_carry__2_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[26]\,
      O => \remaining0_carry__2_i_6_n_0\
    );
\remaining0_carry__2_i_7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[25]\,
      O => \remaining0_carry__2_i_7_n_0\
    );
remaining0_carry_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[8]\,
      O => remaining0_carry_i_1_n_0
    );
remaining0_carry_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[7]\,
      O => remaining0_carry_i_2_n_0
    );
remaining0_carry_i_3: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[6]\,
      O => remaining0_carry_i_3_n_0
    );
remaining0_carry_i_4: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[5]\,
      O => remaining0_carry_i_4_n_0
    );
remaining0_carry_i_5: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[4]\,
      O => remaining0_carry_i_5_n_0
    );
remaining0_carry_i_6: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[3]\,
      O => remaining0_carry_i_6_n_0
    );
remaining0_carry_i_7: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[2]\,
      O => remaining0_carry_i_7_n_0
    );
remaining0_carry_i_8: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[1]\,
      O => remaining0_carry_i_8_n_0
    );
\remaining[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \remaining_reg_n_0_[0]\,
      O => remaining0(0)
    );
\remaining[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAABAAAAAAAA"
    )
        port map (
      I0 => remaining0(14),
      I1 => \status[0]_INST_0_i_1_n_0\,
      I2 => \status[0]_INST_0_i_2_n_0\,
      I3 => \status[0]_INST_0_i_3_n_0\,
      I4 => \remaining_reg_n_0_[0]\,
      I5 => \remaining[31]_i_3_n_0\,
      O => \remaining[14]_i_1_n_0\
    );
\remaining[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAABAAAAAAAA"
    )
        port map (
      I0 => remaining0(16),
      I1 => \status[0]_INST_0_i_1_n_0\,
      I2 => \status[0]_INST_0_i_2_n_0\,
      I3 => \status[0]_INST_0_i_3_n_0\,
      I4 => \remaining_reg_n_0_[0]\,
      I5 => \remaining[31]_i_3_n_0\,
      O => \remaining[16]_i_1_n_0\
    );
\remaining[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAABAAAAAAAA"
    )
        port map (
      I0 => remaining0(17),
      I1 => \status[0]_INST_0_i_1_n_0\,
      I2 => \status[0]_INST_0_i_2_n_0\,
      I3 => \status[0]_INST_0_i_3_n_0\,
      I4 => \remaining_reg_n_0_[0]\,
      I5 => \remaining[31]_i_3_n_0\,
      O => \remaining[17]_i_1_n_0\
    );
\remaining[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAABAAAAAAAA"
    )
        port map (
      I0 => remaining0(18),
      I1 => \status[0]_INST_0_i_1_n_0\,
      I2 => \status[0]_INST_0_i_2_n_0\,
      I3 => \status[0]_INST_0_i_3_n_0\,
      I4 => \remaining_reg_n_0_[0]\,
      I5 => \remaining[31]_i_3_n_0\,
      O => \remaining[18]_i_1_n_0\
    );
\remaining[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5555555755555554"
    )
        port map (
      I0 => \^pending_reg_0\,
      I1 => \status[0]_INST_0_i_1_n_0\,
      I2 => \status[0]_INST_0_i_2_n_0\,
      I3 => \status[0]_INST_0_i_3_n_0\,
      I4 => \remaining_reg_n_0_[0]\,
      I5 => \remaining[31]_i_3_n_0\,
      O => \remaining[19]_i_1_n_0\
    );
\remaining[19]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAABAAAAAAAA"
    )
        port map (
      I0 => remaining0(19),
      I1 => \status[0]_INST_0_i_1_n_0\,
      I2 => \status[0]_INST_0_i_2_n_0\,
      I3 => \status[0]_INST_0_i_3_n_0\,
      I4 => \remaining_reg_n_0_[0]\,
      I5 => \remaining[31]_i_3_n_0\,
      O => \remaining[19]_i_2_n_0\
    );
\remaining[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00010000FFFFFFFF"
    )
        port map (
      I0 => \status[0]_INST_0_i_1_n_0\,
      I1 => \status[0]_INST_0_i_2_n_0\,
      I2 => \status[0]_INST_0_i_3_n_0\,
      I3 => \remaining_reg_n_0_[0]\,
      I4 => \remaining[31]_i_3_n_0\,
      I5 => resetn,
      O => \remaining[31]_i_1_n_0\
    );
\remaining[31]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FFFE"
    )
        port map (
      I0 => \remaining_reg_n_0_[0]\,
      I1 => \status[0]_INST_0_i_3_n_0\,
      I2 => \status[0]_INST_0_i_2_n_0\,
      I3 => \status[0]_INST_0_i_1_n_0\,
      I4 => \^pending_reg_0\,
      O => \remaining[31]_i_2_n_0\
    );
\remaining[31]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => start_d,
      I1 => control(0),
      I2 => \^pending_reg_0\,
      I3 => control(1),
      O => \remaining[31]_i_3_n_0\
    );
\remaining[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAABAAAAAAAA"
    )
        port map (
      I0 => remaining0(6),
      I1 => \status[0]_INST_0_i_1_n_0\,
      I2 => \status[0]_INST_0_i_2_n_0\,
      I3 => \status[0]_INST_0_i_3_n_0\,
      I4 => \remaining_reg_n_0_[0]\,
      I5 => \remaining[31]_i_3_n_0\,
      O => \remaining[6]_i_1_n_0\
    );
\remaining[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAABAAAAAAAA"
    )
        port map (
      I0 => remaining0(9),
      I1 => \status[0]_INST_0_i_1_n_0\,
      I2 => \status[0]_INST_0_i_2_n_0\,
      I3 => \status[0]_INST_0_i_3_n_0\,
      I4 => \remaining_reg_n_0_[0]\,
      I5 => \remaining[31]_i_3_n_0\,
      O => \remaining[9]_i_1_n_0\
    );
\remaining_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(0),
      Q => \remaining_reg_n_0_[0]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(10),
      Q => \remaining_reg_n_0_[10]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(11),
      Q => \remaining_reg_n_0_[11]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(12),
      Q => \remaining_reg_n_0_[12]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(13),
      Q => \remaining_reg_n_0_[13]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[19]_i_1_n_0\,
      D => \remaining[14]_i_1_n_0\,
      Q => \remaining_reg_n_0_[14]\,
      R => pending_i_1_n_0
    );
\remaining_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(15),
      Q => \remaining_reg_n_0_[15]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[19]_i_1_n_0\,
      D => \remaining[16]_i_1_n_0\,
      Q => \remaining_reg_n_0_[16]\,
      R => pending_i_1_n_0
    );
\remaining_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[19]_i_1_n_0\,
      D => \remaining[17]_i_1_n_0\,
      Q => \remaining_reg_n_0_[17]\,
      R => pending_i_1_n_0
    );
\remaining_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[19]_i_1_n_0\,
      D => \remaining[18]_i_1_n_0\,
      Q => \remaining_reg_n_0_[18]\,
      R => pending_i_1_n_0
    );
\remaining_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[19]_i_1_n_0\,
      D => \remaining[19]_i_2_n_0\,
      Q => \remaining_reg_n_0_[19]\,
      R => pending_i_1_n_0
    );
\remaining_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(1),
      Q => \remaining_reg_n_0_[1]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(20),
      Q => \remaining_reg_n_0_[20]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(21),
      Q => \remaining_reg_n_0_[21]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(22),
      Q => \remaining_reg_n_0_[22]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(23),
      Q => \remaining_reg_n_0_[23]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(24),
      Q => \remaining_reg_n_0_[24]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(25),
      Q => \remaining_reg_n_0_[25]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(26),
      Q => \remaining_reg_n_0_[26]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(27),
      Q => \remaining_reg_n_0_[27]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(28),
      Q => \remaining_reg_n_0_[28]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(29),
      Q => \remaining_reg_n_0_[29]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(2),
      Q => \remaining_reg_n_0_[2]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(30),
      Q => \remaining_reg_n_0_[30]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(31),
      Q => \remaining_reg_n_0_[31]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(3),
      Q => \remaining_reg_n_0_[3]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(4),
      Q => \remaining_reg_n_0_[4]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(5),
      Q => \remaining_reg_n_0_[5]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[19]_i_1_n_0\,
      D => \remaining[6]_i_1_n_0\,
      Q => \remaining_reg_n_0_[6]\,
      R => pending_i_1_n_0
    );
\remaining_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(7),
      Q => \remaining_reg_n_0_[7]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[31]_i_2_n_0\,
      D => remaining0(8),
      Q => \remaining_reg_n_0_[8]\,
      R => \remaining[31]_i_1_n_0\
    );
\remaining_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \remaining[19]_i_1_n_0\,
      D => \remaining[9]_i_1_n_0\,
      Q => \remaining_reg_n_0_[9]\,
      R => pending_i_1_n_0
    );
start_d_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => control(0),
      Q => start_d,
      R => pending_i_1_n_0
    );
\status[0]_INST_0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \status[0]_INST_0_i_1_n_0\,
      I1 => \status[0]_INST_0_i_2_n_0\,
      I2 => \status[0]_INST_0_i_3_n_0\,
      I3 => \remaining_reg_n_0_[0]\,
      O => \^status\(0)
    );
\status[0]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \status[0]_INST_0_i_4_n_0\,
      I1 => \status[0]_INST_0_i_5_n_0\,
      I2 => \remaining_reg_n_0_[31]\,
      I3 => \remaining_reg_n_0_[30]\,
      I4 => \remaining_reg_n_0_[1]\,
      I5 => \status[0]_INST_0_i_6_n_0\,
      O => \status[0]_INST_0_i_1_n_0\
    );
\status[0]_INST_0_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \remaining_reg_n_0_[4]\,
      I1 => \remaining_reg_n_0_[5]\,
      I2 => \remaining_reg_n_0_[2]\,
      I3 => \remaining_reg_n_0_[3]\,
      I4 => \status[0]_INST_0_i_7_n_0\,
      O => \status[0]_INST_0_i_2_n_0\
    );
\status[0]_INST_0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \remaining_reg_n_0_[12]\,
      I1 => \remaining_reg_n_0_[13]\,
      I2 => \remaining_reg_n_0_[10]\,
      I3 => \remaining_reg_n_0_[11]\,
      I4 => \status[0]_INST_0_i_8_n_0\,
      O => \status[0]_INST_0_i_3_n_0\
    );
\status[0]_INST_0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \remaining_reg_n_0_[23]\,
      I1 => \remaining_reg_n_0_[22]\,
      I2 => \remaining_reg_n_0_[25]\,
      I3 => \remaining_reg_n_0_[24]\,
      O => \status[0]_INST_0_i_4_n_0\
    );
\status[0]_INST_0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \remaining_reg_n_0_[19]\,
      I1 => \remaining_reg_n_0_[18]\,
      I2 => \remaining_reg_n_0_[21]\,
      I3 => \remaining_reg_n_0_[20]\,
      O => \status[0]_INST_0_i_5_n_0\
    );
\status[0]_INST_0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \remaining_reg_n_0_[27]\,
      I1 => \remaining_reg_n_0_[26]\,
      I2 => \remaining_reg_n_0_[29]\,
      I3 => \remaining_reg_n_0_[28]\,
      O => \status[0]_INST_0_i_6_n_0\
    );
\status[0]_INST_0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \remaining_reg_n_0_[7]\,
      I1 => \remaining_reg_n_0_[6]\,
      I2 => \remaining_reg_n_0_[9]\,
      I3 => \remaining_reg_n_0_[8]\,
      O => \status[0]_INST_0_i_7_n_0\
    );
\status[0]_INST_0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \remaining_reg_n_0_[15]\,
      I1 => \remaining_reg_n_0_[14]\,
      I2 => \remaining_reg_n_0_[17]\,
      I3 => \remaining_reg_n_0_[16]\,
      O => \status[0]_INST_0_i_8_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity xdma_interrupt_irq_timer_0_0 is
  port (
    clk : in STD_LOGIC;
    resetn : in STD_LOGIC;
    control : in STD_LOGIC_VECTOR ( 31 downto 0 );
    status : out STD_LOGIC_VECTOR ( 31 downto 0 );
    usr_irq_ack : in STD_LOGIC_VECTOR ( 0 to 0 );
    usr_irq_req : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of xdma_interrupt_irq_timer_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of xdma_interrupt_irq_timer_0_0 : entity is "xdma_interrupt_irq_timer_0_0,irq_timer,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of xdma_interrupt_irq_timer_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of xdma_interrupt_irq_timer_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of xdma_interrupt_irq_timer_0_0 : entity is "irq_timer,Vivado 2022.2";
end xdma_interrupt_irq_timer_0_0;

architecture STRUCTURE of xdma_interrupt_irq_timer_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^status\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET resetn, FREQ_HZ 250000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN xdma_interrupt_xdma_0_0_axi_aclk, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of resetn : signal is "xilinx.com:signal:reset:1.0 resetn RST";
  attribute X_INTERFACE_PARAMETER of resetn : signal is "XIL_INTERFACENAME resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  status(31) <= \<const0>\;
  status(30) <= \<const0>\;
  status(29) <= \<const0>\;
  status(28) <= \<const0>\;
  status(27) <= \<const0>\;
  status(26) <= \<const0>\;
  status(25) <= \<const0>\;
  status(24) <= \<const0>\;
  status(23) <= \<const0>\;
  status(22) <= \<const0>\;
  status(21) <= \<const0>\;
  status(20) <= \<const0>\;
  status(19) <= \<const0>\;
  status(18) <= \<const0>\;
  status(17) <= \<const0>\;
  status(16) <= \<const0>\;
  status(15) <= \<const0>\;
  status(14) <= \<const0>\;
  status(13) <= \<const0>\;
  status(12) <= \<const0>\;
  status(11) <= \<const0>\;
  status(10) <= \<const0>\;
  status(9) <= \<const0>\;
  status(8) <= \<const0>\;
  status(7) <= \<const0>\;
  status(6) <= \<const0>\;
  status(5) <= \<const0>\;
  status(4) <= \<const0>\;
  status(3) <= \<const0>\;
  status(2 downto 0) <= \^status\(2 downto 0);
  usr_irq_req(0) <= \^status\(1);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.xdma_interrupt_irq_timer_0_0_irq_timer
     port map (
      clk => clk,
      control(1 downto 0) => control(1 downto 0),
      pending_reg_0 => \^status\(1),
      resetn => resetn,
      status(1) => \^status\(2),
      status(0) => \^status\(0),
      usr_irq_ack(0) => usr_irq_ack(0)
    );
end STRUCTURE;
