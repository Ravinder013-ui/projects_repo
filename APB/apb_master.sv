`define ADDR_WIDTH 32
`define DATA_WIDTH 32       // can be - 8,16 or 32
`define USER_REQ_WIDTH 128  // max value - 128
`define USER_RESP_WIDTH 16  // max value - 16
`define USER_DATA_WIDTH `DATA_WIDTH/2

module apb_master (
    input                     i_p_clk,
    input                     i_p_resetn,
    input                     i_p_ready,
    input  [`DATA_WIDTH-1:0]  i_p_rdata,
    input                     i_p_slverr,
    input                     i_p_wakeup,
    input  [`USER_DATA_WIDTH-1:0] i_p_ruser,
    input  [`USER_RESP_WIDTH-1:0] i_p_buser,

    output reg [`ADDR_WIDTH-1:0] o_p_addr,
    output reg [2:0]              o_p_prot,
    output reg                    o_p_selx,
    output reg                    o_p_enable,
    output reg                    o_p_write,
    output reg [`DATA_WIDTH-1:0]  o_p_wdata,
    output reg [`DATA_WIDTH/8-1:0] o_p_strb,
    output reg [`USER_REQ_WIDTH-1:0] o_p_auser,
    output reg [`USER_DATA_WIDTH-1:0] o_p_wuser,

    input                        transfer_req
);

    typedef enum logic [1:0] {IDLE=2'b00, SETUP=2'b01, ACCESS=2'b10} state_t;
    state_t state, next_state;

    reg [3:0] data_count;
    reg [(`ADDR_WIDTH/2)-1:0] r_write_addr;
    reg [(`ADDR_WIDTH/2)-1:0] r_read_addr;
    reg [`DATA_WIDTH-1:0] r_write_data;
    reg r_write;

    always_ff @(posedge i_p_clk or negedge i_p_resetn) begin
        if (!i_p_resetn)
            state <= IDLE;
        else
            state <= next_state;
    end

    always_comb begin
        // Default outputs
        o_p_selx   = 0;
        o_p_enable = 0;
        o_p_write  = 0;
        o_p_addr   = {r_read_addr,r_write_addr};
        o_p_wdata  = r_write_data;
        o_p_strb   = 4'b1111;
        o_p_prot   = 3'b000;
        o_p_auser  = '0;
        o_p_wuser  = '0;

        next_state = state;

        case (state)
            IDLE: begin
                if (transfer_req)
                    next_state = SETUP;
            end

            SETUP: begin
                o_p_selx   = 1;
                //o_p_enable = 1;
                o_p_write  = r_write;
                next_state = ACCESS;
            end

            ACCESS: begin
                o_p_selx   = 1;
                o_p_enable = 1;
                o_p_write  = r_write;
                if (i_p_ready) begin
                    next_state = transfer_req ? SETUP : IDLE;
                end
            end
        endcase
    end

    always_ff @(posedge i_p_clk or negedge i_p_resetn) begin
        if (!i_p_resetn) begin
            data_count     <= 0;
            r_write_data   <= 32'hFFFF_FFFF;
            r_write_addr   <= 16'h1000_0000;
            r_read_addr   <= 16'h1000_0000;
            r_write        <= 1'b1;
        end else begin
            if (transfer_req && i_p_ready && state == ACCESS) begin
                data_count   <= data_count + 1;
                if (r_write) begin
                    r_write_data <= r_write_data + 32'h1001;
                    r_write_addr <= r_write_addr + 1;
                    if (data_count == 4'hF)
                        r_write <= ~r_write;  // Toggle write/read after F ops
                end
                else begin
                    r_write_data <= r_write_data;
                    r_write_addr <= r_write_addr;
                    r_read_addr <= r_read_addr + 1;
                    
                end
            end
            else begin
                data_count   <= data_count;
                r_write_data <= r_write_data;
                r_write_addr <= r_write_addr;
                r_write      <= r_write;
            end

        end
    end

endmodule
