`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 12/16/2026 10:24:41 AM
// Design Name: ethernet_decapsulation
// Module Name: ethernet_decapsulation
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
module ethernet_decapsulation #(
    parameter [47:0] DEST_MAC  = 48'h020000000002,
    parameter [15:0] ETHERTYPE = 16'hAEFE
)(
    input               clk,
    input               rst_n,
    // Slave AXI4-Stream
    input       [63:0]  s_tdata,
    input       [7:0]   s_tkeep,
    input               s_tvalid,
    input               s_tlast,
    output              s_tready,
    // Master AXI4-Stream
    output      [63:0]  m_tdata,
    output      [7:0]   m_tkeep,
    output              m_tvalid,
    output              m_tlast,
    input               m_tready,
    output reg  [31:0]  packet_count,
    output reg  [31:0]  error_count
);
    localparam HEADER_0 = 2'd0,
               HEADER_1 = 2'd1,
               PAYLOAD  = 2'd2,
               DROP     = 2'd3;
    reg [1:0] state, next_state;
    reg [15:0] prev_data;
    wire s_fire = s_tvalid && s_tready;
    //1. Sequential logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state        <= HEADER_0;
            prev_data    <= 0;
            packet_count <= 0;
            error_count  <= 0;
        end
        else begin
            state <= next_state;
            if (s_fire) begin
                prev_data <= s_tdata[63:48];
                //Count completed packets
                if (state == PAYLOAD && s_tlast)
                    packet_count <= packet_count + 1'b1;
                //Count invalid headers
                if ((state == HEADER_0 || state == HEADER_1) &&(next_state == DROP || s_tlast))
                    error_count <= error_count + 1'b1;
            end
        end
    end

    //2. Next state logic
    always @(*) begin
        next_state = state;

        if (s_fire) begin
            if (s_tlast)
                next_state = HEADER_0;

            else begin
                case (state)

                    HEADER_0: begin
                        if (s_tkeep == 8'hFF &&
                            {s_tdata[7:0],
                             s_tdata[15:8],
                             s_tdata[23:16],
                             s_tdata[31:24],
                             s_tdata[39:32],
                             s_tdata[47:40]} == DEST_MAC)
                            next_state = HEADER_1;
                        else
                            next_state = DROP;
                    end

                    HEADER_1: begin
                        if (s_tkeep == 8'hFF &&
                            {s_tdata[39:32],
                             s_tdata[47:40]} == ETHERTYPE)
                            next_state = PAYLOAD;
                        else
                            next_state = DROP;
                    end

                    PAYLOAD: begin
                        next_state = PAYLOAD;
                    end

                    DROP: begin
                        next_state = DROP;
                    end

                    default: next_state = HEADER_0;

                endcase
            end
        end
    end

    //3. Output logic
    assign s_tready = rst_n && (state != PAYLOAD || m_tready);
    assign m_tvalid = rst_n && (state == PAYLOAD) && s_tvalid;
    assign m_tdata  = {s_tdata[47:0], prev_data};
    assign m_tkeep  = m_tvalid ? {s_tkeep[5:0], 2'b11} : 8'h00;
    assign m_tlast  = m_tvalid && s_tlast;

endmodule