// uart_rx.sv
module uart_rx #(
    parameter int DATA_BITS = 8
) (
    input  logic                 i_clk,          // baud tick
    input  logic                 i_rst_n,
    input  logic                 i_uart_rx__rx,  // async input (idle high)
    output logic                 o_uart_rx__tx,  // unused
    output logic                 o_data_bits_rx_valid,
    output logic [DATA_BITS-1:0] o_data_bits_rx,
    output logic                 o_parity_error
);
    // 2-FF synchronizer
    logic rx_sync1, rx_sync2;
    always_ff @(posedge i_clk or negedge i_rst_n) begin
        if (!i_rst_n) begin
            rx_sync1 <= 1'b1;
            rx_sync2 <= 1'b1;
        end else begin
            rx_sync1 <= i_uart_rx__rx;
            rx_sync2 <= rx_sync1;
        end
    end
    wire rx = rx_sync2;

    typedef enum logic [1:0] { S_IDLE=2'b00, S_DATA=2'b01, S_PARITY=2'b10, S_STOP=2'b11 } state_e;
    state_e present_state, next_state;

    localparam int CNT_W = (DATA_BITS <= 1) ? 1 : $clog2(DATA_BITS);
    logic [CNT_W-1:0] bit_cnt;
    logic [DATA_BITS-1:0] rx_shift;
    logic                 parity_accum;

    logic data_valid_pulse;
    logic parity_err;

    always_ff @(posedge i_clk or negedge i_rst_n) begin
        if (!i_rst_n) present_state  <= S_IDLE;
        else present_state <= next_state;
    end
  

    always_comb begin
        next_state = present_state;
        bit_cnt          = '0;
        rx_shift         = '0;
        parity_accum     = 1'b0;
        data_valid_pulse = 1'b0;
        parity_err       = 1'b0;
        case (present_state)
            S_IDLE: begin
                bit_cnt      = '0;
                parity_accum = 1'b0;
                if (rx == 1'b0) next_state = S_DATA;    // start bit
            end 
            S_DATA: begin
                rx_shift[bit_cnt] = rx;           // LSB-first
                parity_accum      = parity_accum ^ rx;
                if (bit_cnt == DATA_BITS - 1) begin
                    bit_cnt <= '0;
                    next_state = S_PARITY;
                end
                else begin
                    bit_cnt <= bit_cnt + 1'b1;
                    next_state = S_DATA;
                end
            end  
            S_PARITY: begin
                parity_err <= (rx != parity_accum); // even parity
                next_state = S_STOP;
            end                        
            S_STOP: begin
                data_valid_pulse <= rx; // pulse only if stop bit high
                next_state = S_IDLE;
            end                          
            default: next_state = S_IDLE;
        endcase
    end

    assign o_data_bits_rx       = rx_shift;
    assign o_data_bits_rx_valid = data_valid_pulse;
    assign o_parity_error       = parity_err;
    assign o_uart_rx__tx        = 1'b1;
endmodule