module ahb_slave #(
    parameter ADDR_WIDTH = 16,
    parameter DATA_WIDTH = 32
)(
   
    // global signals
    input i_hclk, i_hresetn,

        // master signals
    input [ADDR_WIDTH-1:0 ]i_haddr,
    input [2:0]i_hsize, i_hbrust,
    input [1:0]i_htrans,
    input [DATA_WIDTH-1:0]i_hwdata,
    input [DATA_WIDTH/8-1:0] i_hwstrb,
    input i_hwrite, i_hsel1,

    // from mux
    input i_hready,

    // slave signals through mux
    output [DATA_WIDTH-1:0]o_hrdata,
    output o_hreadyout);

localparam WAIT_ENABLE = 1;
localparam WAIT_ADDRESS = 16'h0002;  // +1 addr
localparam WAIT_DELAY = 2;


logic [DATA_WIDTH-1:0] hrdata, hwdata;
logic [ADDR_WIDTH-1:0] haddr;
logic hwrite, valid_transfer, readyout, hsel1;
logic [1:0] wait_ready;


assign valid_transfer = i_htrans[1] && i_hsel1 && i_hready;
// addr and control signals
always_ff @(posedge i_hclk or negedge i_hresetn) begin
    if (!i_hresetn) begin
        haddr <= 'b0;
    end
    else if (valid_transfer) begin
        haddr <=  i_haddr;
    end
end


// write ans chip select
always_ff @(posedge i_hclk or negedge i_hresetn) begin
    if (!i_hresetn) begin
        hwrite <= 'b0;
        hsel1 <= 'b0;
    end
    else begin
        hwrite <= valid_transfer && i_hwrite;
        hsel1 <= valid_transfer && i_hsel1;
    end
end

// data line
assign hwdata = i_hwdata;

// wait logic
always_ff @(posedge i_hclk or negedge i_hresetn) begin
    if (!i_hresetn) 
        wait_ready <= 0;
    else if (wait_ready != 0)
        wait_ready <= wait_ready - 1;
    else if (i_haddr == WAIT_ADDRESS && valid_transfer)
        wait_ready <= WAIT_DELAY;

end

// READY LOGIC WITH WAIT
always_ff @(posedge i_hclk or negedge i_hresetn) begin
    if (!i_hresetn) 
        readyout <= 'b0;
    else
        if(WAIT_ENABLE)
            readyout <= wait_ready == 0;
        else
            readyout <= 'b1;
end

assign o_hreadyout = readyout;
assign o_hrdata = hrdata;


// sram memory instance
sram # (

    .ADDR_WIDTH(ADDR_WIDTH),
    .DATA_WIDTH(DATA_WIDTH))

SRAM (

    .ready   (readyout), 
    .clk     (i_hclk),
    .rst_n   (i_hresetn),
    .cs      (hsel1),
    .we      (hwrite),
    .addr    (haddr),
    .wdata   (hwdata),
    .rdata   (hrdata));

endmodule