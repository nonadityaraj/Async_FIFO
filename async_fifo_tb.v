`timescale 1ns / 1ps

module async_fifo_tb;

reg clkw,clkr,rst,wr,rd;
reg [7:0] data_in;
wire full,empty;
wire [7:0] data_out;

async_fifo_top DUT(clkw,clkr,rst,wr,rd,data_in,full,empty,data_out);

initial begin
    clkw = 0;
    clkr = 0;
    rst = 1;
    wr = 0;
    rd = 0;
    data_in = 0;
end

always #5  clkw = ~clkw;    
always #10 clkr = ~clkr;    

initial begin
    
    #40 rst = 0; rd = 1;
    #40 rd = 0;

    
    wr = 1; data_in = 8'h11;
    #10 data_in = 8'h22;
    #10 data_in = 8'h33;
    #10 data_in = 8'h44;
    #10 data_in = 8'h55;
    #10 data_in = 8'h66;
    #10 data_in = 8'h77;
    #10 data_in = 8'h88;

   
    #10 data_in = 8'h99;
    #10 wr = 0;

    
    #30 rd = 1;
    #200 rd = 0;

    
    wr = 1; data_in = 8'hA1;
    #10 data_in = 8'hA2;
    #10 data_in = 8'hA3;
    #10 wr = 0;

    #10 wr = 1; rd = 1; data_in = 8'hB1;
    #10 data_in = 8'hB2;
    #10 data_in = 8'hB3;

    #10 wr = 0;
    #130 rd = 0;

    #40 $finish;
end

endmodule