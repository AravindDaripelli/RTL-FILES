`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.08.2026 22:37:45
// Design Name: 
// Module Name: parameter_fifoo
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


module parameter_fifoo #(
parameter datawidth=4,
parameter addrwidth=4)
(input clk,rst,[(datawidth-1):0]din, input wr_enb,rd_enb,
output reg[(datawidth-1):0]dout);
reg[(datawidth-1):0] mem[0:(1<<addrwidth)-1];
reg [addrwidth:0] wr_ptr;
reg [addrwidth:0] rd_ptr;
integer i;
wire full,empty;
assign full=((wr_ptr[addrwidth]!=rd_ptr[addrwidth])&&(wr_ptr[addrwidth-1:0]==rd_ptr[addrwidth-1:0]));
assign empty=(wr_ptr==rd_ptr);
always@(posedge clk)begin
if(rst)
begin
    wr_ptr<=0;
    rd_ptr<=0;
    dout<=0;
for(i=0;i<(1<<addrwidth);i=i+1'b1)
mem[i]<=0;
end
else if((wr_enb==1)&&(!full))
begin
    mem[wr_ptr]<=din;
    wr_ptr<=wr_ptr+1'b1;
end
else if((rd_enb==1)&&(!empty))
begin
    dout<=mem[rd_ptr];
    rd_ptr<=rd_ptr+1'b1;
end
end

endmodule
