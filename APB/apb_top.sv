`include "apb_master.sv"
`include "apb_slave.sv"

`define ADDR_WIDTH 32
`define DATA_WIDTH 32       // can be - 8,16 or 32
`define USER_REQ_WIDTH 128  // max value - 128
`define USER_RESP_WIDTH 16  // max value - 16
`define USER_DATA_WIDTH `DATA_WIDTH/2

module apb_top;

reg i_p_clk, i_p_resetn, transfer_req;
wire w_p_ready;
wire w_p_slverr, w_p_wakeup;
wire w_p_enable, w_p_write ;
wire w_p_selx   ;
wire [2:0] w_p_prot  ;
wire [`DATA_WIDTH-1 : 0] w_p_rdata;
wire [`ADDR_WIDTH-1 : 0] w_p_addr;
wire [`DATA_WIDTH-1 : 0] w_p_wdata ;
wire [(`DATA_WIDTH/8)-1 : 0] w_p_strb  ;
wire [`USER_REQ_WIDTH-1 : 0] w_p_auser ;
wire [`USER_RESP_WIDTH-1 :0] w_p_buser;
wire [`USER_DATA_WIDTH-1 :0] w_p_ruser;
wire [`USER_DATA_WIDTH-1 : 0] w_p_wuser  ;

apb_master MASTER_DUT (
    .i_p_clk        (i_p_clk     ), 
    .i_p_resetn     (i_p_resetn  ),
    .i_p_ready      (w_p_ready   ),
    .i_p_rdata      (w_p_rdata   ), 
    .i_p_slverr     (w_p_slverr  ),                          // slave error
    .i_p_wakeup     (w_p_wakeup  ),
    .i_p_ruser      (w_p_ruser   ),
    .i_p_buser      (w_p_buser   ),
    .o_p_addr       (w_p_addr    ),
    .o_p_prot       (w_p_prot    ),                      // protection type - normal, privileged or secure protection level of the transcation
    .o_p_selx       (w_p_selx    ), 
    .o_p_enable     (w_p_enable  ), 
    .o_p_write      (w_p_write   ),
    .o_p_wdata      (w_p_wdata   ),
    .o_p_strb       (w_p_strb    ),
    .o_p_auser      (w_p_auser   ),
    .o_p_wuser      (w_p_wuser   ),
    .transfer_req   (transfer_req));

apb_slave SALVE_DUT(
    .i_p_clk        (i_p_clk     ),  
    .i_p_resetn     (i_p_resetn  ),
    .o_p_ready      (w_p_ready   ),
    .o_p_rdata      (w_p_rdata   ),
    .o_p_slverr     (w_p_slverr  ),                          // slave error
    .o_p_wakeup     (w_p_wakeup  ),
    .o_p_ruser      (w_p_ruser   ),
    .o_p_buser      (w_p_buser   ),
    .i_p_addr       (w_p_addr    ),
    .i_p_prot       (w_p_prot    ),                      // protection type - normal, privileged or secure protection level of the transcation
    .i_p_selx       (w_p_selx    ), 
    .i_p_enable     (w_p_enable  ), 
    .i_p_write      (w_p_write   ),
    .i_p_wdata      (w_p_wdata   ),
    .i_p_strb       (w_p_strb    ),
    .i_p_auser      (w_p_auser   ),
    .i_p_wuser      (w_p_wuser   ));

initial begin
    i_p_clk = 0;
    forever #5 i_p_clk = ~ i_p_clk;
end

initial begin
    i_p_resetn = 0;
    transfer_req = 0;
    #20 i_p_resetn = 1;
    #10 transfer_req = 1; 
end

initial #1000 $finish;
endmodule
