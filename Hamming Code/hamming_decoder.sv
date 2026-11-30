module hamming_decoder(
    input wire [6:0] i_data_decoder_in,
    output wire [3:0] o_data_decoder_out // Changed to wire since it's an assign
);
    reg [6:0] data_corrected;
    wire [2:0] index;

    assign p_check1 = i_data_decoder_in[0] ^ i_data_decoder_in[2] ^ i_data_decoder_in[4] ^ i_data_decoder_in[6];
    assign p_check2 = i_data_decoder_in[1] ^ i_data_decoder_in[2] ^ i_data_decoder_in[5] ^ i_data_decoder_in[6];
    assign p_check3 = i_data_decoder_in[3] ^ i_data_decoder_in[4] ^ i_data_decoder_in[5] ^ i_data_decoder_in[6];

    assign index = {p_check3, p_check2, p_check1};

    always @(*) begin
        data_corrected = i_data_decoder_in;
        $display("Received Data %0b", data_corrected);
        if (index != 0) begin
            data_corrected[index-1] = ~i_data_decoder_in[index-1];
            $display("Corrected Data %0b", data_corrected);
        end
    end

    assign o_data_decoder_out = {data_corrected[6], data_corrected[5], data_corrected[4], data_corrected[2]};
    
endmodule