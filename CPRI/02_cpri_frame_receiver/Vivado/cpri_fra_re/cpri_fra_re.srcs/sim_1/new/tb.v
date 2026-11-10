`timescale 1ns / 1ps

module tb;

    reg clk;
    reg rst_n;
    reg tx_ready;

    wire tx_valid;

    wire [127:0] tx_word;
    wire [15:0]  tx_k_char;

    wire [3:0] w_index;
    wire [7:0] x_index;
    wire [7:0] z_index;
    wire control_word;

    // receiver
    wire sync_locked;
    wire [3:0] rx_w_index_o;
    wire [7:0] rx_x_index_o;
    wire [7:0] rx_z_index_o;
    wire iq_valid;

    wire [15:0] i0;
    wire [15:0] i1;
    wire [15:0] i2;
    wire [15:0] i3;

    wire [15:0] q0;
    wire [15:0] q1;
    wire [15:0] q2;
    wire [15:0] q3;

    wire [31:0] frame_error_count;


    // generator
    cpri_fra_gen dut_gen (

        .clk          (clk),
        .rst_n        (rst_n),

        .tx_ready     (tx_ready),
        .tx_valid     (tx_valid),

        .tx_word      (tx_word),
        .tx_k_char    (tx_k_char),

        .w_index      (w_index),
        .x_index      (x_index),
        .z_index      (z_index),

        .control_word (control_word)

    );


    // receiver
    cpri_fra_re dut_re (

        .clk               (clk),
        .rst_n             (rst_n),

        .rx_valid          (tx_valid),
        .rx_word           (tx_word),

        .sync_locked       (sync_locked),

        .rx_w_index        (rx_w_index_o),
        .rx_x_index        (rx_x_index_o),
        .rx_z_index        (rx_z_index_o),

        .iq_valid          (iq_valid),

        .i0                (i0),
        .q0                (q0),

        .i1                (i1),
        .q1                (q1),

        .i2                (i2),
        .q2                (q2),

        .i3                (i3),
        .q3                (q3),

        .frame_error_count (frame_error_count)

    );


    // create rst_n and initial clk
    initial begin
        clk = 0;
        rst_n = 0;
        tx_ready = 0;

        #50 rst_n = 1;
        #20 tx_ready = 1;
    end


    // 61.44 MHz clock
    always #0.5 clk = !clk;


endmodule