`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 11/09/2026 10:30:49 AM
// Design Name: cpri_rx_80to160
// Module Name: cpri_rx_80to160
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
module cpri_rx_80to160 (
    input               clk,            // 122.88 MHz
    input               rst_n,
    input       [79:0]  data_in,
    input               data_valid_in,
    output reg  [159:0] data_out,
    output reg          data_valid
);
    reg [79:0] first_half;
    reg        phase;
    // 80 -> 160 deserializer
    // cycle 1 : capture [159:80]
    // cycle 2 : capture [79:0] and output complete 160-bit word
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            first_half <= 80'd0;
            data_out   <= 160'd0;
            data_valid <= 1'b0;
            phase      <= 1'b0;
        end
        else begin
            // Default: no complete 160-bit word
            data_valid <= 1'b0;
            if (data_valid_in) begin
                // First 80-bit beat
                if (!phase) begin
                    first_half <= data_in;
                    phase      <= 1'b1;
                end
                // Second 80-bit beat
                else begin
                    data_out   <= {first_half, data_in};
                    data_valid <= 1'b1;
                    phase      <= 1'b0;
                end
            end
        end
    end
endmodule