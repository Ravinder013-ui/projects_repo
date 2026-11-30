module top(input  wire        pclk,
    input  wire        presetn,
    input  wire        pwrite,
    input  wire [31:0] paddr,
    input  wire [31:0] pwdata,
    output reg  [31:0] prdata,
    input  wire        penable,
    input  wire        psel,
    output reg         pready,
    output reg         pslverr
          );
  wire sys_clk,sys_rst,write_e;
  wire [31:0]reg_i,read_data;
  
  apb_slave DUT(pclk,presetn,pwrite,paddr,pwdata,read_data,prdata,penable,psel,pready,pslverr,reg_i,sys_clk,sys_rst,write_e);
  
  register_block reg_blk(sys_clk,sys_rst,write_e,paddr,reg_i,read_data);
  
endmodule

//apb slave design
module apb_slave (
    input  wire        pclk,
    input  wire        presetn,
    input  wire        pwrite,
    input  wire [31:0] paddr,
    input  wire [31:0] pwdata,
    input  wire [31:0] read_data,
    output reg  [31:0] prdata,
    input  wire        penable,
    input  wire        psel,
    output reg         pready,
    output reg         pslverr,
  output [31:0]reg_i,
    output sys_clk,
    output sys_rst,
    output write_e
);

    // state encoding
    parameter idle   = 2'b00,
              setup  = 2'b01,
              access = 2'b10;

    reg [1:0] state, next_state;

    // address and protection range
    parameter min_valid_addr      = 32'h0;
    parameter max_valid_addr      = 32'h24;
    parameter write_protect_start = 32'h24;
    parameter write_protect_end   = 32'h24;
    parameter timeout_limit       = 8'd10;

    reg [7:0] timeout_counter;
    //reg [31:0] read_data;

    // memory - not actively used but declared for extension
    reg [31:0] mem [0:1];
  //passing clock to register block
    assign sys_clk=pclk;
    assign sys_rst=~presetn;
    assign write_e=penable;
    assign reg_i=pwdata;

    // sequential logic for state transition
    always @(posedge pclk or negedge presetn) begin
        if (!presetn)
            state <= idle;
        else
            state <= next_state;
    end

    // combinational logic for next state
    always @(state or psel or penable) begin
        case (state)
            idle: begin
                if (psel && !penable)
                    next_state = setup;
                else
                    next_state = idle;
            end
            setup: begin
                if (psel && penable)
                    next_state = access;
                else
                    next_state = setup;
            end
            access: begin
                if (!psel)
                    next_state = idle;
                else if (psel && !penable)
                    next_state = setup;
                else
                    next_state = access;
            end
            // no need for default as all states are covered
        endcase
    end

    // timeout counter logic
    always @(posedge pclk or negedge presetn) begin
        if (!presetn)
            timeout_counter <= 8'd0;
        else if (state == access)
            timeout_counter <= timeout_counter + 1;
        else
            timeout_counter <= 8'd0;
    end

    // output and memory read/write logic
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            pready    <= 1'b0;
            prdata    <= 32'h00000000;
 //           read_data <= 32'h00000000;
            pslverr   <= 1'b0;
        end else begin
            case (state)
                idle: begin
                    pready    <= 1'b0;
                    prdata    <= 32'h00000000;
                    pslverr   <= 1'b0;
 //                   read_data <= 32'h00000000;
                end
                setup: begin
                    pready  <= 1'b0;
                    pslverr <= 1'b0;
                    if (!pwrite) begin
                      /*  case (paddr)
                            32'h0: read_data <= 32'h12345678
                            32'h24: read_data <= 32'h9abcdef0;
                            default:      read_data <= 32'hdeadbeef;
                        endcase*/
                    end
                end
                access: begin
                    if ((paddr < min_valid_addr) || (paddr > max_valid_addr)) begin
                        pready  <= 1'b1;
                        pslverr <= 1'b1;
                        prdata  <= 32'hbad0add0;
                    end else if (pwrite && (paddr >= write_protect_start) && (paddr <= write_protect_end)) begin
                        pready  <= 1'b1;
                        pslverr <= 1'b1;
                        prdata  <= read_data;
                    end else if (timeout_counter >= timeout_limit) begin
                        pready  <= 1'b1;
                        pslverr <= 1'b1;
                        prdata  <= 32'hbad0dcba;
                    end else begin
                        pready  <= 1'b1;
                        pslverr <= 1'b0;
                        if (!pwrite) begin
                            prdata <= read_data;
                        end
                    end
                end
               
            endcase
        end
    
end
endmodule

// register_block
`define REG_0 32'H0
`define REG_1 32'H4
`define REG_2 32'H8
`define REG_3 32'HC
`define REG_4 32'H10
`define REG_5 32'H14
`define REG_6 32'H18
`define REG_7 32'H1C
`define REG_8 32'H20
`define REG_9 32'H24
module register_block(sys_clk,sys_rst,write_e,paddr,data_reg_i,data_reg_o);
input sys_clk;
input sys_rst;
input [31:0]paddr;
input [31:0]data_reg_i;
input write_e;
output reg[31:0]data_reg_o;
  
//---------------------------APB REGISTERS-----------------------------//
reg [31:0]apb_reg_0;
reg [31:0]apb_reg_1;
reg [31:0]apb_reg_2;
reg [31:0]apb_reg_3;
reg [31:0]apb_reg_4;
reg [31:0]apb_reg_5;
reg [31:0]apb_reg_6;
reg [31:0]apb_reg_7;
reg [31:0]apb_reg_8;
reg [31:0]apb_reg_9;

//---------------------------APB REGISTER0-----------------------------//

always@(posedge sys_clk)
begin
	if(sys_rst)
		apb_reg_0<=32'h0;
	else
	begin
		if((paddr==`REG_0)&&write_e)
			apb_reg_0<=data_reg_i;
		else
			apb_reg_0<=apb_reg_0;
	end

end

//---------------------------APB REGISTER1-----------------------------//

always@(posedge sys_clk)
begin
	if(sys_rst)
		apb_reg_1<=32'h0;
	else
	begin
		if((paddr==`REG_1)&&write_e)
			apb_reg_1<=data_reg_i;
		else
			apb_reg_1<=apb_reg_1;
	end

end

//---------------------------APB REGISTER2-----------------------------//

always@(posedge sys_clk)
begin
	if(sys_rst)
		apb_reg_2<=32'h0;
	else
	begin
		if((paddr==`REG_2)&&write_e)
			apb_reg_2<=data_reg_i;
		else
			apb_reg_2<=apb_reg_2;
	end

end

//---------------------------APB REGISTER3-----------------------------//

always@(posedge sys_clk)
begin
	if(sys_rst)
		apb_reg_3<=32'h0;
	else
	begin
		if((paddr==`REG_1)&&write_e)
			apb_reg_3<=data_reg_i;
		else
			apb_reg_3<=apb_reg_3;
	end

end

//---------------------------APB REGISTER4-----------------------------//

always@(posedge sys_clk)
begin
	if(sys_rst)
		apb_reg_4<=32'h0;
	else
	begin
		if((paddr==`REG_4)&&write_e)
			apb_reg_4<=data_reg_i;
		else
			apb_reg_4<=apb_reg_4;
	end

end

//---------------------------APB REGISTER5-----------------------------//

always@(posedge sys_clk)
begin
	if(sys_rst)
		apb_reg_5<=32'h0;
	else
	begin
		if((paddr==`REG_5)&&write_e)
			apb_reg_5<=data_reg_i;
		else
			apb_reg_5<=apb_reg_5;
	end

end

//---------------------------APB REGISTER6-----------------------------//

always@(posedge sys_clk)
begin
	if(sys_rst)
		apb_reg_6<=32'h0;
	else
	begin
		if((paddr==`REG_6)&&write_e)
			apb_reg_6<=data_reg_i;
		else
			apb_reg_6<=apb_reg_6;
	end

end

//---------------------------APB REGISTER7-----------------------------//

always@(posedge sys_clk)
begin
	if(sys_rst)
		apb_reg_7<=32'h0;
	else
	begin
		if((paddr==`REG_7)&&write_e)
			apb_reg_7<=data_reg_i;
		else
			apb_reg_7<=apb_reg_7;
	end

end

//---------------------------APB REGISTER8-----------------------------//

always@(posedge sys_clk)
begin
	if(sys_rst)
		apb_reg_8<=32'h0;
	else
	begin
		if((paddr==`REG_8)&&write_e)
			apb_reg_8<=data_reg_i;
		else
			apb_reg_8<=apb_reg_8;
	end

end

//---------------------------APB REGISTER9-----------------------------//

always@(posedge sys_clk)
begin
	if(sys_rst)
		apb_reg_9<=32'h0;
	else
	begin
		if((paddr==`REG_9)&&write_e)
			apb_reg_9<=data_reg_i;
		else
			apb_reg_9<=apb_reg_9;
	end

end

//---------------------------REGISTER OUTPUT-----------------------------//
always@(*)
begin
case(paddr)
	`REG_0:data_reg_o=apb_reg_0;
	`REG_1:data_reg_o=apb_reg_1;
	`REG_2:data_reg_o=apb_reg_2;
	`REG_3:data_reg_o=apb_reg_3;
	`REG_4:data_reg_o=apb_reg_4;
	`REG_5:data_reg_o=apb_reg_5;
	`REG_6:data_reg_o=apb_reg_6;
	`REG_7:data_reg_o=apb_reg_7;
	`REG_8:data_reg_o=apb_reg_8;
	`REG_9:data_reg_o=apb_reg_9;
	default data_reg_o=apb_reg_0;
endcase
end

endmodule