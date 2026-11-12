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
module cpri_tx_160to80 (
    input               clk,            // 122.88 MHz
    input               rst_n,
    // FIFO read interface
    input       [159:0] fifo_dout,
    input               fifo_empty,
    output reg          fifo_rd_en,
    // GTH TX interface
    output reg  [79:0]  data_out,
    output reg          data_valid_out
);
    reg [159:0] data_reg;
    reg         send_second;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            data_reg       <= 160'd0;
            data_out       <= 80'd0;
            data_valid_out <= 1'b0;
            fifo_rd_en     <= 1'b0;
            send_second    <= 1'b0;
        end
        else begin
            data_valid_out <= 1'b0;
            fifo_rd_en     <= 1'b0;
            // First 80 bits
            if (!send_second) begin
                if (!fifo_empty) begin
                    // fifo_dout valid immediately because FIFO = FWFT
                    data_reg <= fifo_dout;
                    data_out       <= fifo_dout[159:80];
                    data_valid_out <= 1'b1;
                    // Pop this 160-bit word from FIFO
                    fifo_rd_en <= 1'b1;
                    // Next cycle send lower half
                    send_second <= 1'b1;
                end
            end
            // Second 80 bits
            else begin
                data_out       <= data_reg[79:0];
                data_valid_out <= 1'b1;
                send_second <= 1'b0;
            end
        end
    end
endmodule