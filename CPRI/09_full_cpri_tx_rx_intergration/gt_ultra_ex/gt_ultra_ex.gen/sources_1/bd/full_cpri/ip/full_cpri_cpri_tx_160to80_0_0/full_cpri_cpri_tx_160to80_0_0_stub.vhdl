-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Wed Nov 11 11:05:40 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub {d:/FPGA/Vivaldo
--               Project/INTERFACE/CPRI/09_full_cpri_tx_rx_intergration/gt_ultra_ex/gt_ultra_ex.gen/sources_1/bd/full_cpri/ip/full_cpri_cpri_tx_160to80_0_0/full_cpri_cpri_tx_160to80_0_0_stub.vhdl}
-- Design      : full_cpri_cpri_tx_160to80_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_cpri_cpri_tx_160to80_0_0 is
  Port ( 
    clk_160 : in STD_LOGIC;
    clk_80 : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    data_in : in STD_LOGIC_VECTOR ( 159 downto 0 );
    data_valid : in STD_LOGIC;
    data_out : out STD_LOGIC_VECTOR ( 79 downto 0 );
    data_valid_out : out STD_LOGIC
  );

end full_cpri_cpri_tx_160to80_0_0;

architecture stub of full_cpri_cpri_tx_160to80_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk_160,clk_80,rst_n,data_in[159:0],data_valid,data_out[79:0],data_valid_out";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "cpri_tx_160to80,Vivado 2022.2";
begin
end;
