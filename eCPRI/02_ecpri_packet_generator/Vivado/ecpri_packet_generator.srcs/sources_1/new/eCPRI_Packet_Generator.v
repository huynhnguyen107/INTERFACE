`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 12/14/2026 11:14:28 AM
// Design Name: ecpri_packet_generator
// Module Name: ecpri_packet_generator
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

module ecpri_packet_generator (
    input               clk,
    input               rst_n,
    input               start,
    input               tready,

    output reg  [63:0]  tdata,
    output wire [7:0]   tkeep,
    output wire         tvalid,
    output wire         tlast,
    output reg          busy
);

    localparam [7:0]  REVISION     = 8'h10;//(Revistion=4'd0, Reserved=3'd0, Concatenation=1'd0)
    localparam [7:0]  MESSAGE_TYPE = 8'h00;
    localparam [15:0] PAYLOAD_SIZE = 16'd68;
    localparam [15:0] PC_ID        = 16'h0001;

    reg [15:0] seq_id;
    reg [15:0] sample_counter;
    reg [3:0]  beat_index;

    wire [15:0] i0, q0, i1, q1;

    // IQ data generator
    assign i0 = sample_counter;
    assign q0 = ~i0;
    assign i1 = sample_counter + 16'd1;
    assign q1 = ~i1;

    // AXI-Stream control
    assign tvalid = busy;
    assign tkeep  = busy ? 8'hFF : 8'h00;
    assign tlast  = busy && (beat_index == 8);

    // Packet control
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            busy           <= 0;
            beat_index     <= 0;
            seq_id         <= 0;
            sample_counter <= 0;
        end
        else begin
            if (!busy) begin
                if (start) begin
                    busy       <= 1;
                    beat_index <= 0;
                end
            end
            else if (tready) begin

                if (beat_index != 0)
                    sample_counter <= sample_counter + 16'd2;

                if (beat_index == 8) begin
                    busy       <= 0;
                    beat_index <= 0;
                    seq_id     <= seq_id + 16'd1;
                end
                else begin
                    beat_index <= beat_index + 1'b1;
                end

            end
        end
    end

    // Packet data mapping
    always @(*) begin
        tdata = 64'd0;

        if (busy) begin
            if (beat_index == 0) begin

                // Common Header + PC_ID + SEQ_ID
                tdata = {
                    seq_id[7:0],
                    seq_id[15:8],
                    PC_ID[7:0],
                    PC_ID[15:8],
                    PAYLOAD_SIZE[7:0],
                    PAYLOAD_SIZE[15:8],
                    MESSAGE_TYPE,
                    REVISION
                };

            end
            else begin

                // IQ samples
                tdata = {
                    q1[7:0], q1[15:8],
                    i1[7:0], i1[15:8],
                    q0[7:0], q0[15:8],
                    i0[7:0], i0[15:8]
                };

            end
        end
    end

endmodule
