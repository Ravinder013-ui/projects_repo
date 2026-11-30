`timescale 1ns/1ps
`include "freq_div.sv"
module freq_div_tb;  
    reg clk;
    reg rst;
    wire out_clk;  

    freq_div FREQ_DIV_DUT (
        .i_clk(clk),
        .i_rst(rst),
        .o_clk());

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst = 0;
        # 4 rst = 1;
    end

    initial #500 $finish;
    

endmodule