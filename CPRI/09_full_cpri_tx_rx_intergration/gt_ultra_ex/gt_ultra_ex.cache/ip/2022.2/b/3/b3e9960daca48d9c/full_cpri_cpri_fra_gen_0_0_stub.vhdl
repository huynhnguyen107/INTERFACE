-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Wed Nov 11 11:05:40 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ full_cpri_cpri_fra_gen_0_0_stub.vhdl
-- Design      : full_cpri_cpri_fra_gen_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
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

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,rst_n,tx_ready,tx_valid,tx_word[127:0],tx_k_char[15:0],w_index[3:0],x_index[7:0],z_index[7:0],control_word";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "cpri_fra_gen,Vivado 2022.2";
begin
end;
