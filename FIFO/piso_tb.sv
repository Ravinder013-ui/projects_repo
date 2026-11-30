`timescale 1ns/1ps
`include "piso.sv"
module tb_piso;

    // Parameters
    localparam WIDTH = 8;
    localparam SIZE  = 3;

    // DUT signals
    logic                   i_clk;
    logic                   i_rst;
    logic                   i_start;
    logic                   i_mode;
    logic                   i_load;
    logic [WIDTH*SIZE-1:0]  i_parallel_din;
    logic [WIDTH-1:0]       i_serial_din;

    wire  [WIDTH*SIZE-1:0]  o_parallel;
    wire  [WIDTH-1:0]       o_serial;

    // Clock generation : 100MHz
    always #5 i_clk = ~i_clk;

    // DUT
    piso #(
        .WIDTH(WIDTH),
        .SIZE (SIZE)
    ) dut (
        .i_clk          (i_clk),
        .i_rst          (i_rst),
        .i_start        (i_start),
        .i_mode         (i_mode),
        .i_load         (i_load),
        .i_parallel_din (i_parallel_din),
        .i_serial_din   (i_serial_din),
        .o_parallel     (o_parallel),
        .o_serial       (o_serial)
    );

    // -------------------------------
    // Tasks
    // -------------------------------
    task reset_dut;
        begin
            i_rst = 0;
            i_start = 0;
            i_load  = 0;
            i_mode  = 0;
            i_parallel_din = '0;
            i_serial_din   = '0;
            repeat (2) @(posedge i_clk);
            i_rst = 1;
        end
    endtask

    task load_parallel(input [WIDTH*SIZE-1:0] data);
        begin
            @(posedge i_clk);
            i_load = 1;
            i_parallel_din = data;
            @(posedge i_clk);
            i_load = 0;
        end
    endtask

    task shift(input logic mode, input [WIDTH-1:0] sdata);
        begin
            @(posedge i_clk);
            i_mode = mode;
            i_serial_din = sdata;
            i_start = 1;
            @(posedge i_clk);
            i_start = 0;
        end
    endtask

    // -------------------------------
    // Test Sequence
    // -------------------------------
    initial begin
        i_clk = 0;
        reset_dut();

        $display("---- TEST 1 : Parallel Load ----");
        load_parallel(24'hA1_B2_C3);
        #1;
        assert(o_parallel == 24'hA1_B2_C3)
            else $error("Parallel load failed!");

        $display("PASS: Parallel load OK");

        // -----------------------------
        // Parallel to Serial
        // -----------------------------
        $display("---- TEST 2 : Parallel -> Serial ----");
        shift(1'b1, 8'h00);
        $display("o_serial = %h", o_serial);

        shift(1'b1, 8'h11);
        shift(1'b1, 8'h22);
        shift(1'b1, 8'h33);

        $display("o_parallel after shifts = %h", o_parallel);

        // -----------------------------
        // Serial to Parallel
        // -----------------------------
        $display("---- TEST 3 : Serial -> Parallel ----");
        shift(1'b0, 8'h55);
        shift(1'b0, 8'h66);
        shift(1'b0, 8'h77);

        $display("o_parallel = %h", o_parallel);

        // -----------------------------
        // End Simulation
        // -----------------------------
        #20;
        $display("ALL TESTS COMPLETED");
        $finish;
    end

endmodule
