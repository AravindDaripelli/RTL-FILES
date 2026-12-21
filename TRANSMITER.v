`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 10:55:46
// Design Name: 
// Module Name: TRANSMITER
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module TRANSMITER(
    input clk,
    input rst,
    input tx_en,
    input wr_en,
    input [7:0] data_in,
    output reg tx,
    output busy
);

parameter idel_state  = 2'b00;
parameter start_state = 2'b01;
parameter data_state  = 2'b10;
parameter stop_state  = 2'b11;

reg [1:0] state;
reg [2:0] index;
reg [7:0] data;
reg start_started;

assign busy = (state != idel_state);

always @(posedge clk or posedge rst) begin

    if (rst) begin
        tx <= 1'b1;
        state <= idel_state;
        index <= 3'd0;
        data <= 8'd0;
        start_started <= 1'b0;
    end

    else begin

        case(state)

            idel_state: begin
                tx <= 1'b1;

                if (wr_en) begin
                    data <= data_in;
                    index <= 3'd0;
                    start_started <= 1'b0;
                    state <= start_state;
                end
            end

            start_state: begin

                if (tx_en) begin

                    if (start_started == 1'b0) begin
                        tx <= 1'b0;
                        start_started <= 1'b1;
                    end

                    else begin
                        tx <= data[0];
                        index <= 3'd1;
                        state <= data_state;
                    end

                end

            end

            data_state: begin

                if (tx_en) begin
                    tx <= data[index];

                    if (index == 3'd7) begin
                        state <= stop_state;
                    end
                    else begin
                        index <= index + 1'b1;
                    end

                end

            end

            stop_state: begin

                if (tx_en) begin
                    tx <= 1'b1;
                    state <= idel_state;
                    index <= 3'd0;
                end

            end

            default: begin
                tx <= 1'b1;
                state <= idel_state;
                index <= 3'd0;
                start_started <= 1'b0;
            end

        endcase

    end

end

endmodule