`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 19:12:10
// Design Name: 
// Module Name: top_uart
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


module top_uart(
input clk,rst,
input wr_en,
input rx,
input [7:0]data_in,
output tx,
output busy,
output [7:0]data_out,
output data_valid
);
wire tx_en;
wire rx_en;
//baudrate instansation
Baud_Rate dut(.clk(clk),.rst(rst),.tx_en(tx_en),.rx_en(rx_en));
//transmiter instansation
TRANSMITER t1(.clk(clk),.rst(rst),.data_in(data_in),.wr_en(wr_en),.tx_en(tx_en),.tx(tx),.busy(busy));
//receiver instansation
uart_Receiver r1(.clk(clk),.rst(rst),.rx(rx),.rx_en(rx_en),.data_out(data_out),.data_valid(data_valid));
endmodule
