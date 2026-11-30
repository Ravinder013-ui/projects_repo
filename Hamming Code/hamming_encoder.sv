module hamming_encoder (
    input wire [3:0] i_data_encoder_in,    
    output reg [6:0] o_data_encoder_out    
);

    wire p1, p2, p4;

    // Data bits mapping:
    // i_data_encoder_in[0] is D0 (Pos 3)
    // i_data_encoder_in[1] is D1 (Pos 5)
    // i_data_encoder_in[2] is D2 (Pos 6)
    // i_data_encoder_in[3] is D3 (Pos 7)

    // P1 checks positions 1, 3, 5, 7
    assign p1 = i_data_encoder_in[0] ^ i_data_encoder_in[1] ^ i_data_encoder_in[3];
    
    // P2 checks positions 2, 3, 6, 7
    assign p2 = i_data_encoder_in[0] ^ i_data_encoder_in[2] ^ i_data_encoder_in[3];
    
    // P4 checks positions 4, 5, 6, 7
    assign p4 = i_data_encoder_in[1] ^ i_data_encoder_in[2] ^ i_data_encoder_in[3];

    // Assemble the 7-bit codeword
    // Position:    7             6             5             4      3             2      1
    // Component:   D3            D2            D1            P4     D0            P2     P1
    assign o_data_encoder_out = {i_data_encoder_in[3], i_data_encoder_in[2], i_data_encoder_in[1], p4, i_data_encoder_in[0], p2, p1};

endmodule