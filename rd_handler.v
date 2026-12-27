`timescale 1ns / 1ps


module rd_handler(
input clkr,rst,rd,
input [3:0] g_wr_ptr,
output empty,
output reg[3:0] rd_ptr,
output reg [3:0] g_rd_ptr
    );
    
    wire [3:0] rd_ptr_next, g_rd_ptr_next;   
    assign g_rd_ptr_next = {rd_ptr_next[3], rd_ptr_next[3]^rd_ptr_next[2],rd_ptr_next[2]^rd_ptr_next[1],rd_ptr_next[1]^ rd_ptr_next[0]};
    assign rd_ptr_next = (rd && !empty) ? rd_ptr + 1'b1 : rd_ptr;
    assign empty = (g_wr_ptr==g_rd_ptr)? 1:0;


always@(posedge clkr) begin
    if(rst) begin
        rd_ptr   <= 0;
        g_rd_ptr <= 0;
    end
    else begin
        rd_ptr   <= rd_ptr_next;
        g_rd_ptr <= g_rd_ptr_next;
    end
end    
    
endmodule
