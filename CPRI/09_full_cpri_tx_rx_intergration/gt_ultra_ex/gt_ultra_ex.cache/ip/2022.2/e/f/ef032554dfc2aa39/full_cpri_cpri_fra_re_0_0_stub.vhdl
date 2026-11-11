-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Wed Nov 11 11:07:18 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ full_cpri_cpri_fra_re_0_0_stub.vhdl
-- Design      : full_cpri_cpri_fra_re_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    rx_valid : in STD_LOGIC;
    rx_word : in STD_LOGIC_VECTOR ( 127 downto 0 );
    sync_locked : out STD_LOGIC;
    rx_w_index : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rx_x_index : out STD_LOGIC_VECTOR ( 7 downto 0 );
    rx_z_index : out STD_LOGIC_VECTOR ( 7 downto 0 );
    iq_valid : out STD_LOGIC;
    i0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    i1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q1 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    i2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q2 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    i3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    q3 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    frame_error_count : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,rst_n,rx_valid,rx_word[127:0],sync_locked,rx_w_index[3:0],rx_x_index[7:0],rx_z_index[7:0],iq_valid,i0[15:0],q0[15:0],i1[15:0],q1[15:0],i2[15:0],q2[15:0],i3[15:0],q3[15:0],frame_error_count[31:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "cpri_fra_re,Vivado 2022.2";
begin
end;
