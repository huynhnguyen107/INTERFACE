`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: nvhuynh107@gmail.com
// Engineer: Van-Huynh Nguyen
// 
// Create Date: 12/15/2026 10:49:48 AM
// Design Name: ethernet_encapsulation
// Module Name: ethernet_encapsulation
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

module ethernet_encapsulation (
    input               clk,
    input               rst_n,

    //Slave AXI-Stream
    input       [63:0]  s_tdata,
    input       [7:0]   s_tkeep,
    input               s_tvalid,
    input               s_tlast,
    output reg          s_tready,

    //Master AXI-Stream
    output reg  [63:0]  m_tdata,
    output reg  [7:0]   m_tkeep,
    output reg          m_tvalid,
    output reg          m_tlast,
    input               m_tready
);

    //Ethernet configuration
    localparam [47:0] DST_MAC  = 48'h020000000002;
    localparam [47:0] SRC_MAC  = 48'h020000000001;
    localparam [15:0] ETH_TYPE = 16'hAEFE;
    //States
    localparam [1:0] HEADER_0 = 2'd0;
    localparam [1:0] HEADER_1 = 2'd1;
    localparam [1:0] PAYLOAD  = 2'd2;
    localparam [1:0] TAIL     = 2'd3;
    reg [1:0] state;
    reg [1:0] next_state;
    reg [47:0] prev_data;
	//handsakings
    wire s_fire;
    wire m_fire;
    assign s_fire = s_tvalid && s_tready;
    assign m_fire = m_tvalid && m_tready;

    //==================================================
    // Sequential logic
    //==================================================
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state     <= HEADER_0;
            prev_data <= 48'd0;
        end
        else begin
            state <= next_state;

            if ((state == HEADER_1 || state == PAYLOAD) && s_fire) begin
                prev_data <= s_tdata[63:16];
            end
        end
    end
    // Next state logic
    always @(*) begin
        case (state)
            HEADER_0: begin
                if (m_fire)
                    next_state = HEADER_1;
				else 
					next_state = HEADER_0;
            end
            HEADER_1: begin
                if (s_fire) begin
                    if (s_tlast)
                        next_state = TAIL;
                    else
                        next_state = PAYLOAD;
                end
            end
            PAYLOAD: begin
                if (s_fire && s_tlast)
                    next_state = TAIL;
				else
					next_state = PAYLOAD;
            end
            TAIL: begin
                if (m_fire)
                    next_state = HEADER_0;
				else
					next_state = TAIL;
            end
            default: begin
                next_state = HEADER_0;
            end
        endcase
    end
    // Output logic
    always @(*) begin
        s_tready = 0;
        m_tdata  = 64'd0;
        m_tkeep  = 8'd0;
        m_tvalid = 0;
        m_tlast  = 0;
        case (state)
            HEADER_0: begin
                //Destination MAC + first 2 bytes SRC MAC
                m_tdata = {
                    SRC_MAC[39:32],
                    SRC_MAC[47:40],
                    DST_MAC[7:0],
                    DST_MAC[15:8],
                    DST_MAC[23:16],
                    DST_MAC[31:24],
                    DST_MAC[39:32],
                    DST_MAC[47:40]
                };
                m_tkeep  = 8'hFF;
                m_tvalid = s_tvalid;
                s_tready = 0;//**************************************************//
            end
            HEADER_1: begin
                //Remaining SRC MAC + EtherType + eCPRI
                m_tdata = {
                    s_tdata[15:0],
                    ETH_TYPE[7:0],
                    ETH_TYPE[15:8],
                    SRC_MAC[7:0],
                    SRC_MAC[15:8],
                    SRC_MAC[23:16],
                    SRC_MAC[31:24]
                };
                m_tkeep  = 8'hFF;
                m_tvalid = s_tvalid;
                s_tready = m_tready;
            end
            PAYLOAD: begin
                //Previous 48 bits + current 16 bits
                m_tdata = {
                    s_tdata[15:0],
                    prev_data
                };
                m_tkeep  = 8'hFF;
                m_tvalid = s_tvalid;
                s_tready = m_tready;
            end
            TAIL: begin
                //Remaining 6 bytes
                m_tdata = {
                    16'd0,
                    prev_data
                };
                m_tkeep  = 8'h3F;
                m_tvalid = 1;
                m_tlast  = 1;
                s_tready = 0;//**************************************************//
            end
            default: begin
                s_tready = 0;
                m_tdata  = 0;
                m_tkeep  = 0;
                m_tvalid = 0;
                m_tlast  = 0;
            end
        endcase
    end

endmodule
