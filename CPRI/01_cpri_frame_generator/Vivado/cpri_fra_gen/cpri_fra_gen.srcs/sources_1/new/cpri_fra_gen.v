`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 10/15/2026 08:04:56 AM
// Design Name: cpri_fra_gen
// Module Name: cpri_fra_gen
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
module cpri_fra_gen (
    input           clk,        // 61.44 MHz
    input           rst_n,
    // Downstream handshake
    input  wire         tx_ready,
    output reg          tx_valid,
    // CPRI word + 8B/10B K-character information
    output reg  [127:0] tx_word,
    output reg  [15:0]  tx_k_char,

    output reg  [3:0]   w_index,    // 0 ... 15
    output reg  [7:0]   x_index,    // 0 ... 255
    output reg  [7:0]   z_index,    // 0 ... 149

    output wire         control_word
);
    // CPRI Option 7 educational model
    // Word clock : 61.44 MHz
    // Word width : 128 bits
    // Hierarchy:
    // 16 Words        -> 1 Basic Frame
    // 256 Basic Frames -> 1 Hyperframe
    // 150 Hyperframes -> 10 ms CPRI Frame
    // W = 0       : Control Word
    // W = 1 ...15 : IQ Data
	
    // IQ sample counter
    reg [15:0] sample_counter;
    wire [15:0] i0;
    wire [15:0] i1;
    wire [15:0] i2;
    wire [15:0] i3;
    wire [15:0] q0;
    wire [15:0] q1;
    wire [15:0] q2;
    wire [15:0] q3;
	
    assign i0 = sample_counter;
    assign i1 = sample_counter + 16'd1;
    assign i2 = sample_counter + 16'd2;
    assign i3 = sample_counter + 16'd3;
    assign q0 = ~i0;
    assign q1 = ~i1;
    assign q2 = ~i2;
    assign q3 = ~i3;
    // Control-word indication
    assign control_word = (w_index == 4'd0);
    // W / X / Z counters
    // Counters advance ONLY when the current word is accepted.
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            w_index        <= 4'd0;
            x_index        <= 8'd0;
            z_index        <= 8'd0;
            sample_counter <= 16'd0;
            tx_valid       <= 1'b0;
        end
        else begin
            // Continuous CPRI source
            tx_valid <= 1'b1;
            // Advance only after VALID/READY handshake
            if (tx_valid && tx_ready) begin
                // IQ samples exist only for W = 1 ... 15
                if (w_index != 4'd0) begin
                    sample_counter <= sample_counter + 16'd4;
                end
                // W counter
                if (w_index == 4'd15) begin
                    w_index <= 4'd0;
                    // X counter
                    if (x_index == 8'd255) begin
                        x_index <= 8'd0;
                        // Z counter
                        if (z_index == 8'd149)
                            z_index <= 8'd0;
                        else
                            z_index <= z_index + 8'd1;
                    end
                    else begin
                        x_index <= x_index + 8'd1;
                    end
                end
                else begin
                    w_index <= w_index + 4'd1;
                end
            end
        end
    end
    // Generate current 128-bit CPRI word
    always @(*) begin
        tx_word   = 128'd0;
        // Default:
        // all 16 bytes are normal D-characters
        tx_k_char = 16'h0000;
        // CONTROL WORD
        if (w_index == 4'd0) begin
            case (x_index)
                // Hyperframe synchronization
                // Byte15 = 0xBC = K28.5
                // Therefore:
                // tx_k_char[15] = 1
                8'd0: begin
                    tx_word[127:120] = 8'hBC;
                    tx_word[119:112] = z_index;
                    tx_k_char[15] = 1'b1;
                end
                // Hyperframe number debug field
                8'd64: begin
                    tx_word[127:120] = 8'h64;
                    tx_word[119:112] = z_index;
                end
                // Future BFN/timing field
                8'd128: begin
                    tx_word[127:120] = 8'h80;
                    tx_word[119:112] = z_index;
                end
                // Future BFN/timing field
                8'd192: begin
                    tx_word[127:120] = 8'hC0;
                    tx_word[119:112] = z_index;
                end
                // Other control words
                default: begin
                    tx_word[127:120] = 8'h00;
                    // Debug visibility
                    tx_word[119:112] = x_index;
                    tx_word[111:104] = z_index;
                end
            endcase
        end
        // USER-PLANE IQ DATA
        else begin
            tx_word[31:0]   = {q0, i0};
            tx_word[63:32]  = {q1, i1};
            tx_word[95:64]  = {q2, i2};
            tx_word[127:96] = {q3, i3};
            // All IQ bytes are normal D-characters
            tx_k_char = 16'h0000;
        end
    end
endmodule