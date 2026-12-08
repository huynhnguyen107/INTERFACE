`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 12/02/2026 10:02:03 AM
// Design Name: cpri_rx_bit_align
// Module Name: cpri_rx_bit_align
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
module cpri_rx_bit_align (
    input               clk,           // 122.88 MHz
    input               rst_n,
	
    input       [79:0]  data_in,
    input               data_valid_in,

    output reg  [79:0]  data_out,
    output reg          data_valid_out,
    output reg          bit_locked,
    output reg  [6:0]   bit_offset
);
    // K28.5 + D0.0 + D0.0+(RD+)
    localparam [29:0] SYNC_NEG = {
        10'b0011111010,
        10'b0110001011,
        10'b0110001011
    };
	// K28.5 + D0.0 + D0.0+(RD-)
    localparam [29:0] SYNC_POS = {
        10'b1100000101,
        10'b1001110100,
        10'b1001110100
    };
    reg  [79:0]  prev_data;
    reg          prev_valid;
    wire [159:0] data_window;
    assign data_window = {data_in, prev_data};
    // Search synchronization pattern-find from bit 50 to 159
    wire [79:0] sync_match;
    genvar g;
    generate
        for (g = 0; g < 80; g = g + 1) begin : GEN_SYNC
            assign sync_match[g] =
                (data_window[g+50 +: 30] == SYNC_NEG) ||
                (data_window[g+50 +: 30] == SYNC_POS);
        end
    endgenerate
    // Pipeline for timing
    reg [159:0] window_reg;
    reg [79:0]  match_reg;
    reg         window_valid;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            prev_data    <= 80'd0;
            prev_valid   <= 1'b0;
            window_reg   <= 160'd0;
            match_reg    <= 80'd0;
            window_valid <= 1'b0;
        end
        else begin
            prev_data    <= data_in;
            prev_valid   <= data_valid_in;
            window_valid <= prev_valid && data_valid_in;

            if (prev_valid && data_valid_in) begin
                window_reg <= data_window;
                match_reg  <= sync_match;
            end
            else begin
                match_reg <= 80'd0;
            end
        end
    end
    // Determine bit offset
    reg       sync_found;
    reg [6:0] found_offset;
    integer i;
    always @(*) begin
        sync_found   = 1'b0;
        found_offset = 7'd0;
        for (i = 79; i >= 0; i = i - 1) begin
            if (match_reg[i]) begin
                sync_found   = 1'b1;
                found_offset = i[6:0];
            end
        end
    end
    // Select aligned 80-bit data
    wire [6:0] offset_sel;
    assign offset_sel = bit_locked ? bit_offset : found_offset;
    wire [79:0] aligned_data;
    assign aligned_data =window_reg[offset_sel +: 80];
    // Alignment lock and data output
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            data_out       <= 80'd0;
            data_valid_out <= 1'b0;
            bit_locked     <= 1'b0;
            bit_offset     <= 7'd0;
        end
        else begin
            data_valid_out <= 1'b0;
            if (window_valid) begin
                if (!bit_locked) begin
                    if (sync_found) begin
                        bit_locked     <= 1'b1;
                        bit_offset     <= found_offset;
                        data_out       <= aligned_data;
                        data_valid_out <= 1'b1;
                    end
                end
                else begin
                    data_out       <= aligned_data;
                    data_valid_out <= 1'b1;
                end

            end
        end
    end
endmodule
