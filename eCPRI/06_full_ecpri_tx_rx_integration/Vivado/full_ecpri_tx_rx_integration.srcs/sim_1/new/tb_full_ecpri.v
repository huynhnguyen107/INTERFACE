`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 12/16/2026 11:38:42 AM
// Design Name: tb_full_ecpri
// Module Name: tb_full_ecpri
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


`timescale 1ns / 1ps

module tb_full_ecpri();

    reg clk;
    reg rst_n;
    reg start;

    wire [31:0] error_count;
    wire [31:0] sample_count;

    parameter NUM_PACKETS = 100;
    integer i=0;

    //call instance
    full_ecpri_wrapper dut (clk, error_count, rst_n,
                            sample_count, start);

    //create reset_n and initial others
    initial begin
        rst_n = 0;
        clk = 0;
        start = 0;
    #200 rst_n = 1;
    end

    //create clock
    always #0.5 clk = !clk;

    //create others
    initial begin
        wait(rst_n);

        for (i=0; i<NUM_PACKETS; i=i+1) begin

            @(posedge clk) begin
                start <= 1;
            end

            @(posedge clk) begin
                start <= 0;
            end

            //Wait for 16 IQ samples
            wait(sample_count >= (i+1)*16);

            @(negedge clk);

            if (sample_count !== (i+1)*16 || error_count !== 0) begin
                $display("FAIL packet=%0d samples=%0d errors=%0d",
                         i+1, sample_count, error_count);
                $finish;
            end

            //Delay between packets
            repeat (4) @(posedge clk);

        end

        @(negedge clk);

        if (sample_count === NUM_PACKETS*16 && error_count === 0)
            $display("PASS packets=%0d samples=%0d errors=%0d",
                     NUM_PACKETS, sample_count, error_count);
        else
            $display("FAIL samples=%0d errors=%0d",
                     sample_count, error_count);

        $finish;
    end

    //simulation timeout
    initial begin
        #(200 + NUM_PACKETS*100);
        $display("TIMEOUT packet=%0d samples=%0d errors=%0d",
                 i+1, sample_count, error_count);
        $finish;
    end

endmodule
