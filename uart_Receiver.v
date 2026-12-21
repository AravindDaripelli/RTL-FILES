


module uart_Receiver(
input clk,rst,
input rx_en,
input rx,
output reg [7:0]data_out,
output reg data_valid
);
parameter idel_state=2'b00;
parameter start_state=2'b01;
parameter data_state=2'b10;
parameter stop_state=2'b11;

reg [1:0]state;
reg [2:0]index;
reg [7:0]data;
reg [3:0]sample_count;

always@(posedge clk or posedge rst)begin
if(rst)begin
data_out<=8'd0;
data_valid<=1'b0;
state<=idel_state;
index<=3'd0;
data<=8'd0;
sample_count<=4'd0;
end
else begin
data_valid <= 1'b0;
    case(state)
        //idel state
        idel_state:begin
            sample_count<=4'd0;
            index<=3'd0;
                if(rx==1'd0)
                state<=start_state;
                else
                state<=idel_state;
        end
        
        //start_state
        start_state:begin
        if(rx_en)begin
            if(sample_count==4'd7)begin
                sample_count<=4'd0;
                if(rx==1'd0)
                state<=data_state;
                else
                state<=idel_state;
            end
            else begin
            sample_count<=sample_count+1'b1;
            end
        end
        end
        
        //data state
        data_state:begin
        if(rx_en)begin
            if(sample_count==4'd15)begin
                sample_count<=4'd0;
                data[index]<=rx;
                if(index==3'd7)begin
                state<=stop_state;
                end
                else begin
                index<=index+1'd1;
                state<=data_state;
                end
             end
             else begin
            sample_count<=sample_count+1'b1;
            end
        end
        end
        //stop state
        stop_state:begin
        if(rx_en)begin
            if(sample_count==4'd15)begin
                sample_count<=4'd0;
                
                if(rx==1'b1)begin
                data_out<=data;
                data_valid<=1'b1;
                end
                state<=idel_state;
             end
             else begin
            sample_count<=sample_count+1'b1;
             end
        end
        end
        //default case
        default:begin
        data_out<=8'd0;
        sample_count<=4'd0;
        state<=idel_state;
        index<=3'd0;
        end
        endcase
end
end
endmodule
