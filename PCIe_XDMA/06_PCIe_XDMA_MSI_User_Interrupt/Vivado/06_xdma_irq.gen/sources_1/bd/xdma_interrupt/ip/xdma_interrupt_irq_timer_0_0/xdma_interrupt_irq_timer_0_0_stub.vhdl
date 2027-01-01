-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Fri Jan  1 14:20:17 2027
-- Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub {d:/FPGA/Vivaldo
--               Project/INTERFACE/PCIe_XDMA/06_PCIe_XDMA_MSI_User_Interrupt/Vivado/06_xdma_irq.gen/sources_1/bd/xdma_interrupt/ip/xdma_interrupt_irq_timer_0_0/xdma_interrupt_irq_timer_0_0_stub.vhdl}
-- Design      : xdma_interrupt_irq_timer_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xcku5p-ffvb676-2-i
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity xdma_interrupt_irq_timer_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    resetn : in STD_LOGIC;
    control : in STD_LOGIC_VECTOR ( 31 downto 0 );
    status : out STD_LOGIC_VECTOR ( 31 downto 0 );
    usr_irq_ack : in STD_LOGIC_VECTOR ( 0 to 0 );
    usr_irq_req : out STD_LOGIC_VECTOR ( 0 to 0 )
  );

end xdma_interrupt_irq_timer_0_0;

architecture stub of xdma_interrupt_irq_timer_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,resetn,control[31:0],status[31:0],usr_irq_ack[0:0],usr_irq_req[0:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "irq_timer,Vivado 2022.2";
begin
end;
