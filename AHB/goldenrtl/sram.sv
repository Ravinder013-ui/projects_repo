module sram #(
    parameter ADDR_WIDTH = 16,
    parameter DATA_WIDTH = 32,
    parameter DEPTH      = 9
)(
    input                   clk,
    input                   rst_n,
    input                   cs,
    input                   we,
    input                   ready,
    input  [ADDR_WIDTH-1:0] addr,
    input  [DATA_WIDTH-1:0] wdata,
    output logic [DATA_WIDTH-1:0] rdata
);

reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];

integer i;

always @(posedge clk) begin
    if(cs) begin
        if(we)
            mem[addr] <= wdata;
    end
end

assign rdata = !we && cs ? mem[addr] : 'b0; 


endmodule