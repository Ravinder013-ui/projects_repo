//`define ADDR_WIDTH 32
//`define DATA_WIDTH 32


module ahb_top # (
    parameter ADDR_WIDTH = 16,
    parameter DATA_WIDTH = 32
)( 
    
    input i_hclk,
    input i_hresetn,
    
    // ext signals
    input [ADDR_WIDTH-1:0] addr,
    input [DATA_WIDTH-1:0] data,
    input write,
    input [2:0] brust, size,
    input [4:0] brust_len,
    input [DATA_WIDTH/8-1:0] strob,
    input valid,

    output mready);


    // Shared AHB Signals
    wire [ADDR_WIDTH-1:0] haddr;
    wire [1:0]  htrans;
    wire [2:0]  hsize;
    wire [2:0]  hbrust;
    wire [DATA_WIDTH-1:0] hwdata;
    wire [DATA_WIDTH-1:0] hrdata;
    wire [DATA_WIDTH/8-1:0] hwstrb;
    wire hready, hsel1, hwrite;
  
    ahb_master # (
    
        .ADDR_WIDTH    (ADDR_WIDTH),
        .DATA_WIDTH    (DATA_WIDTH))
    
    MASTER (

        // tb signals
        .addr              (addr),
        .data              (data),
        .write             (write),
        .valid             (valid),
        // .strob             (strob),
        .brust_len         (brust_len),
        .brust             (brust),
        .size              (size),
        .mready            (mready),

        // global signals
        .i_hclk            (i_hclk),
        .i_hresetn         (i_hresetn),

        // slave signals through mux
        .i_hrdata          (hrdata),
        .i_hready          (hready),

        // master signals
        .o_haddr           (haddr),
        .o_hsize           (hsize),
        .o_htrans          (htrans),
        .o_hwdata          (hwdata),
        .o_hbrust          (hbrust),
        .o_hwstrb          (hwstrb),
        .o_hwrite          (hwrite),
        .o_hsel1           (hsel1));

    ahb_slave # (

        .ADDR_WIDTH        (ADDR_WIDTH),
        .DATA_WIDTH        (DATA_WIDTH))

    SLAVE (

        // global signals
        .i_hclk            (i_hclk), 
        .i_hresetn         (i_hresetn),

        // from mux
        .i_hready          (hready),

        // master signals
        .i_hbrust          (hbrust),
        .i_haddr           (haddr),
        .i_hsize           (hsize),
        .i_htrans          (htrans),
        .i_hwdata          (hwdata),
        .i_hwstrb          (hwstrb),
        .i_hwrite          (hwrite), 
        .i_hsel1           (hsel1),

        // slave signals through mux
        .o_hrdata          (hrdata),
        .o_hreadyout       (hreadtout));


        assign hready = hreadtout;

endmodule