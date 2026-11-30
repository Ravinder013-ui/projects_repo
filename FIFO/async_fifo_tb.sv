

`timescale 1ns/1ps
`include "async_fifo.sv"

module async_fifo_tb;

    // Testbench signals
    reg wr_clk;
    reg rd_clk;
    reg rstn;
    reg [7:0] data_in;
    reg wr_en;
    reg rd_en;
    wire [7:0] data_out;
    wire [3:0] o_wr_ptr;
    wire empty;
    wire full;

    // Instantiate the design under test (DUT)
    async_fifo ASYNC_FIFO (
        .rd_clk   (rd_clk),
        .wr_clk   (wr_clk),
        .rstn     (rstn),
        .data_in  (data_in),
        .wr_en    (wr_en),
        .rd_en    (rd_en),
        .empty    (empty),
        .full     (full),
        .o_wr_ptr (o_wr_ptr),
        .data_out (data_out)
    );

    // ==========================================================================
    // Clock Generation
    // ==========================================================================

    initial begin
        wr_clk = 0;
        forever begin
            #5 wr_clk = ~wr_clk; // 10 ns period
        end
    end

    initial begin
        rd_clk = 0;
        forever begin
            #8 rd_clk = ~rd_clk; // 16 ns period
        end
    end

    // ==========================================================================
    // Reset and Simulation Control
    // ==========================================================================

    initial begin
        // Initialize signals
        rstn    = 1'b0;
        wr_en   = 1'b0;
        rd_en   = 1'b0;
        data_in = 8'h00;

        $display("---------------------------------------------------------");
        $display("   Starting Asynchronous FIFO Testbench Simulation     ");
        $display("---------------------------------------------------------");
        $display("   WR_CLK Period = 10 ns | RD_CLK Period = 16 ns       ");
        $display("---------------------------------------------------------");
        
        // Assert reset for a few cycles
        #15 rstn = 1'b1;
        $display($time, "ns: Reset de-asserted. Start test.");
        
        #100;
        
        #600 $display($time, "ns: End of simulation. $finish.");
        $finish;
    end

    initial begin
        // Wait for reset to de-assert
        @(posedge rstn);
        
        // Write data into the FIFO until it becomes full
        repeat (17) begin // Try to write more than the FIFO can hold
            @(negedge wr_clk);
            if (!full) begin
                wr_en   = 1'b1;
                data_in = $random; // Use random data for better verification
                $display($time, "ns: WRITE: data=%h, full=%b", data_in, full);
            end else begin
                $display($time, "ns: WRITE: FIFO is FULL. De-asserting wr_en.");
                wr_en = 1'b0;
            end
            //@(negedge wr_clk); // Pulse wr_en for one cycle
            //wr_en = 1'b0;
        end
    end

    initial begin
        // Wait for reset to de-assert and some data to be written
        @(posedge rstn);
        #50; // Give the writer a head start
        
        // Read data from the FIFO until it becomes empty
        repeat (20) begin // Try to read more than the FIFO can hold
            @(negedge rd_clk);
            if (!empty) begin
                rd_en = 1'b1;
                $display($time, "ns: READ: data_out=%h, empty=%b", data_out, empty);
            end else begin
                $display($time, "ns: READ: FIFO is EMPTY. De-asserting rd_en.");
                rd_en = 1'b0;
            end
            //@(negedge rd_clk); // Pulse rd_en for one cycle
            //rd_en = 1'b0;
        end
    end

endmodule
