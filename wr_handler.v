`timescale 1ns / 1ps


module wr_handler(
input clkw,rst,wr,
input [3:0] g_rd_ptr,
output full,
output reg[3:0] wr_ptr,
output reg [3:0] g_wr_ptr
    );
    
    wire [3:0] wr_ptr_next, g_wr_ptr_next;
    assign wr_ptr_next = (wr && !full) ? wr_ptr + 1'b1 : wr_ptr;
    assign g_wr_ptr_next = {wr_ptr_next[3],
                        wr_ptr_next[3]^wr_ptr_next[2],
                        wr_ptr_next[2]^wr_ptr_next[1],
                        wr_ptr_next[1]^wr_ptr_next[0]};
    assign full = (g_wr_ptr[1:0]== g_rd_ptr[1:0] && g_wr_ptr[3:2]== ~g_rd_ptr[3:2])? 1:0;
    
always@(posedge clkw) begin
    if(rst) begin
        wr_ptr   <= 0;
        g_wr_ptr <= 0;
    end
    else begin
        wr_ptr   <= wr_ptr_next;
        g_wr_ptr <= g_wr_ptr_next;
    end
end    
            
    
    
    
endmodule
