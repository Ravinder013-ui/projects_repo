// tb_uart_auto.sv
`timescale 1ns/1ps
`include "uart_top.sv"

module uart_tb;
    // Parameters
    localparam int DATA_BITS   = 8;
    localparam int SYS_CLK_HZ  = 50_000_000;
    localparam int BAUD        = 115_200;
    localparam int NUM_FRAMES  = 200;  // (unused here, kept for future extension)

    // System clock and reset
    logic sys_clk;
    logic rst_n;

    initial begin
        sys_clk = 1'b0;
        forever #10ns sys_clk = ~sys_clk; // 50 MHz
    end

    initial begin
        rst_n = 1'b0;
        repeat (10) @(posedge sys_clk);
        rst_n = 1'b1;
    end

    // TX/RX interface signals
    logic [DATA_BITS-1:0] tx_data;
    logic                 tx_req, tx_done, tx_grant, baud_tick;

    logic                 rx_valid;
    logic [DATA_BITS-1:0] rx_data;
    logic                 rx_parity_err;

    // (Optional) scoreboard counters (not used in this simple TB)
    int sent_count, recv_count, error_count;

    // Top-level DUT (contains baud_gen + TX + RX)
    uart_top #(
        .DATA_BITS (DATA_BITS),
        .SYS_CLK_HZ(SYS_CLK_HZ),
        .BAUD      (BAUD)
    ) UART_TOP (
        .i_clk            (sys_clk),
        .i_rst_n          (rst_n),
        .i_grant          (tx_grant),
        .i_data_bits_tx   (tx_data),
        .o_data_bits_rx   (rx_data),
        .o_rx_valid       (rx_valid),
        .o_rx_parity_err  (rx_parity_err),
        .o_tx_req         (tx_req),
        .o_baud_tick      (baud_tick),
        .o_tx_done        (tx_done)
    );

    // ===============================
    // Stimulus (single-byte sanity check)
    // ===============================
    initial begin
        // Wait for reset release
        @(posedge rst_n);

        // Byte to send
        tx_data   = 8'hA5;
        tx_grant  = 1'b0;

        // Wait for TX request (idle/ready)
        wait (tx_req == 1);

        // Start transmission (grant for one baud tick)
        @(posedge baud_tick);
        tx_grant = 1'b1;
        @(posedge baud_tick);
        tx_grant = 1'b0;

        // Wait for RX valid
        wait (rx_valid);

        // Print results
        $display("TX Sent      : 0x%0h", tx_data);
        $display("RX Received  : 0x%0h", rx_data);
        $display("Parity Error : %0b", rx_parity_err);

        if (rx_data == tx_data && rx_parity_err == 0)
            $display("UART TEST PASS");
        else
            $display("UART TEST FAIL");

        $finish;
    end

endmodule