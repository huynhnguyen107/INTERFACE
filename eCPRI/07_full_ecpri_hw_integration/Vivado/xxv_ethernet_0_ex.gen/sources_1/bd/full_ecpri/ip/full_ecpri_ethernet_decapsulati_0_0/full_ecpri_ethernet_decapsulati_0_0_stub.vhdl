-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Thu Dec 17 09:33:32 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub {d:/FPGA/Vivaldo
--               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_ethernet_decapsulati_0_0/full_ecpri_ethernet_decapsulati_0_0_stub.vhdl}
-- Design      : full_ecpri_ethernet_decapsulati_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_ecpri_ethernet_decapsulati_0_0 is
  Port ( 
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

end full_ecpri_ethernet_decapsulati_0_0;

architecture stub of full_ecpri_ethernet_decapsulati_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,rst_n,s_tdata[63:0],s_tkeep[7:0],s_tvalid,s_tlast,s_tready,m_tdata[63:0],m_tkeep[7:0],m_tvalid,m_tlast,m_tready,packet_count[31:0],error_count[31:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "ethernet_decapsulation,Vivado 2022.2";
begin
end;
