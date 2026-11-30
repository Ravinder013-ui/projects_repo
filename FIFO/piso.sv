module piso #(
    parameter WIDTH = 8,
    parameter SIZE  = 3
)(
    input                   i_clk,
    input                   i_rst,
    input                   i_start,
    input                   i_mode,   
    input                   i_load,
    input  [WIDTH*SIZE-1:0] i_parallel_din,
    input  [WIDTH-1:0]      i_serial_din,

    output [WIDTH*SIZE-1:0] o_parallel,
    output [WIDTH-1:0]      o_serial
);
                                            // <- left sift is mode is 1
                                            // -> 
    reg [WIDTH-1:0] shift_reg [SIZE-1:0];   // 0 - 1 - 2
    integer k;

    always_ff @(posedge i_clk or negedge i_rst) begin
        if (!i_rst) begin
            for (k = 0; k < SIZE; k = k + 1)
                shift_reg[k] <= '0;
        end
        else if (i_load) begin
            for (k = 0; k < SIZE; k = k + 1)
                shift_reg[k] <= i_parallel_din[WIDTH*(k+1)-1 -: WIDTH];
        end
        else if (i_start) begin
            if (i_mode) begin
                for (k = SIZE-1; k > 0; k = k - 1) // 3-1 = 2
                    shift_reg[k] <= shift_reg[k-1];
                shift_reg[0] <= i_serial_din;
            end
            else begin
                for (k = 0; k < SIZE-1; k = k + 1)
                    shift_reg[k] <= shift_reg[k+1];
                shift_reg[SIZE-1] <= i_serial_din;
            end
        end
    end

    generate
        genvar i;
        for (i = 0; i < SIZE; i = i + 1) begin
            assign o_parallel[WIDTH*(i+1)-1 -: WIDTH] = shift_reg[i];
        end
    endgenerate

    assign o_serial = i_mode ? shift_reg[SIZE-1] : shift_reg[0];

endmodule
