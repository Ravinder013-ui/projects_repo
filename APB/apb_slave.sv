`define ADDR_WIDTH 32
`define DATA_WIDTH 32       // can be - 8,16 or 32
`define USER_REQ_WIDTH 128  // max value - 128
`define MEM_DEPTH 512  // max value - 128
`define USER_RESP_WIDTH 16  // max value - 16
`define USER_DATA_WIDTH `DATA_WIDTH/2

module apb_slave (
    input                          i_p_clk,
    input                          i_p_resetn,
    output reg                     o_p_ready,
    output reg [`DATA_WIDTH-1:0]  o_p_rdata,
    output reg                     o_p_slverr,
    output reg                     o_p_wakeup,
    output reg [`USER_DATA_WIDTH-1:0] o_p_ruser,
    output reg [`USER_RESP_WIDTH-1:0] o_p_buser,

    input [`ADDR_WIDTH-1:0]       i_p_addr,
    input [2:0]                   i_p_prot,
    input                         i_p_selx,
    input                         i_p_enable,
    input                         i_p_write,
    input [`DATA_WIDTH-1:0]      i_p_wdata,
    input [`DATA_WIDTH/8-1:0]    i_p_strb,
    input [`USER_REQ_WIDTH-1:0]  i_p_auser,
    input [`USER_DATA_WIDTH-1:0] i_p_wuser
);

    reg [`DATA_WIDTH-1:0] mem [0 : `MEM_DEPTH];

    always_ff @(posedge i_p_clk or negedge i_p_resetn) begin
        if (!i_p_resetn) begin
            for (int i = 0; i <= `MEM_DEPTH; i++) 
                mem [i]<= 0;
            o_p_ready  <= 0;
            o_p_rdata  <= 0;
            o_p_slverr <= 0;
            o_p_wakeup <= 0;
            o_p_ruser  <= 0;
            o_p_buser  <= 0;
        end 
        else begin
            o_p_ready <= 0;

            if (i_p_selx && i_p_enable) begin
                o_p_ready <= 1;
                if (i_p_write) begin
                    mem[i_p_addr[15:0]] <= i_p_wdata;
                end else begin
                    o_p_rdata <= mem[i_p_addr[31:16]];
                end
            end
        end
    end

endmodule
