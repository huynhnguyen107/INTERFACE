`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 12/14/2026 11:14:28 AM
// Design Name: tb_ecpri_packet_generator
// Module Name: tb_ecpri_packet_generator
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
module tb_ecpri_packet_generator();
    reg clk;
    reg rst_n;
    reg start;
    reg tready;

    wire [63:0] tdata;
    wire [7:0] tkeep;
    wire tvalid;
    wire tlast;
    wire busy;

    //call instance
    ecpri_packet_generator dut (
        clk,
        rst_n,
        start,
        tready,
        tdata,
        tkeep,
        tvalid,
        tlast,
        busy
    );
    //create reset_n and initial others
    initial begin
        clk    = 0;
        rst_n  = 0;
        start  = 0;
        tready = 1;
        #50 rst_n = 1;
    end
    //create clock
    always #0.5 clk = !clk;
    //create input data
    initial begin
        wait(rst_n);
        //packet 0
        @(posedge clk) begin
            start <= 1;
        end
        @(posedge clk) begin
            start <= 0;
        end
        wait(busy == 1);
        wait(busy == 0);
        repeat(3) @(posedge clk);
        //packet 1
        @(posedge clk) begin
            start <= 1;
        end
        @(posedge clk) begin
            start <= 0;
        end
        //test AXI-Stream backpressure
        repeat(3) @(posedge clk);
        @(posedge clk) begin
            tready <= 0;
        end
        repeat(2) @(posedge clk);
        @(posedge clk) begin
            tready <= 1;
        end
        wait(busy == 0);
    end
endmodule