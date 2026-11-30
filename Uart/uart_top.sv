`include "uart_tx.sv"
`include "uart_rx.sv"
`include "baud_gen.sv"


module uart_top #(
    parameter DATA_BITS = 8,
    parameter SYS_CLK_HZ = 50_000_000,
    parameter BAUD = 115_200
)(
    input  logic i_clk, i_rst_n, i_grant,
    input  logic [DATA_BITS-1:0] i_data_bits_tx,
    output logic [DATA_BITS-1:0] o_data_bits_rx,
    output logic o_rx_valid, o_rx_parity_err, o_baud_tick,
    output logic o_tx_req, o_tx_done);
    
    logic w_uart_tx_to_rx, w_uart_rx_to_tx;
   // DUTs
    uart_tx #(.DATA_BITS(DATA_BITS)) UART_TX (
        .i_clk           (o_baud_tick),
        .i_rst_n         (i_rst_n),
        .i_data_bits_tx  (i_data_bits_tx),
        .i_grant         (i_grant),
        .i_uart_tx__rx   (w_uart_rx_to_tx),
        .o_request       (o_tx_req),
        .o_done          (o_tx_done),
        .o_uart_tx__tx   (w_uart_tx_to_rx)
    );

    uart_rx #(.DATA_BITS(DATA_BITS)) UART_RX (
        .i_clk                 (o_baud_tick),
        .i_rst_n               (i_rst_n),
        .i_uart_rx__rx         (w_uart_tx_to_rx),
        .o_uart_rx__tx         (w_uart_rx_to_tx), // unused
        .o_data_bits_rx_valid  (o_rx_valid),
        .o_data_bits_rx        (o_data_bits_rx),
        .o_parity_error        (o_rx_parity_err)
    );

    baud_gen # (.SYS_CLK_HZ(SYS_CLK_HZ),
                .BAUD(BAUD)) BAUD_GEN (
        .clk        (i_clk),       // fast system clock
        .rst_n      (i_rst_n),
        .baud_tick  (o_baud_tick));  // 1-cycle pulse, 1 tick per UART bit

endmodule