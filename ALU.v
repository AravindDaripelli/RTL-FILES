`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.08.2026 22:23:12
// Design Name: 
// Module Name: ALU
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


module ALU_8bit(
input [3:0]a,b,
input rst,
input [2:0]sel,
output reg [7:0]y
);
always@(*)begin
if(rst)
    begin
     y <= 8'b00000000;
     end
     else
        case(sel)
            3'b000:begin y=a+b; end
            3'b001:begin y=a-b; end
            3'b010:begin y=a*b; end
            3'b011:begin y=a%b; end
            3'b100:begin y=a/b; end
            3'b101:begin y=a<<1; end
            3'b110:begin y=a>>1; end
            3'b111:begin y=a^b; end
            default:y=a+b;
            endcase
            end
endmodule
