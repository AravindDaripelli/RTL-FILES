`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.10.2026 18:16:27
// Design Name: 
// Module Name: Transmiter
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



module Transmiter (
    input clk,
    input rst,
    input [7:0] data_in,
    input wr_enb,
    input tx_enb,
    output reg tx,
    output busy
);

    reg [1:0] state;
    reg [7:0] data;
    reg [2:0] index;

    parameter ideal_state = 2'b00;
    parameter start_state = 2'b01;
    parameter data_state  = 2'b10;
    parameter stop_state  = 2'b11;

    assign busy = (state != ideal_state);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            data  <= 8'd0;
            tx    <= 1'b1;
            state <= ideal_state;
            index <= 3'd0;
        end
        else begin
            case (state)

                // Idle state
                ideal_state: begin
                    tx <= 1'b1;

                    if (wr_enb) begin
                        data  <= data_in;
                        index <= 3'd0;
                        state <= start_state;
                    end
                    else begin
                        state <= ideal_state;
                    end
                end

                // Start bit
                start_state: begin
                    tx <= 1'b0;

                    if (tx_enb)
                        state <= data_state;
                    else
                        state <= start_state;
                end

                // Data bits (LSB first)
                data_state: begin
                    tx <= data[index];

                    if (tx_enb) begin
                        if (index == 3'd7) begin
                            state <= stop_state;
                        end
                        else begin
                            index <= index + 1'b1;
                            state <= data_state;
                        end
                    end
                end

                // Stop bit
                stop_state: begin
                    tx <= 1'b1;

                    if (tx_enb)
                        state <= ideal_state;
                    else
                        state <= stop_state;
                end

                default: begin
                    state <= ideal_state;
                    tx    <= 1'b1;
                    index <= 3'd0;
                end

            endcase
        end
    end

endmodule
//module Transmitter(
//    input clk,
//    input rst,
//    input wr_en,
//    input tx_en,
//    input [7:0] data_in,
//    output reg tx,
//    output busy,
//    output tx_start
//);
//    //==================================================
//    // State Encoding
//    //==================================================
//    parameter idle_state  = 2'b00;
//    parameter start_state = 2'b01;
//    parameter data_state  = 2'b10;
//    parameter stop_state  = 2'b11;
//    //==================================================
//    // Registers
//    //==================================================
//    reg [1:0] state;
//    reg [7:0] data;       // Temporary storage
//    reg [2:0] index;      // Data bit index
//    //==================================================
//    // Busy
//    //==================================================
//    assign busy = (state != idle_state);
//    //==================================================
//    // TX Start
//    // Restart TX baud counter when a new transmission starts
//    //==================================================
//    assign tx_start = (wr_en && !busy);
//    //==================================================
//    // Transmitter FSM + Data + Index + TX
//    //==================================================
//    always @(posedge clk or posedge rst) begin
//        if (rst) begin
//            state <= idle_state;
//            data  <= 8'd0;
//            index <= 3'd0;
//            tx    <= 1'b1;
//        end
//        else begin
//            case (state)
//                //==================================================
//                // IDLE STATE
//                // UART line remains HIGH
//                //==================================================
//                idle_state: begin
//                    tx <= 1'b1;
//                    if (wr_en) begin
//                        data  <= data_in;
//                        index <= 3'd0;
//                        state <= start_state;
//                    end
//                end
//                //==================================================
//                // START STATE
//                // Transmit START bit = 0
//                //==================================================
//                start_state: begin
//                    tx <= 1'b0;
//                    if (tx_en) begin
//                        state <= data_state;
//                    end
//                end
//                //==================================================
//                // DATA STATE
//                // Transmit 8 data bits, LSB first
//                //==================================================
//                data_state: begin
//                    tx <= data[index];
//                    if (tx_en) begin
//                        if (index == 3'd7) begin
//                            state <= stop_state;
//                        end
//                        else begin
//                            index <= index + 1'b1;
//                        end
//                    end
//                end
//                //==================================================
//                // STOP STATE
//                // Transmit STOP bit = 1
//                //==================================================
//                stop_state: begin
//                    tx <= 1'b1;
//                    if (tx_en) begin
//                        state <= idle_state;
//                    end
//                end
//                //==================================================
//                // DEFAULT
//                //==================================================
//                default: begin
//                    state <= idle_state;
//                    tx    <= 1'b1;
//                    index <= 3'd0;
//                end
//            endcase
//        end
//    end
//endmodule
