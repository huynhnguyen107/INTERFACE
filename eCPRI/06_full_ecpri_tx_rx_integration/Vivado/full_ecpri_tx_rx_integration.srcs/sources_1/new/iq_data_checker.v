`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/16/2026 11:21:33 AM
// Design Name: 
// Module Name: iq_data_checker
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
module iq_data_checker (
    input               clk,
    input               rst_n,

    input       [15:0]  i0,
    input       [15:0]  q0,
    input       [15:0]  i1,
    input       [15:0]  q1,
    input               iq_valid,
    output              iq_ready,

    output reg  [31:0]  sample_count,
    output reg  [31:0]  error_count
);
    assign iq_ready = rst_n;
    //Expected IQ samples
    wire [15:0] expected_i0 = sample_count[15:0];
    wire [15:0] expected_i1 = expected_i0 + 16'd1;
    //Check IQ data
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sample_count <= 0;
            error_count  <= 0;
        end
        else if (iq_valid && iq_ready) begin
            //Two complex IQ samples per transfer
            sample_count <= sample_count + 32'd2;
            //Check I and Q components
            if (i0 != expected_i0 || q0 != ~expected_i0 ||
                i1 != expected_i1 || q1 != ~expected_i1)
                error_count <= error_count + 1'b1;
        end
    end
endmodule
