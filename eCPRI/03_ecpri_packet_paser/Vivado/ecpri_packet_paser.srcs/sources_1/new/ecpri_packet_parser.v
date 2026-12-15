`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 12/15/2026 09:17:16 AM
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
module ecpri_packet_parser (
    input               clk,
    input               rst_n,

    input       [63:0]  tdata,
    input       [7:0]   tkeep,
    input               tvalid,
    input               tlast,
    output wire         tready,

    input               iq_ready,
    output wire         iq_valid,

    output reg  [15:0]  pc_id,
    output reg  [15:0]  seq_id,

    output wire [15:0]  i0,
    output wire [15:0]  q0,
    output wire [15:0]  i1,
    output wire [15:0]  q1,

    output reg          packet_done,
    output reg  [31:0]  packet_count,
    output reg  [31:0]  packet_error_count
);

    localparam HEADER  = 2'd0;
    localparam PAYLOAD = 2'd1;
    localparam DROP    = 2'd2;

    reg [1:0] state;
    reg [3:0] beat_index;

    wire [3:0]  revision;
    wire [2:0]  reserved;
    wire        concatenation;
    wire [7:0]  message_type;
    wire [15:0] payload_size;

    wire header_ok;
    wire payload_ok;

    // Common Header extraction
    assign revision      = tdata[7:4];
    assign reserved      = tdata[3:1];
    assign concatenation = tdata[0];
    assign message_type  = tdata[15:8];
    assign payload_size  = {tdata[23:16], tdata[31:24]};

    // Header validation
    assign header_ok =
        (revision      == 4'd1)  &&
        (reserved      == 3'd0)  &&
        (concatenation == 1'b0)  &&
        (message_type  == 8'h00) &&
        (payload_size  == 16'd68) &&
        ({tdata[39:32], tdata[47:40]} == 16'h0001) &&
        (tkeep == 8'hFF) &&
        (!tlast);

    // Payload validation
    assign payload_ok =
        (tkeep == 8'hFF) &&
        (tlast == (beat_index == 8));

    // IQ data extraction
    assign i0 = {tdata[7:0],   tdata[15:8]};
    assign q0 = {tdata[23:16], tdata[31:24]};

    assign i1 = {tdata[39:32], tdata[47:40]};
    assign q1 = {tdata[55:48], tdata[63:56]};

    // AXI-Stream handshake
    assign iq_valid =
        (state == PAYLOAD) && tvalid && payload_ok;

    assign tready =
        (state != PAYLOAD) || !payload_ok || iq_ready;

    // Packet control
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state              <= HEADER;
            beat_index         <= 0;
            pc_id              <= 0;
            seq_id             <= 0;
            packet_done        <= 0;
            packet_count       <= 0;
            packet_error_count <= 0;
        end
        else begin
            packet_done <= 0;
            if (tvalid && tready) begin
                case (state)
                    HEADER: begin
                        if (header_ok) begin
                            pc_id <= {tdata[39:32],tdata[47:40]};
                            seq_id <= {tdata[55:48],tdata[63:56]};
                            beat_index <= 1;
                            state      <= PAYLOAD;
                        end
                        else begin
                            packet_error_count <= packet_error_count + 1'b1;
                            state <= tlast ? HEADER : DROP;
                        end
                    end

                    PAYLOAD: begin
                        if (!payload_ok) begin
                            packet_error_count <=packet_error_count + 1'b1;
                            beat_index <= 0;
                            state <= tlast ? HEADER : DROP;

                        end
                        else if (beat_index == 8) begin
                            beat_index   <= 0;
                            state        <= HEADER;
                            packet_done  <= 1;
                            packet_count <= packet_count + 1'b1;
                        end
                        else begin
                            beat_index <= beat_index + 1'b1;
                        end
                    end
                    DROP: begin
                        if (tlast) begin
                            beat_index <= 0;
                            state      <= HEADER;
                        end
                    end
                    default: begin
                        state      <= HEADER;
                        beat_index <= 0;
                    end

                endcase
            end
        end
    end

endmodule
