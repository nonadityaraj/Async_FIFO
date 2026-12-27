`timescale 1ns / 1ps


module fifo(
input clkr,clkw,wr,rd,full,empty,
input [3:0] rd_ptr,wr_ptr,
input [7:0] data_in,
output reg[7:0] data_out
    );
    
    reg [7:0] mem[7:0];
    
    always @(posedge clkw) begin
        if(wr)begin
            if (!full) 
                mem[wr_ptr[2:0]]<= data_in;
            end
        end
        
    always @(posedge clkr) begin
        if(rd && !empty) 
            data_out<= mem[rd_ptr[2:0]];
        end
        
                     
endmodule