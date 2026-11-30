`timescale 1ns/1ps
`include "sync_fifo.sv"
module sync_fifo_tb;

    reg  [0:0] clk;
    reg  [0:0] rstn;
    reg  [7:0] data_in;
    reg  [0:0] rd_en;
    reg  [0:0] wr_en; // write -> 1/ read -> 0
    // reg  [0:0] write; // write -> 1/ read -> 0
    // reg  [0:0] enable; // write -> 1/ read -> 0
    // reg  [3:0] start_rd_ptr;
    // reg  [3:0] start_wr_ptr;
    wire [7:0] data_out;
    wire [3:0] o_wr_ptr;

    localparam WRITE_TRANSACTIONS = 15;
    localparam READ_TRANSACTIONS = 15;

    sync_fifo FIFO (
    .clk           (clk),
    .rstn          (rstn),
    .data_in       (data_in),
    .wr_en         (wr_en),
    // .write         (write),
    .rd_en         (rd_en), // write -> 1/ read -> 0
    // .enable         (enable), // write -> 1/ read -> 0
    .empty         (empty),
    .full          (full),
    .o_wr_ptr      (o_wr_ptr), 
    .data_out      (data_out));

    initial begin
        // clk            = 0;
        rstn           = 0;
        data_in        = 0;
        wr_en          = 0;
        // write          = 0;
        rd_en          = 0;
        // enable          = 0;
        // start_rd_ptr   = 0;
        // start_wr_ptr   = 0;
        // data_out       = 0;
    end
    initial begin
        clk = 0;
        forever begin
            #5 clk = ~clk;
        end
    end

    initial begin
        rstn = 0;
        $display ("  RESET ASSERTED  ");
        #3 rstn = 1;
        $display ("  RESET DE-ASSERTED  ");
    end

    initial begin
        // enable/disable write transaction
        // write = 1;
        wr_en = 1;
        // if (wr_en)begin
            repeat (WRITE_TRANSACTIONS) begin
                @(negedge clk); 
                data_in = data_in + 7;
                $display ($time,"DATA WRITE AT LOCATION %d : %d", o_wr_ptr,data_in);
            end
        // end
        // else begin
            repeat (2) @(negedge clk); 
            wr_en = 0;
            repeat (READ_TRANSACTIONS) begin
                rd_en = 1;
                // rd_en = 0;
                if (rd_en)
                    $display($time,"READ ENABLE ASSERTED : %d", rd_en);
                else 
                    $display($time,"READ ENABLE IS NOT ASSERTED : %d", rd_en);

                $display($time,"READING DATA : %d", data_out);

            end
        // end
    end

    initial begin
        #350 $finish;
    end 
        

endmodule
