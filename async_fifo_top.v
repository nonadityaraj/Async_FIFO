`timescale 1ns / 1ps
module async_fifo_top(
    input clkw,clkr,rst,wr,rd,
    input [7:0] data_in,
    output full,empty,
    output [7:0] data_out
    );
    
    wire [3:0] rd_ptr,wr_ptr;
    wire [3:0] g_rd_ptr,g_wr_ptr;
    wire [3:0] g_rd_ptr_sync,g_wr_ptr_sync;


    synchroniser m4(clkw,rst,g_rd_ptr,g_rd_ptr_sync);
    synchroniser m5(clkr,rst,g_wr_ptr,g_wr_ptr_sync);

    fifo m1(clkr,clkw,wr,rd,full,empty,rd_ptr,wr_ptr,data_in,data_out);
    wr_handler m2(clkw,rst,wr,g_rd_ptr_sync,full,wr_ptr,g_wr_ptr);
    rd_handler m3(clkr,rst,rd,g_wr_ptr_sync,empty,rd_ptr,g_rd_ptr);
    
endmodule
