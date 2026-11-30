//even frequncy divider
module freq_div ( 
    input  i_clk,
    input  i_rst,
    output o_clk);

    localparam STAGES = 3;

    reg [STAGES-1:0] temp_clk;

    genvar i;

    generate
        for (i = 0; i < STAGES; i++) begin : For_LOOP
            if (i == 0) begin
                always_ff @ (posedge i_clk or negedge i_rst) begin
                    if(!i_rst) begin
                        temp_clk[i] <= 0;
                    end
                    else begin
                        temp_clk[i] <= ~temp_clk;
                    end
                end
            end
            else begin
                always_ff @ (posedge temp_clk[i-1] or negedge i_rst) begin
                    if(!i_rst) begin
                        temp_clk[i] <= 0;
                    end
                    else begin
                        temp_clk[i] <= ~temp_clk[i];
                    end  
                end              
            end
        end
    endgenerate

    assign o_clk = temp_clk[STAGES-1];

endmodule

// module freq_div #(
//     parameter integer DIVISOR = 8          // any integer
// )(
//     input  logic i_clk,
//     input  logic i_rst,
//     output logic o_clk
// );

    
//     logic [$clog2(DIVISOR)-1:0] count;

//     always_ff @(posedge i_clk or negedge i_rst) begin
//         if (!i_rst) begin
//             count <= 0;
//             o_clk <= 0;
//         end
//         else begin
//             if (count == (DIVISOR/2)-1) begin
//                 count <= 0;
//                 o_clk <= ~o_clk;        // toggle output
//             end
//             else begin
//                 count <= count + 1;
//             end
//         end
//     end

// endmodule




