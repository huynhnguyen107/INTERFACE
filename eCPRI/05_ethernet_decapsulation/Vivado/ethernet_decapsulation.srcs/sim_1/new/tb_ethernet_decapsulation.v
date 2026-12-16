`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 12/16/2026 10:48:24 AM
// Design Name: tb_ethernet_decapsulation
// Module Name: tb_ethernet_decapsulation
// Project Name: eCPRI
// Target Devices: KR260 +10Gtek SFP +Bucacoz optical loopback
// Tool Versions: Vivado 2022
// Description: Ethernet over CPRI (eCPRI)
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module tb_ethernet_decapsulation(
    );
    reg clk;
    reg rst_n;
    //input interface
    reg [63:0] s_tdata;
    reg [7:0] s_tkeep;
    reg s_tvalid;
    reg s_tlast;
    wire s_tready;
    //output interface
    wire [63:0] m_tdata;
    wire [7:0] m_tkeep;
    wire m_tvalid;
    wire m_tlast;
    reg m_tready;
    //status
    wire [31:0] packet_count;
    wire [31:0] error_count;

    reg [63:0] tx_data [0:10];

    integer i=0;

    //call instance
    ethernet_decapsulation dut (clk, rst_n,
                                s_tdata, s_tkeep, s_tvalid, s_tlast, s_tready,
                                m_tdata, m_tkeep, m_tvalid, m_tlast, m_tready,
                                packet_count, error_count);

    //create reset_n and initial others
    initial begin
        rst_n =0;
        clk =0;
        s_tdata =0;
        s_tkeep =0;
        s_tvalid =0;
        s_tlast =0;
        m_tready =1;

        //Ethernet frame: 86 bytes
        tx_data[0]  = 64'h0002020000000002;
        tx_data[1]  = 64'h0010FEAE01000000;
        tx_data[2]  = 64'h0000000001004400;
        tx_data[3]  = 64'h0200FEFF0100FFFF;
        tx_data[4]  = 64'h0400FCFF0300FDFF;
        tx_data[5]  = 64'h0600FAFF0500FBFF;
        tx_data[6]  = 64'h0800F8FF0700F9FF;
        tx_data[7]  = 64'h0A00F6FF0900F7FF;
        tx_data[8]  = 64'h0C00F4FF0B00F5FF;
        tx_data[9]  = 64'h0E00F2FF0D00F3FF;
        tx_data[10] = 64'h0000F0FF0F00F1FF;

    #200 rst_n =1;
    end

    //create clock
    always #0.5 clk = !clk;

    //create others
    initial begin
        wait(rst_n);
        for (i=0;i<11;i=i+1) begin
            @(posedge clk) begin
                s_tdata  <= tx_data[i];
                s_tvalid <= 1;
                s_tkeep  <= (i==10) ? 8'h3F : 8'hFF;
                s_tlast  <= (i==10);
            end
        end
        @(posedge clk) begin
            s_tdata  <= 0;
            s_tvalid <= 0;
            s_tkeep  <= 0;
            s_tlast  <= 0;
        end
    end

endmodule
