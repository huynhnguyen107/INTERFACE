`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 01/01/2027 01:58:29 PM
// Design Name: tb
// Module Name: tb
// Project Name: PCIe_XDMA
// Target Devices: Kintex UltraScale+(KU5P) +HP EliteDesk 800 G4
// Tool Versions: Vivado 2022
// Description: PCIe 3.0 X4.
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb(
    );
    parameter CYCLES = 20;

    reg clk;
    reg rst_n;
    //GPIO interface
    reg [31:0] control;
    wire [31:0] status;
    //XDMA interrupt interface
    reg usr_irq_ack;
    wire usr_irq_req;

    integer i=0;
    integer error_count=0;

    //call instance
    irq_timer #(.CYCLES(CYCLES)) dut (clk, rst_n,
                                      control, status,
                                      usr_irq_ack, usr_irq_req);

    //create reset_n and initial others
    initial begin
        rst_n =0;
        clk =0;
        control =0;
        usr_irq_ack =0;

        #200 rst_n =1;
    end

    //create clock 250 MHz
    always #2 clk = !clk;

    //create others
    initial begin
        wait(rst_n);

        //test 1, 2: normal interrupt and retrigger
        for (i=0;i<2;i=i+1) begin
            //CPU writes START
            @(posedge clk) begin
                control <= 32'h00000001;
            end

            //DUT loads the timer on the next rising edge
            @(posedge clk);
            repeat(CYCLES) begin
                @(negedge clk);
                if (status !== 32'h1 || usr_irq_req !== 0) begin
                    $display("ERROR: timer not busy at %t", $time);
                    error_count = error_count+1;
                end
            end

            //timer done
            @(negedge clk);
            if (status !== 32'h2 || usr_irq_req !== 1) begin
                $display("ERROR: missing interrupt at %t", $time);
                error_count = error_count+1;
            end

            //XDMA sends ACK for one clock
            @(posedge clk) usr_irq_ack <= 1;
            @(posedge clk) usr_irq_ack <= 0;

            //wait for CPU to clear interrupt
            repeat(20) begin
                @(negedge clk);
                if (status !== 32'h6 || usr_irq_req !== 1) begin
                    $display("ERROR: interrupt lost after ACK at %t", $time);
                    error_count = error_count+1;
                end
            end

            //CPU writes CLEAR
            @(posedge clk) control <= 32'h00000002;
            @(posedge clk) control <= 0;
            @(negedge clk);
            if (status !== 0 || usr_irq_req !== 0) begin
                $display("ERROR: clear failed at %t", $time);
                error_count = error_count+1;
            end
        end

        //test 3: CPU holds CLEAR before XDMA sends ACK
        @(posedge clk) control <= 32'h00000001;
        @(posedge clk);
        repeat(CYCLES) @(posedge clk);

        @(posedge clk) control <= 32'h00000002;
        @(posedge clk);
        @(negedge clk);
        if (status !== 32'h2 || usr_irq_req !== 1) begin
            $display("ERROR: interrupt cleared before ACK");
            error_count = error_count+1;
        end

        @(posedge clk) usr_irq_ack <= 1;
        @(posedge clk) begin
            usr_irq_ack <= 0;
            control <= 0;
        end
        @(negedge clk);
        if (status !== 0 || usr_irq_req !== 0) begin
            $display("ERROR: delayed ACK failed");
            error_count = error_count+1;
        end

        if (error_count==0)
            $display("IRQ TIMER TEST PASS");
        else
            $display("IRQ TIMER TEST FAIL: %0d errors", error_count);

    end

endmodule

