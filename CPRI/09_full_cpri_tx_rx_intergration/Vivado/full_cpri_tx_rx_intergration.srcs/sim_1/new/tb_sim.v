`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 11/10/2026 09:25:15 AM
// Design Name: tb_sim
// Module Name: tb_sim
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
    reg clk_12288_rx;
    reg clk_12288_tx;
    reg rst_n;
    // DUT
    full_cpri_sim_wrapper dut (
        .clk_12288_rx (clk_12288_rx),
        .clk_12288_tx (clk_12288_tx),
        .rst_n        (rst_n)
    );

    // Initial
    initial begin
        clk_12288_rx = 0;
        clk_12288_tx = 0;
        rst_n        = 0;

        #100 rst_n = 1;
    end

    // 122.88 MHz
    // Period = 8.138 ns
    always #4.069 clk_12288_rx = ~clk_12288_rx;
    always #4.069 clk_12288_tx = ~clk_12288_tx;

endmodule