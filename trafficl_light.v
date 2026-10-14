`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.08.2026 21:08:21
// Design Name: 
// Module Name: trafficl_light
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


module trafficl_light(input clk,rst,output reg eg,ey,er,ng,ny,nr,wg,wy,wr,sg,sy,sr);
parameter eg_s0=3'b000,
          ey_s1=3'b001,
          ng_s2=3'b010,
          ny_s3=3'b011,
          wg_s4=3'b100,
          wy_s5=3'b101,
          sg_s6=3'b110,
          sy_s7=3'b111;
reg [2:0]ps,ns;
reg [3:0]count;
always@(posedge clk)
begin
    if(rst)
    begin
        ps<=eg_s0;
    end
            else
                ps<=ns;
    end
always@(posedge clk)
begin
    if(rst)
        count<=4'b0000;
    else begin
      case(ps)
      eg_s0:if(count==9)
            count<=0;
            else
            count<=count+1'b1;
            
       ey_s1:if(count==4)
            count<=0;
            else
            count<=count+1'b1;
       ng_s2:if(count==9)
            count<=0;
            else
            count<=count+1'b1; 
       ny_s3:if(count==4)
            count<=0;
            else
            count<=count+1'b1;     
       wg_s4:if(count==9)
            count<=0;
            else
            count<=count+1'b1;
       wy_s5:if(count==4)
            count<=0;
            else
            count<=count+1'b1;
       sg_s6:if(count==9)
            count<=0;
            else
            count<=count+1'b1; 
       sy_s7:if(count==4)
            count<=0;
            else
            count<=count+1'b1;
        default:count<=4'b0000;
        endcase
        end           
 end          
 always@(*)
 begin
 case(ps)
    eg_s0:if(count==9)
            ns=ey_s1;
            else
            ns=eg_s0;
    ey_s1:if(count==4)
            ns=ng_s2;
            else
            ns=ey_s1;        
    ng_s2:if(count==9)
            ns=ny_s3;
            else
            ns=ng_s2;         
    ny_s3:if(count==4)
            ns=wg_s4;
            else
            ns=ny_s3;
    wg_s4:if(count==9)
            ns=wy_s5;
            else
            ns=wg_s4;
    wy_s5:if(count==4)
            ns=sg_s6;
            else
            ns=wy_s5;        
    sg_s6:if(count==9)
            ns=sy_s7;
            else
            ns=sg_s6;         
    sy_s7:if(count==4)
            ns=eg_s0;
            else
            ns=sy_s7;  
            default:ns=eg_s0;              
    endcase
end
always@(*)
begin
  case(ps)
   eg_s0:
   begin
    eg=1;ey=0;er=0;
    ng=0;ny=0;nr=1;
    wg=0;wy=0;wr=1;
    sg=0;sy=0;sr=1;
   end
   
   ey_s1:
   begin
    eg=0;ey=1;er=0;
    ng=0;ny=1;nr=0;
    wg=0;wy=0;wr=1;
    sg=0;sy=0;sr=1;
   end
    
   ng_s2:
   begin
    eg=0;ey=0;er=1;
    ng=1;ny=0;nr=0;
    wg=0;wy=0;wr=1;
    sg=0;sy=0;sr=1;
   end
    
   ny_s3:
   begin
    eg=0;ey=0;er=1;
    ng=0;ny=1;nr=0;
    wg=0;wy=1;wr=0;
    sg=0;sy=0;sr=1;
   end
    
    wg_s4:
   begin
    eg=0;ey=0;er=1;
    ng=0;ny=0;nr=1;
    wg=1;wy=0;wr=0;
    sg=0;sy=0;sr=1;
   end
    
   wy_s5:
   begin
    eg=0;ey=0;er=1;
    ng=0;ny=0;nr=1;
    wg=0;wy=1;wr=0;
    sg=0;sy=1;sr=0;
    end
    
    sg_s6:
   begin
    eg=0;ey=0;er=1;
    ng=0;ny=0;nr=1;
    wg=0;wy=0;wr=1;
    sg=1;sy=0;sr=0;
   end     
    sy_s7:
   begin
    eg=0;ey=0;er=1;
    ng=0;ny=0;nr=1;
    wg=0;wy=0;wr=1;
    sg=0;sy=1;sr=0;
    end
    default:
    begin
    eg=0;ey=0;er=0;
    ng=0;ny=0;nr=0;
    wg=0;wy=0;wr=0;
    sg=0;sy=0;sr=0;
    end
    endcase
    end   
endmodule






//case(ps)
//    eg_s0:begin
//        {nr,ny,ng,er,ey,eg,sr,sy,sg,wr,wy,wg}=12'b100001100100;
//       end
                
//    ey_s1:begin
//        {nr,ny,ng,er,ey,eg,sr,sy,sg,wr,wy,wg}=12'b100010100100;
//       end
//    ng_s2:begin
//        {nr,ny,ng,er,ey,eg,sr,sy,sg,wr,wy,wg}=12'b001100100100;
//        end
//    ny_s3:
//        {nr,ny,ng,er,ey,eg,sr,sy,sg,wr,wy,wg}=12'b010100100100;                     
//    wg_s4:begin
//        {nr,ny,ng,er,ey,eg,sr,sy,sg,wr,wy,wg}=12'b100100100001;
//       end 
//    wy_s5:begin
//        {nr,ny,ng,er,ey,eg,sr,sy,sg,wr,wy,wg}=12'b100100100010;
//       end 
//    sg_s6:begin
//        {nr,ny,ng,er,ey,eg,sr,sy,sg,wr,wy,wg}=12'b100100001100;
//       end
//    sy_s7:begin
//        {nr,ny,ng,er,ey,eg,sr,sy,sg,wr,wy,wg}=12'b100100010100;
//       end
//    default:begin
//        {nr,ny,ng,er,ey,eg,sr,sy,sg,wr,wy,wg}=12'b000000000000;
//            end
//        endcase
//    end                                                     
//endmodule
