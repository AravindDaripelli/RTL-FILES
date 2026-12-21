`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 10:50:21
// Design Name: 
// Module Name: Baud_Rate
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


module Baud_Rate(
input clk,rst,
output tx_en,
output rx_en
);
reg [12:0]tx_counter;
reg [8:0]rx_counter;
always@(posedge clk or posedge rst)begin
if(rst)begin
tx_counter<=13'd0;
end
else if(tx_counter==13'd5207)begin
tx_counter<=13'd0;
end
else begin
tx_counter<=tx_counter+1'b1;
end
end
always@(posedge clk or posedge rst)begin
if(rst)begin
rx_counter<=9'd0;
end
else if(rx_counter==9'd324)begin
rx_counter<=9'd0;
end
else begin
rx_counter<=rx_counter+1'b1;
end
end
assign tx_en=(tx_counter==13'd5207)?1'b1:1'b0;
assign rx_en=(rx_counter==9'd324)?1'b1:1'b0;
endmodule

