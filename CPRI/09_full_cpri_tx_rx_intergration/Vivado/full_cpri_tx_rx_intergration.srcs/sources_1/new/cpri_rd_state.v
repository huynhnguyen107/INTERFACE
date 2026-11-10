`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/09/2026 11:59:18 AM
// Design Name: 
// Module Name: cpri_rx_rd_state
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module cpri_rd_state (
    input   clk,
    input   rst_n,
    input   advance,
    input   rd_next,
    output reg  rd_state
);
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        rd_state <= 1'b0;
    else if (advance)
        rd_state <= rd_next;
end
endmodule
