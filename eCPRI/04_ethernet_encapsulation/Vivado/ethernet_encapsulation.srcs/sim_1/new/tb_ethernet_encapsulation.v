`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 12/15/2026 11:03:07 AM
// Design Name: tb_ethernet_encapsulation
// Module Name: tb_ethernet_encapsulation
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
module tb_ethernet_encapsulation();
    reg clk;
    reg rst_n;
    reg start;

    wire [63:0] s_tdata;
    wire [7:0] s_tkeep;
    wire s_tvalid;
    wire s_tlast;
    wire s_tready;
    wire busy;

    wire [63:0] m_tdata;
    wire [7:0] m_tkeep;
    wire m_tvalid;
    wire m_tlast;
    reg m_tready;

    reg [31:0] beat_count;
    reg [31:0] packet_count;

    //call TX instance
    ecpri_packet_generator generator (
        clk,
        rst_n,
        start,
        s_tready,
        s_tdata,
        s_tkeep,
        s_tvalid,
        s_tlast,
        busy
    );

    //call Ethernet instance
    ethernet_encapsulation dut (
        clk,
        rst_n,

        s_tdata,
        s_tkeep,
        s_tvalid,
        s_tlast,
        s_tready,

        m_tdata,
        m_tkeep,
        m_tvalid,
        m_tlast,
        m_tready
    );

    //create reset_n and initial others
    initial begin
        clk      = 0;
        rst_n    = 0;
        start    = 0;
        m_tready = 1;

        #50 rst_n = 1;
    end

    //create clock
    always #0.5 clk = !clk;

    //create input control
    initial begin
        wait(rst_n);

        //send packet 0
        @(posedge clk) begin
            start <= 1;
        end

        @(posedge clk) begin
            start <= 0;
        end

        wait(packet_count == 1);

        repeat(3) @(posedge clk);

        //send packet 1
        @(posedge clk) begin
            start <= 1;
        end

        @(posedge clk) begin
            start <= 0;
        end

        //create backpressure during payload
        wait(dut.state == 2);

        @(negedge clk) begin
            m_tready = 0;
        end

        repeat(3) @(negedge clk);

        m_tready = 1;

        //create backpressure during last beat
        wait(m_tvalid && m_tlast);

        @(negedge clk) begin
            m_tready = 0;
        end

        repeat(2) @(negedge clk);

        m_tready = 1;

        wait(packet_count == 2);
    end

    //count output transfers
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            beat_count   <= 0;
            packet_count <= 0;
        end
        else if (m_tvalid && m_tready) begin

            beat_count <= beat_count + 1'b1;

            if (m_tlast)
                packet_count <= packet_count + 1'b1;

        end
    end

endmodule