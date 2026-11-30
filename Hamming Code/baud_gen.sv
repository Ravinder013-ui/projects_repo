// baud_gen.sv
module baud_gen #(
    parameter int SYS_CLK_HZ = 50_000_000,
    parameter int BAUD       = 115_200
) (
    input  logic clk,       // fast system clock
    input  logic rst_n,
    output logic baud_tick  // 1-cycle pulse, 1 tick per UART bit
);
    localparam int DIV = SYS_CLK_HZ / BAUD;
    localparam int CNT_W = (DIV <= 1) ? 1 : $clog2(DIV);

    logic [CNT_W-1:0] cnt;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt       <= '0;
            baud_tick <= 1'b0;
        end else begin
            if (cnt == DIV-1) begin
                cnt       <= '0;
                baud_tick <= 1'b1;
            end else begin
                cnt       <= cnt + 1'b1;
                baud_tick <= 1'b0;
            end
        end
    end
endmodule