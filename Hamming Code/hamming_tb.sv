`timescale 1ns / 1ps
`include "hamming_top.sv"


module hamming_tb;

    reg [3:0] i_data_in;
    wire [3:0] o_data_out;

    integer i;
    integer errors = 0;

    hamming_top HAMMING_TOP (
        .i_data_in     (i_data_in), 
        .o_data_out    (o_data_out));

    task check_output(input [3:0] i_data_in);
        if (o_data_out !== i_data_in) begin
                $display("ERROR: Expected %b | Got %b", i_data_in, o_data_out);
                errors = errors + 1;
        end 
        else begin
            $display("PASS : Data %b | Output %b", i_data_in, o_data_out);
        end
    endtask

    initial begin
        $display("Starting Self-Checking Hamming Encoder Test...");
        $display("----------------------------------------------");

        for (i = 0; i < 16; i = i + 1) begin
            $display("==============================================");
            i_data_in = i;
            #10; 
            force hamming_tb.HAMMING_TOP.w_data_decoder[2] = ~hamming_tb.HAMMING_TOP.w_data_decoder[2];
            $display("Forcing w_data_decoder %0d to %0d",hamming_tb.HAMMING_TOP.w_data_decoder[2],~hamming_tb.HAMMING_TOP.w_data_decoder[2]);
            #10; 
            check_output(i_data_in);
            $display("==============================================");
        end

        $display("----------------------------------------------");
        if (errors == 0) begin
            $display("TEST PASSED: All 16 combinations are correct!");
        end else begin
            $display("TEST FAILED: Found %0d mismatches.", errors);
        end
        $display("----------------------------------------------");
        
        # 10 $finish;
    end

endmodule