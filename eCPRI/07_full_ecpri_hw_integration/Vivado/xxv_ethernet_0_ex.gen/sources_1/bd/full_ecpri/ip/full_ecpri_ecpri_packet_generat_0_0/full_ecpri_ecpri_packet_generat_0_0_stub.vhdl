-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Thu Dec 17 09:33:32 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub {d:/FPGA/Vivaldo
--               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_ecpri_packet_generat_0_0/full_ecpri_ecpri_packet_generat_0_0_stub.vhdl}
-- Design      : full_ecpri_ecpri_packet_generat_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_ecpri_ecpri_packet_generat_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    start : in STD_LOGIC;
    tready : in STD_LOGIC;
    tdata : out STD_LOGIC_VECTOR ( 63 downto 0 );
    tkeep : out STD_LOGIC_VECTOR ( 7 downto 0 );
    tvalid : out STD_LOGIC;
    tlast : out STD_LOGIC;
    busy : out STD_LOGIC
  );

end full_ecpri_ecpri_packet_generat_0_0;

architecture stub of full_ecpri_ecpri_packet_generat_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,rst_n,start,tready,tdata[63:0],tkeep[7:0],tvalid,tlast,busy";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "ecpri_packet_generator,Vivado 2022.2";
begin
end;
