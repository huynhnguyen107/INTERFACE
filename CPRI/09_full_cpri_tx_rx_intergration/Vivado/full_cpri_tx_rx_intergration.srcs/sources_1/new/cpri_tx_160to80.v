`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 11/09/2026 10:18:32 AM
// Design Name: cpri_tx_160to80
// Module Name: cpri_tx_160to80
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
module cpri_tx_160to80 (
    input               clk_160,    // 61.44 MHz
    input               clk_80,     // 122.88 MHz
    input               rst_n,
    input       [159:0] data_in,
    input               data_valid,
    output reg  [79:0]  data_out,
    output reg          data_valid_out   
    // output              data_ready
);
    reg [159:0] data_reg;
    // Toggle indicates that a new 160-bit word is available
    reg req_toggle;
    reg req_seen;
    reg send_second;
    // 61.44 MHz domain
    // Capture one 160-bit encoded CPRI word
    always @(posedge clk_160 or negedge rst_n) begin
        if (!rst_n) begin
            data_reg   <= 160'd0;
            req_toggle <= 1'b0;
        end
        else if (data_valid) begin
            data_reg   <= data_in;
            req_toggle <= ~req_toggle;
        end

    end
    // Fixed-rate CPRI:
    // 160 bits @ 61.44 MHz
    // exactly matches
    // 80 bits @ 122.88 MHz
    // assign data_ready = 1'b1;
    // 122.88 MHz domain
    // cycle 1 -> [159:80]
    // cycle 2 -> [79:0]
    always @(posedge clk_80 or negedge rst_n) begin
        if (!rst_n) begin
            data_out       <= 80'd0;
            data_valid_out <= 1'b0;
            req_seen       <= 1'b0;
            send_second    <= 1'b0;
        end
        else begin
            // Default: no valid 80-bit beat
            data_valid_out <= 1'b0;
            // Check for a NEW 160-bit word
            if (!send_second) begin
                if (req_toggle != req_seen) begin
                    // First half of new word
                    data_out       <= data_reg[159:80];
                    data_valid_out <= 1'b1;
                    req_seen <= req_toggle;
                    // Next clk_80 sends the second half
                    send_second <= 1'b1;
                end
            end
            // Send second half of current word
            else begin
                data_out       <= data_reg[79:0];
                data_valid_out <= 1'b1;
                // Current 160-bit word completed
                send_second <= 1'b0;
            end
        end
    end
endmodule