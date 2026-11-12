`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 11/12/2026 11:25:16 AM
// Design Name: fifo_read_ctrl
// Module Name: fifo_read_ctrl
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
module fifo_read_ctrl (
    input  wire clk,
    input  wire rst_n,
    input  wire empty,
    input  wire prog_empty,
    output wire rd_en
);

    reg start_read;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            start_read <= 1'b0;
        else if (!prog_empty)
            start_read <= 1'b1;
    end

    assign rd_en = start_read && !empty;

endmodule