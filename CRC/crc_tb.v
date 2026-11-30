`include "crc.v"

// --------------------------------------------------------
// 2. THE TESTBENCH (Simulation Only)
// --------------------------------------------------------
module tb_crc;

    reg        clk;
    reg        rst_n;
    reg  [3:0] tb_data;
    wire [2:0] tb_crc_out;

    // Instantiate the design
    crc3_parallel dut (
        .clk(clk),
        .rst_n(rst_n),
        .data_in(tb_data),
        .crc_out(tb_crc_out)
    );

    // Generate a 10ns clock
    always #5 clk = ~clk;

    // Test Sequence
    initial begin
        // Initialize everything
        clk = 0;
        rst_n = 0; // Hold in reset
        tb_data = 4'b0000;
        
        // Wait a bit, then release reset and apply the data
        @(posedge clk); 
        rst_n = 1;
        tb_data = 4'b1101; // Binary literal!
        
        // Wait for one clock edge to capture the data, plus a tiny delay
        @(posedge clk);
        
        // Print the result to the console
        $display("--------------------------------");
        $display("Input Data: %b", tb_data);
        $display("CRC Result: %b", tb_crc_out);
        $display("--------------------------------");
        @(posedge clk)
        $finish; // End simulation
    end

endmodule