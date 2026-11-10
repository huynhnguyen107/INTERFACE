`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 10/16/2026 09:50:40 AM
// Design Name: tb
// Module Name: tb
// Project Name: CPRI_Fronthaul
// Target Devices: KR260 +10Gtek SFP +Bucacoz optical loopback
// Tool Versions: Vivado 2022
// Description: CPRI_Fronthaul using SFP +external lookback
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module tb;
    reg clk;
    reg rst_n;
    reg tx_ready;
    wire tx_valid;
    wire [127:0] tx_word;
    wire [15:0]  tx_k_char;
    wire [3:0] w_index;
    wire [7:0] x_index;
    wire [7:0] z_index;
    wire control_word;
    // DUT
    cpri_fra_gen dut (
        .clk          (clk),
        .rst_n        (rst_n),
        .tx_ready     (tx_ready),
        .tx_valid     (tx_valid),
        .tx_word      (tx_word),
        .tx_k_char    (tx_k_char),
        .w_index      (w_index),
        .x_index      (x_index),
        .z_index      (z_index),
        .control_word (control_word)
    );
    // create rst_n and initial clk
    initial begin
        clk      = 0;
        rst_n    = 0;
        tx_ready = 0;
        #50  rst_n    = 1;
        #20  tx_ready = 1;
        // test stall
        #300 tx_ready = 0;
        #50  tx_ready = 1;
    end
    // 61.44 MHz clock
    always #0.5 clk = !clk;
endmodule