// --------------------------------------------------------
// 1. THE DESIGN MODULE (Synthesizable RTL)
// --------------------------------------------------------
module crc3_parallel (
    input  wire       clk,
    input  wire       rst_n,   // Standard practice: active-low reset
    input  wire [3:0] data_in,
    output wire [2:0] crc_out
);

    reg [2:0] crc_reg;
    reg [2:0] crc_next;

    // The Parallel Logic you correctly derived
    always @(*) begin
        crc_next[0] = data_in[0] ^ data_in[2] ^ data_in[3] ^ crc_reg[1] ^ crc_reg[2];
        crc_next[1] = data_in[0] ^ data_in[1] ^ data_in[2] ^ crc_reg[0] ^ crc_reg[1];
        crc_next[2] = data_in[1] ^ data_in[2] ^ data_in[3] ^ crc_reg[0] ^ crc_reg[1] ^ crc_reg[2];
    end

    // The Flip-Flops
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            crc_reg <= 3'b111; // Correctly sized reset value
        end else begin
            crc_reg <= crc_next;
        end
    end

    assign crc_out = crc_reg;

endmodule

