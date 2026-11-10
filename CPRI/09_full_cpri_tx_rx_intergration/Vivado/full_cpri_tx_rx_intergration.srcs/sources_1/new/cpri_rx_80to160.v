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
    input           clk_80,          // 122.88 MHz
    input           clk_160,         // 61.44 MHz
    input           rst_n,
    input   [79:0]  data_in,
    input           data_valid_in,   
    output reg  [159:0] data_out,
    output reg          data_valid
);
    reg [79:0]  first_half;
    reg [159:0] data_reg;
    reg         phase;
    // Indicates that a new 160-bit word has been assembled
    reg         word_toggle;
    reg         word_seen;
    // 122.88 MHz domain
    // Receive two VALID 80-bit beats and assemble one 160-bit word
    always @(posedge clk_80 or negedge rst_n) begin
        if (!rst_n) begin
            first_half  <= 80'd0;
            data_reg    <= 160'd0;
            phase       <= 1'b0;
            word_toggle <= 1'b0;
        end
        else begin
            // Only accept valid 80-bit beats
            if (data_valid_in) begin
                // First 80-bit beat
                if (phase == 1'b0) begin
                    first_half <= data_in;
                    phase      <= 1'b1;
                end
                // Second 80-bit beat
                else begin
                    data_reg <= {first_half, data_in};
                    // Notify 61.44 MHz domain:
                    // one complete 160-bit word is ready
                    word_toggle <= ~word_toggle;
                    phase <= 1'b0;
                end
            end
        end
    end
    // 61.44 MHz domain
    // Output one complete 160-bit word
    always @(posedge clk_160 or negedge rst_n) begin
        if (!rst_n) begin
            data_out   <= 160'd0;
            data_valid <= 1'b0;
            word_seen  <= 1'b0;
        end
        else begin
            // Default: no new word
            data_valid <= 1'b0;
            // New 160-bit word detected
            if (word_toggle != word_seen) begin
                data_out   <= data_reg;
                data_valid <= 1'b1;
                word_seen <= word_toggle;
            end
        end
    end
endmodule