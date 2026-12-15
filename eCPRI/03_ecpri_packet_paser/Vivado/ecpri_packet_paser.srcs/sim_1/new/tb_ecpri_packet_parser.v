`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// 
// Create Date: 12/15/2026 09:35:29 AM
// Design Name: ecpri_packet_parser
// Module Name: ecpri_packet_parser
// Project Name: eCPRI
// Target Devices: KR260 +10Gtek SFP +Bucacoz optical loopback
// Tool Versions: Vivado 2022
// Description: Ethernet over CPRI (eCPRI)
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module tb_ecpri_packet_parser();

    reg clk;
    reg rst_n;
    reg start;
    reg iq_ready;

    wire [63:0] tdata;
    wire [7:0] tkeep;
    wire tvalid;
    wire tready;
    wire tlast;
    wire busy;

    wire iq_valid;
    wire [15:0] pc_id;
    wire [15:0] seq_id;

    wire [15:0] i0, q0, i1, q1;

    wire packet_done;
    wire [31:0] packet_count;
    wire [31:0] packet_error_count;

    reg [15:0] expected_sample;
    reg [31:0] iq_error_count;

    //call TX instance
    ecpri_packet_generator generator (
        clk,
        rst_n,
        start,
        tready,
        tdata,
        tkeep,
        tvalid,
        tlast,
        busy
    );

    //call RX instance
    ecpri_packet_parser parser (
        clk,
        rst_n,
        tdata,
        tkeep,
        tvalid,
        tlast,
        tready,
        iq_ready,
        iq_valid,
        pc_id,
        seq_id,
        i0,
        q0,
        i1,
        q1,
        packet_done,
        packet_count,
        packet_error_count
    );

    //create reset_n and initial others
    initial begin
        clk      = 0;
        rst_n    = 0;
        start    = 0;
        iq_ready = 1;

        #50 rst_n = 1;
    end

    //create clock
    always #0.5 clk = !clk;

    //create input control
    initial begin
        wait(rst_n);

        //send packet 0
        @(posedge clk) begin
            start <= 1;
        end

        @(posedge clk) begin
            start <= 0;
        end

        wait(packet_count == 1);

        repeat(3) @(posedge clk);

        //send packet 1
        @(posedge clk) begin
            start <= 1;
        end

        @(posedge clk) begin
            start <= 0;
        end

        //create backpressure
        wait(parser.beat_index == 4);

        @(negedge clk) begin
            iq_ready = 0;
        end

        repeat(3) @(negedge clk);

        iq_ready = 1;

        wait(packet_count == 2);
    end

    //IQ data checker
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            expected_sample <= 0;
            iq_error_count  <= 0;
        end
        else if (iq_valid && iq_ready) begin

            if ((i0 != expected_sample) ||
                (q0 != ~i0) ||
                (i1 != (expected_sample + 16'd1)) ||
                (q1 != ~i1))
            begin
                iq_error_count <= iq_error_count + 1'b1;
            end

            expected_sample <= expected_sample + 16'd2;
        end
    end

endmodule
