`include "hamming_encoder.sv"
`include "hamming_decoder.sv"

`define WIDTH_IN 4
`define WIDTH_OUT 7
module hamming_top(
    input wire  [`WIDTH_IN-1:0] i_data_in,
    output wire [`WIDTH_IN-1:0] o_data_out);

    wire [`WIDTH_OUT-1:0]  w_data_decoder;

    hamming_encoder HAMMING_ENCODER (
        .i_data_encoder_in  (i_data_in),
        .o_data_encoder_out (w_data_decoder));
    
    hamming_decoder HAMMING_DECODER (
        .i_data_decoder_in  (w_data_decoder),
        .o_data_decoder_out (o_data_out));
        
endmodule