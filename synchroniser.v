`timescale 1ns / 1ps

module synchroniser(
    input clk,rst,
    input [3:0] in,
    output reg [3:0] out
    );
    
    reg [3:0] temp;
    always@(posedge clk) begin
        if(rst) begin   
            out<=0;
            temp<=0;
         end
         else begin
            temp<= in;
            out<= temp;
           end
           end
           
endmodule
