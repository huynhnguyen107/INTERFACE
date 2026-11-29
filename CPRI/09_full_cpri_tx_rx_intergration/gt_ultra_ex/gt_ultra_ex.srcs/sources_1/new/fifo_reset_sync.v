`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/25/2026 12:23:09 PM
// Design Name: 
// Module Name: fifo_reset_sync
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


module fifo_reset_sync (
    input  wire clk,
    input  wire rst_n,
    output wire srst,
    output wire srst_n
);

    (* ASYNC_REG = "TRUE" *)
    reg [1:0] rst_sync = 2'b11;

    always @(posedge clk) begin
        rst_sync <= {rst_sync[0], ~rst_n};
    end

    assign srst = rst_sync[1];
    assign srst_n = !srst;

endmodule
