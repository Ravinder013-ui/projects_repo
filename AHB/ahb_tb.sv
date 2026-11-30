`timescale 1ns/1ns
// `include "ahb_top.sv"

module ahb_tb;

    parameter ADDR_WIDTH = 16;
    parameter DATA_WIDTH = 32;

    // ext signals
    reg [ADDR_WIDTH-1:0] addr;
    reg [DATA_WIDTH-1:0] data;
    reg write, valid;
    reg [2:0] size, brust;
    reg [4:0] brust_len;
    
    // global signals
    reg tb_hclk, tb_hresetn;

    // master ready
    wire mready;

    // brust
    localparam SINGLE = 3'b000;
    localparam INCR   = 3'b001;
    localparam WRAP4  = 3'b010;
    localparam INCR4  = 3'b011;
    localparam WRAP8  = 3'b100;
    localparam INCR8  = 3'b101;
    localparam WRAP16 = 3'b110;
    localparam INCR16 = 3'b111;

    // size 
    localparam BYTE          = 3'b000;
    localparam HALFWORD      = 3'b001;
    localparam WORD          = 3'b010;
    localparam DOUBLE_WORD   = 3'b011;
    localparam WORD_LINE_4   = 3'b100;
    localparam WORD_LINE_8   = 3'b101;
    localparam WORD_LINE_16  = 3'b110;
    localparam WORD_LINE_32  = 3'b111;

    // WRITE/READ
    localparam WRITE = 1'b1;
    localparam READ  = 1'b0;

    // brust length
    localparam UNDEFINED    = 5'h0;
    localparam FOUR_BEAT    = 5'h4;
    localparam EIGHT_BEAT   = 5'h8;
    localparam SIXTEEN_BEAT = 5'h1F;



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
        .brust_len     (brust_len),
        .brust         (brust),
        .size          (size),
        // .strob         (strob),  

        // master ready
        .mready        (mready));
    
    task initialize();
        tb_hclk        = 0;
        tb_hresetn     = 0;
        valid          = 0;
        size           = 0;
        brust          = 0;
        brust_len      = 0;
        #10 tb_hresetn = 1;
        repeat(1) @ (posedge tb_hclk);
        ahb_tb.TOP.SLAVE.SRAM.mem[2] = 32'hAAAA_0000;
        ahb_tb.TOP.SLAVE.SRAM.mem[4] = 32'hDDDD_8888;

    endtask

    initial begin
        forever begin
            #5 tb_hclk = ~tb_hclk;
        end
    end
     
    initial begin
        $display($time,"TEST STARTED");
        initialize();
        valid = 1;
        // wait (mready == 1);
        // drive (16'h0001, 32'hAAAA_5555, WRITE, WORD, INCR, UNDEFINED);
        drive (16'h0038, 32'h0000_0002, WRITE, WORD, WRAP4, FOUR_BEAT);
        drive (16'h0002, 32'hCCCC_7777, WRITE, WORD, SINGLE, 4'h1);
        drive (16'h0003, 32'hCCCC_7777, WRITE, WORD, SINGLE, 4'h1);
        // drive (16'h0004, 32'hDDDD_8888, READ,  WORD, SINGLE, 4'h1);
        // drive (16'h0005, 32'hEEEE_9999, WRITE, WORD, SINGLE, 4'h1);
        // drive (16'h0006, 32'hFFFF_AAAA, WRITE, WORD, SINGLE, 4'h1);
        // drive (16'h0007, 32'h0000_BBBB, WRITE, WORD, SINGLE, 4'h1);
        valid = 0;
        #100 $finish;
    end

    // initial begin
    //     #100 $finish;
    // end

    task drive (

        // task port list
        input logic [ADDR_WIDTH-1:0] taddr, 
        input logic [DATA_WIDTH-1:0] tdata, 
        input logic twrite, 
        input [2:0] tsize, 
        input [2:0] tbrust, 
        input [3:0] tbrust_len);

        reg  [3:0] packet_size;


        wait (mready);
        case (tbrust)
            SINGLE : begin
                addr      = taddr;
                data      = tdata;
                write     = twrite; 
                size      = tsize;
                brust     = tbrust;
                brust_len = 1;
                @ (posedge tb_hclk);
                #1;
            end
            INCR : begin
                packet_size = 10;
                addr      = taddr;
                data      = tdata;
                write     = twrite; 
                size      = tsize;
                brust     = tbrust;
                brust_len = packet_size;
                $display("BRUST TYPE : INCR,  PACKET SIZE : %d", packet_size);
                while (packet_size != 0) begin
                    @ (posedge tb_hclk);
                    if (mready) begin
                        data = data + 32'h0000_1111;
                        packet_size--;
                    end
                    else begin
                        data = data;
                        packet_size = packet_size;
                    end
                end
            end

            INCR4, INCR8, INCR16,
            WRAP4, WRAP8, WRAP16 : begin
                addr      = taddr;
                data      = tdata;
                write     = twrite; 
                size      = tsize;
                brust     = tbrust;
                brust_len = tbrust_len;
                packet_size = tbrust_len;
                $display("BRUST TYPE : INCR,  PACKET SIZE : %d", packet_size);
                while (packet_size != 0) begin
                    @ (posedge tb_hclk);
                    if (mready) begin
                        data = data + 32'h0000_1111;
                        packet_size--;
                    end
                    else begin
                        data = data;
                        packet_size = packet_size;
                    end
                end
            end
        endcase 
    endtask //write 
endmodule

