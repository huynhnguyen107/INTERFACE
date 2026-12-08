`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 10/28/2026 01:56:42 PM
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
module tb_cpri_rx_bit_align();
    reg clk;
    reg rst_n;
    reg [79:0] data_in;
    reg data_valid_in;
    wire [79:0] data_out;
    wire data_valid_out;
    wire bit_locked;
    wire [6:0] bit_offset;
    reg [79:0] tx_data [0:5];
    reg [159:0] tx_window;
	
    integer i = 0;
    integer offset = 5;

	localparam [9:0] K28_5  = 10'b0011111010;
	localparam [9:0] D0_0_N = 10'b1001110100;
	localparam [9:0] D0_0_P = 10'b0110001011;

    //call instance
    cpri_rx_bit_align dut (
        clk,
        rst_n,
        data_in,
        data_valid_in,
        data_out,
        data_valid_out,
        bit_locked,
        bit_offset
    );
    //create reset_n and initial others
    initial begin
        rst_n = 0;
        clk = 0;
        data_in = 0;
        data_valid_in = 0;
        tx_window = 0;

		tx_data[0] = {8{D0_0_N}};
		tx_data[1] = {8{D0_0_N}};
		tx_data[2] = {K28_5, {7{D0_0_P}}};//80'h3E98_B62D_8B62_D8B6_2D8B

        tx_data[3] = 80'h0123456789ABCDEF0123;
        tx_data[4] = 80'h123456789ABCDEF01234;
        tx_data[5] = 80'h23456789ABCDEF012345;

        #50 rst_n = 1;
    end

    //create clock 
    always #0.5 clk = !clk;

    //create input data
    initial begin
        wait(rst_n);

        for (i=0; i<6; i=i+1) begin
            @(posedge  clk) begin

                if (i==0)
                    tx_window = {tx_data[i], 80'd0};
                else
                    tx_window = {tx_data[i], tx_data[i-1]};

                data_in <= tx_window[80-offset +: 80];
                data_valid_in <= 1;

            end
        end

        @(posedge  clk) begin
            data_valid_in <= 0;
        end
    end

endmodule