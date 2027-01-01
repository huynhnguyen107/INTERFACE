`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 01/01/2027 01:32:29 PM
// Design Name: irq_timer
// Module Name: irq_timer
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

module irq_timer #(
    parameter integer CYCLES = 1000000 
)(
    input          clk,
    input          resetn,
    input   [31:0] control,
    output  [31:0] status,
    input   [0:0]  usr_irq_ack,
    output  [0:0]  usr_irq_req
);
    reg [31:0] remaining;
    reg start_d, pending, ack_seen;
    wire start_edge;
    wire clear;
    wire busy;


	assign start_edge = control[0] && !start_d;
	assign clear = control[1];
    assign busy = (remaining != 0);
    assign usr_irq_req[0] = pending;
    assign status = {29'b0, ack_seen, pending, busy};

    always @(posedge clk) begin
        if (!resetn) begin
            start_d   <= 0;
            remaining <= 0;
            pending   <= 0;
            ack_seen  <= 0;
        end else begin
            start_d <= control[0];
            if (pending) begin
                // MSI ACK can be a single cycle. Hold the request until
                // XDMA has acknowledged AND the host asserts CLEAR.
                if (usr_irq_ack[0])
                    ack_seen <= 1;
                if (clear && (ack_seen || usr_irq_ack[0])) begin
                    pending  <= 0;
                    ack_seen <= 0;
                end
            end else if (busy) begin
                remaining <= remaining - 1;
                if (remaining == 1)
                    pending <= 1;
            end else if (start_edge && !clear) begin
                remaining <= CYCLES;
            end
        end
    end
endmodule
