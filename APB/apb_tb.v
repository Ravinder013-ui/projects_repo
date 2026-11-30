
module apb_tb;

    reg pclk, presetn, psel, penable, pwrite;
    reg [31:0] pwdata;
    reg [31:0] paddr;      
    wire pready, pslverr;      
    wire [31:0] prdata;

    top uut (
        .pclk(pclk), .presetn(presetn), .psel(psel), .penable(penable),
        .pwrite(pwrite), .pwdata(pwdata), .paddr(paddr),
      .pready(pready), .prdata(prdata), .pslverr(pslverr)
    );

    initial begin 
        pclk = 0; 
        forever #5 pclk = ~pclk; 
    end

    initial begin
        presetn = 0; psel = 0; penable = 0; pwrite = 0; pwdata = 0; paddr = 0;
        #20 presetn = 1;

        #10 psel = 1; penable = 0; pwrite = 0; paddr = 32'h0000_0000;
        #10 penable = 1;
        #10 psel = 0; penable = 0;

        #20 psel = 1; penable = 0; pwrite = 1; paddr = 32'h0000_0004; pwdata = 32'h1234_abcd;
        #10 penable = 1;
        #10 psel = 0; penable = 0;

        #50 $finish;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
    end

    initial begin
        $monitor("time=%0t psel=%b penable=%b pwrite=%b paddr=%h pwdata=%h pready=%b prdata=%h pslverr=%b", 
                 $time, psel, penable, pwrite, paddr, pwdata, pready, prdata, pslverr);
    end

endmodule