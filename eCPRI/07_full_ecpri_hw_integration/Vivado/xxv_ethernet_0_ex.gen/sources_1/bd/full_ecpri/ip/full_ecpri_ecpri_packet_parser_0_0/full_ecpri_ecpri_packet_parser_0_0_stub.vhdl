-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Thu Dec 17 09:33:32 2026
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub {d:/FPGA/Vivaldo
--               Project/INTERFACE/eCPRI/07_full_ecpri_hw_integration/Vivado/xxv_ethernet_0_ex/xxv_ethernet_0_ex.gen/sources_1/bd/full_ecpri/ip/full_ecpri_ecpri_packet_parser_0_0/full_ecpri_ecpri_packet_parser_0_0_stub.vhdl}
-- Design      : full_ecpri_ecpri_packet_parser_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_ecpri_ecpri_packet_parser_0_0 is
  Port ( 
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

end full_ecpri_ecpri_packet_parser_0_0;

architecture stub of full_ecpri_ecpri_packet_parser_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,rst_n,tdata[63:0],tkeep[7:0],tvalid,tlast,tready,iq_ready,iq_valid,pc_id[15:0],seq_id[15:0],i0[15:0],q0[15:0],i1[15:0],q1[15:0],packet_done,packet_count[31:0],packet_error_count[31:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "ecpri_packet_parser,Vivado 2022.2";
begin
end;
