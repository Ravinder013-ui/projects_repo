

module ahb_master #(
    parameter ADDR_WIDTH = 16,
    parameter DATA_WIDTH = 32
)(
    // tb signals
    input [ADDR_WIDTH-1:0] addr,
    input [DATA_WIDTH-1:0] data,
    input write,
    input valid, // getting valid txs from tb
    input [2:0] size, brust,
    input [4:0] brust_len,
    // input strob, 
    output reg mready, // master ready for tb
    
    // global signals
    input i_hclk, i_hresetn,

    // slave signals through mux
    input [DATA_WIDTH-1:0]i_hrdata,
    input i_hready,
    
    // master signals
    output [ADDR_WIDTH-1:0 ]o_haddr,
    output [2:0]o_hsize, // 000 -> byte, 001 -> Halfword, 010 -> Word  
    output [1:0]o_htrans,
    output [2:0]o_hbrust,
    output [DATA_WIDTH-1:0]o_hwdata,
    output [DATA_WIDTH/8-1:0] o_hwstrb,
    output o_hwrite, o_hsel1);

logic [2:0] hsize, hsize_reg, hbrust_reg, hbrust;
logic [1:0] htrans;
logic [DATA_WIDTH/8-1:0] hwstrb;
logic [4:0] brust_len_reg;
logic [ADDR_WIDTH-1:0] boundary;
logic [ADDR_WIDTH-1:0] haddr ,haddr_reg, next_addr, wrap_addr;
logic [DATA_WIDTH-1:0] data_reg, hwdata, hwdata_reg ;
logic hsel1_reg, hsel1;
logic hwrite, hwrite_reg;
logic first_transfer, mid_transfer, last_transfer, start_trans, first_trans_done;
logic data_valid, valid_reg;

typedef enum logic [4:0] { 
    S_IDLE = 5'b0_0001,
    S_ACTIVE = 5'b0_0010,
    S_MASTER_IDLE = 5'b0_0100, 
    S_MASTER_BUSY = 5'b0_1000 
} state;

// brust
localparam SINGLE = 3'b000;
localparam INCR   = 3'b001;
localparam WRAP4  = 3'b010;
localparam INCR4  = 3'b011;
localparam WRAP8  = 3'b100;
localparam INCR8  = 3'b101;
localparam WRAP16 = 3'b110;
localparam INCR16 = 3'b111;

// size 
localparam BYTE          = 3'b000;
localparam HALFWORD      = 3'b001;
localparam WORD          = 3'b010;
localparam DOUBLE_WORD   = 3'b011;
localparam WORD_LINE_4   = 3'b100;
localparam WORD_LINE_8   = 3'b101;
localparam WORD_LINE_16  = 3'b110;
localparam WORD_LINE_32  = 3'b111;

// WRITE/READ
localparam WRITE = 1'b1;
localparam READ  = 1'b0;

// brust length
localparam UNDEFINED    = 5'h0;
localparam FOUR_BEAT    = 5'h4;
localparam EIGHT_BEAT   = 5'h8;
localparam SIXTEEN_BEAT = 5'h10;

localparam MASTER_IDLE = 1;
localparam MASTER_BUSY = 1;

state present_state, next_state;

assign first_transfer = valid_reg && (~data_valid);
assign mid_transfer   = valid_reg && data_valid;
assign last_transfer  = (~valid_reg) && data_valid; 
assign start_trans = valid;
assign first_trans_done = valid_reg;

assign boundary = brust_len * (1 << size); // 4 * (1 << 2) => 16 bytes
//   0011 1000  => 0011 1000
// ~(0000 1111) => 1111 0000 => 0011 1000 => 30
assign wrap_addr = addr & ~(boundary-1); // 16-1 => 15
assign next_addr = haddr_reg + (1 << size);

// address pipeline (capturing addresses)
always @ (posedge i_hclk or negedge i_hresetn) begin
    if(!i_hresetn) begin
        hsel1_reg  <= 0;
        haddr_reg  <= 0;
        hwrite_reg <= 0;
        hbrust_reg <= 0;
        hsize_reg  <= 0;
        brust_len_reg <= 0;
    end
    else if (i_hready) begin
        if (first_trans_done) begin
            hsel1_reg  <= 1;
            hwrite_reg <= write;
            hbrust_reg <= brust;
            hsize_reg  <= size;
            case (hbrust_reg) 
                INCR, INCR4, INCR8, INCR16 : begin
                    if (brust_len_reg != 0) begin
                        haddr_reg  <= haddr_reg + (1 << size) ;
                        brust_len_reg --;
                    end
                end
                WRAP4, WRAP8, WRAP16 : begin
                    if (brust_len_reg != 0) begin
                        if (next_addr >= (wrap_addr + boundary)) begin
                            haddr_reg <= wrap_addr;
                            brust_len_reg --;
                        end
                        else begin
                            haddr_reg  <= haddr_reg + (1 << size) ;
                            brust_len_reg --;
                        end
                    end
                end
                default : begin
                    haddr_reg <= addr;
                end
            endcase
        end
        else if (start_trans) begin
            hsel1_reg  <= 1;
            hwrite_reg <= write;
            hbrust_reg <= brust;
            hsize_reg  <= size;
            haddr_reg  <= addr;
            case (brust)
                INCR           : brust_len_reg <= brust_len;
                INCR4,  WRAP4  : brust_len_reg <= 4;
                INCR8,  WRAP8  : brust_len_reg <= 8;
                INCR16, WRAP16 : brust_len_reg <= 16;
            endcase   
        end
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
        valid_reg  <= 'b0;
    end 
    else begin
        valid_reg  <= valid;
        data_valid <= valid_reg;
    end  
end 

// strob logic 
// here data line is 32 bit 
always_comb begin
    hwstrb = 0;
    if (valid_reg) begin
        case (hsize_reg) 
            // byte
            3'b000 : begin
                case (haddr_reg[1:0])
                    00 : hwstrb = 4'b0001;
                    01 : hwstrb = 4'b0010;
                    10 : hwstrb = 4'b0100;
                    11 : hwstrb = 4'b1000;
                endcase
            end
            3'b001 : begin
                hwstrb = addr[1] ? 4'b1100 : 4'b0011;
            end
            3'b010 : begin
                hwstrb = 4'b1111;
            end 
            // 
        endcase
    end
end

// state machine
always @ (posedge i_hclk or negedge i_hresetn) begin
    if(!i_hresetn) begin
        present_state <= S_IDLE;
    end
    else begin
        present_state <= next_state;
    end
end

always_comb begin
    next_state = present_state;
    haddr  = 16'h0000;
    hwrite = 1'h0;
    hsel1  = 1'h0;
    hwdata = 32'h0000_0000;
    htrans = 2'h0;  // idle
    mready = 1'b0;
    hsize  = 1'h0;
    hbrust = 3'h0;
    // brust_len_reg = 0;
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
                haddr  = haddr_reg;
                hsel1  = hsel1_reg;
                hsize  = hsize_reg;
                hwrite = hwrite_reg;
                htrans = 2'b10;      // non seq    
                hbrust = hbrust_reg;
                next_state = S_ACTIVE;
                if (i_hready)
                    mready = 1'b1;
            end
            else if (mid_transfer) begin
                haddr  = haddr_reg;
                hsel1  = hsel1_reg;
                hwrite = hwrite_reg;
                hsize  = hsize_reg;
                hbrust = hbrust_reg;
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

// drive registers to output
// assign mready = i_hready;
assign o_haddr  = haddr;
assign o_hwdata = hwdata;
assign o_hwrite = hwrite;
assign o_hsize  = hsize;
assign o_htrans = htrans;
assign o_hwstrb = hwstrb;
assign o_hbrust = hbrust;
assign o_hsel1  = hsel1;


endmodule
