-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Wed Nov 11 11:07:15 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim {d:/FPGA/Vivaldo
--               Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_cpri_rd_state_0_0/full_cpri_cpri_rd_state_0_0_sim_netlist.vhdl}
-- Design      : full_cpri_cpri_rd_state_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_cpri_cpri_rd_state_0_0_cpri_rd_state is
  port (
    rd_state : out STD_LOGIC;
    rst_n : in STD_LOGIC;
    rd_next : in STD_LOGIC;
    advance : in STD_LOGIC;
    clk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of full_cpri_cpri_rd_state_0_0_cpri_rd_state : entity is "cpri_rd_state";
end full_cpri_cpri_rd_state_0_0_cpri_rd_state;

architecture STRUCTURE of full_cpri_cpri_rd_state_0_0_cpri_rd_state is
  signal \^rd_state\ : STD_LOGIC;
  signal rd_state_i_1_n_0 : STD_LOGIC;
  signal rd_state_i_2_n_0 : STD_LOGIC;
begin
  rd_state <= \^rd_state\;
rd_state_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => rd_next,
      I1 => advance,
      I2 => \^rd_state\,
      O => rd_state_i_1_n_0
    );
rd_state_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => rd_state_i_2_n_0
    );
rd_state_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rd_state_i_2_n_0,
      D => rd_state_i_1_n_0,
      Q => \^rd_state\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity full_cpri_cpri_rd_state_0_0 is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    advance : in STD_LOGIC;
    rd_next : in STD_LOGIC;
    rd_state : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of full_cpri_cpri_rd_state_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of full_cpri_cpri_rd_state_0_0 : entity is "full_cpri_cpri_rd_state_0_0,cpri_rd_state,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of full_cpri_cpri_rd_state_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of full_cpri_cpri_rd_state_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of full_cpri_cpri_rd_state_0_0 : entity is "cpri_rd_state,Vivado 2022.2";
end full_cpri_cpri_rd_state_0_0;

architecture STRUCTURE of full_cpri_cpri_rd_state_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 61440000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN full_cpri_clk_wiz_0_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.full_cpri_cpri_rd_state_0_0_cpri_rd_state
     port map (
      advance => advance,
      clk => clk,
      rd_next => rd_next,
      rd_state => rd_state,
      rst_n => rst_n
    );
end STRUCTURE;
