

module ahb_master #(
    parameter ADDR_WIDTH = 16,
    parameter DATA_WIDTH = 32
)(
    // tb signals
    input [ADDR_WIDTH-1:0] addr,
    input [DATA_WIDTH-1:0] data,
    input write,
    input valid, // getting valid txs from tb
    output reg mready, // master ready for tb
    
    // global signals
    input i_hclk, i_hresetn,

    // slave signals through mux
    input [DATA_WIDTH-1:0]i_hrdata,
    input i_hready,
    
    // master signals
    output [ADDR_WIDTH-1:0 ]o_haddr,
    output [2:0]o_hsize,
    output [1:0]o_htrans,
    output [DATA_WIDTH-1:0]o_hwdata,
    output [DATA_WIDTH/8-1:0] o_hwstrb,
    output o_hwrite, o_hsel1);

logic [2:0] hsize;
logic [1:0] htrans;
logic [DATA_WIDTH/8-1:0] hwstrb;
logic data_valid, valid_reg;
logic hsel1_reg, hsel1;
logic hwrite, hwrite_reg;
logic [ADDR_WIDTH-1:0 ] haddr ,haddr_reg;
logic [DATA_WIDTH-1:0] data_reg, hwdata, hwdata_reg ;
logic first_transfer, mid_transfer, last_transfer;

typedef enum logic [4:0] { 
    S_IDLE = 5'b0_0001,
    S_ACTIVE = 5'b0_0010,
    S_MASTER_IDLE = 5'b0_0100, 
    S_MASTER_BUSY = 5'b0_1000 
} state;

localparam MASTER_IDLE = 1;
localparam MASTER_BUSY = 1;

state present_state, next_state;

always @ (posedge i_hclk or negedge i_hresetn) begin
    if(!i_hresetn) begin
        present_state <= S_IDLE;
    end
    else begin
        present_state <= next_state;
    end
end

assign first_transfer = valid_reg && (~data_valid);
assign mid_transfer   = valid_reg && data_valid;
assign last_transfer  = (~valid_reg) && data_valid; 

always_comb begin
    next_state = present_state;
    haddr  = 16'h0000;
    hwrite = 1'h0;
    hsel1  = 1'h0;
    hsize  = 1'h0;
    hwdata = 32'h0000_0000;
    hwstrb = 8'h00;
    htrans = 2'b00;  // idle
    mready = 1'b0;
    case (present_state) 
        S_IDLE : begin
            htrans = 2'b00;  // idle
            if(i_hready && valid) begin
                next_state = S_ACTIVE;
                mready = 1'b1;
            end
            else begin
                mready = 1'b0;
                next_state = S_IDLE;
            end
        end
        S_ACTIVE: begin
            if(first_transfer) begin
                haddr = haddr_reg;
                hsel1 = hsel1_reg;
                hwrite = hwrite_reg;
                htrans = 2'b10;      // non seq    
                next_state = S_ACTIVE;
                if (i_hready)
                    mready = 1'b1;
            end
            else if (mid_transfer) begin
                haddr = haddr_reg;
                hsel1 = hsel1_reg;
                hwrite = hwrite_reg;
                hwdata = hwdata_reg;
                htrans = 2'b11;          // seq
                next_state = S_ACTIVE;
                if (i_hready)
                    mready = 1'b1;
            end
            else if (last_transfer) begin
                hwdata = hwdata_reg;
                next_state = S_IDLE;
            end
        end
    endcase
end

// address pipeline (capturing addresses)
always @ (posedge i_hclk or negedge i_hresetn) begin
    if(!i_hresetn) begin
        haddr_reg <= 0;
        hwrite_reg <= 0;
        hsel1_reg <= 0;
    end
    else if (valid && i_hready) begin
        haddr_reg <= addr;
        hsel1_reg <= 1;
        hwrite_reg <= write;
    end
end

// data pipeline (capturing data)
always @ (posedge i_hclk or negedge i_hresetn) begin
    if(!i_hresetn) 
        data_reg <= 'b0;
    else if ((valid) && i_hready) 
        data_reg <= data;
end

always @ (posedge i_hclk or negedge i_hresetn) begin
    if(!i_hresetn) 
        hwdata_reg <= 0;
    else if (valid_reg && i_hready)
        hwdata_reg <= data_reg;
end

// capture valid 
always @ (posedge i_hclk or negedge i_hresetn) begin
    if(!i_hresetn) begin
        data_valid <= 'b0;
        valid_reg <= 'b0;
    end 
    else begin
        valid_reg <= valid;
        data_valid <= valid_reg;
    end  
end 

// drive registers to output
// assign mready = i_hready;
assign o_haddr = haddr;
assign o_hwdata = hwdata;
assign o_hwrite = hwrite;
assign o_hsize = hsize;
assign o_htrans = htrans;
assign o_hwstrb = hwstrb;
assign o_hsel1 = hsel1;


endmodule
