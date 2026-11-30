`timescale 1ns/1ns
`include "ahb_top.sv"

module ahb_tb;

    parameter ADDR_WIDTH = 16;
    parameter DATA_WIDTH = 32;

    // ext signals
    reg [ADDR_WIDTH-1:0] addr;
    reg [DATA_WIDTH-1:0] data;
    reg write, valid;
    
    // global signals
    reg tb_hclk, tb_hresetn;

    // slave signals through mux
    // reg [DATA_WIDTH-1:0]tb_hrdata;
    // reg tb_hreadtout;
    
    // master signals
    // wire  [ADDR_WIDTH-1:0 ]tb_haddr;
    // wire  [2:0]tb_hsize;
    // wire  [1:0]tb_htrans;
    // wire  [DATA_WIDTH-1:0]tb_hwdata;
    // wire  [DATA_WIDTH/8-1:0] tb_hwstrb;
    // wire  tb_hwrite, tb_hsel1;
    wire mready;

    ahb_top # (

        .ADDR_WIDTH   (ADDR_WIDTH),
        .DATA_WIDTH   (DATA_WIDTH))

    TOP ( 

        // global signals
        .i_hclk       (tb_hclk),
        .i_hresetn    (tb_hresetn),

        // ext signals
        .addr          (addr),
        .data          (data),
        .write         (write),
        .valid         (valid),
        .mready        (mready));
    
    task initialize();
        tb_hclk = 0;
        tb_hresetn = 0;
        valid = 0;
        // tb_hreadtout = 0;
        #10 tb_hresetn = 1;
        repeat(1) @ (posedge tb_hclk);
        // tb_hreadtout = 1;
        ahb_tb.TOP.SLAVE.SRAM.mem[2] = 'hAAAA_0000;

    endtask

    initial begin
        forever begin
            #5 tb_hclk = ~tb_hclk;
        end
    end
     
    initial begin
        initialize();
        valid = 1;
        wait (mready == 1);
        drive (16'h0001 /* logic[15:0] */, 32'hAAAA_5555 /* logic[31:0] */, 1);
        @ (posedge tb_hclk);
        #1;
        wait (mready == 1);
        drive (16'h0002 /* logic[15:0] */, 32'h0000_0001 /* logic[31:0] */, 0);
        @ (posedge tb_hclk);
        #1;
        wait (mready == 1);
        drive (16'h0003 /* logic[15:0] */, 32'h5555_6666 /* logic[31:0] */, 1);
        @ (posedge tb_hclk);
        #1;
        wait (mready == 1);
        drive (16'h0004 /* logic[15:0] */, 32'h7777_8888 /* logic[31:0] */, 1);
        @ (posedge tb_hclk);
        #1;
        wait (mready == 1);
        drive (16'h0005 /* logic[15:0] */, 32'h9999_1111 /* logic[31:0] */, 1);
        @ (posedge tb_hclk);
        
        drive (16'h0000 /* logic[15:0] */, 32'h0000_0000 /* logic[31:0] */, 0);
        valid = 0;
        #100 $finish;
    end

    task drive (
        input logic [ADDR_WIDTH-1:0] taddr, 
        input logic [DATA_WIDTH-1:0] tdata, 
        input logic twrite);
        
        if (twrite) 
            $display ("WRITE OPERATION");
        else
            $display ("READ OPERATION");

        addr = taddr;
        data = tdata;
        write = twrite; 
        $display ($time, "ADDRESS : %h", addr);
        $display ($time, "DATA    : %h", data);
        if (twrite) 
            $display ("WRITE   : %h", write);
        else
            $display ("READ   : %h", ~write);
        // @ (posedge tb_hclk);
            


    endtask //write 
endmodule

