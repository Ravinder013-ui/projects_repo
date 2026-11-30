// uart_tx.sv
module uart_tx #(
    parameter int DATA_BITS = 8
) (
    input  logic                 i_clk,          // baud tick (1 tick per bit)
    input  logic                 i_rst_n,
    input  logic [DATA_BITS-1:0] i_data_bits_tx,
    input  logic                 i_grant,        // pulse high when o_request=1 to start
    input  logic                 i_uart_tx__rx,  // unused
    output logic                 o_request,      // high when idle, ready to accept byte
    output logic                 o_done,         // pulse when frame done
    output logic                 o_uart_tx__tx   // serial line (idle high)
);
    localparam int FRAME_BITS = DATA_BITS + 3; // start + data + parity + stop
    localparam int CNT_W      = (FRAME_BITS <= 1) ? 1 : $clog2(FRAME_BITS);

    logic [FRAME_BITS-1:0] shreg;
    logic [CNT_W-1:0]      bit_cnt;
    logic                  busy;
    logic                  tx_line;

    wire parity_even = ^i_data_bits_tx; // even parity

    assign o_request     = ~busy;
    assign o_uart_tx__tx = tx_line;

    always_ff @(posedge i_clk or negedge i_rst_n) begin
        if (!i_rst_n) begin
            busy    <= 1'b0;
            bit_cnt <= '0;
            shreg   <= '0;
            tx_line <= 1'b1;
            o_done  <= 1'b0;
        end else begin
            o_done <= 1'b0;

            if (!busy) begin
                if (i_grant) begin
                    shreg   <= {1'b1, parity_even, i_data_bits_tx, 1'b0};
                    bit_cnt <= FRAME_BITS - 1;
                    busy    <= 1'b1;
                    tx_line <= 1'b0; // start bit
                end else begin
                    tx_line <= 1'b1; // idle high
                end
            end else begin
                tx_line <= shreg[1];
                shreg   <= {1'b1, shreg[FRAME_BITS-1:1]};
                if (bit_cnt == 0) begin
                    busy    <= 1'b0;
                    o_done  <= 1'b1;
                    tx_line <= 1'b1;
                end
                bit_cnt <= bit_cnt - 1'b1;
            end
        end
    end
endmodule