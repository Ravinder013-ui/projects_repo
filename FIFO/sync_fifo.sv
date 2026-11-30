// ====================================================================
// sync_fifo.sv
// Description: A corrected and fully functional synchronous FIFO.
// This design fixes the logic for full/empty conditions and corrects
// other fundamental design flaws.
// ====================================================================


module sync_fifo (
    // Inputs
    input wire clk,
    input wire rstn,
    input wire [7:0] data_in,
    input wire wr_en,
    input wire rd_en,
    
    // Outputs
    output reg [7:0] data_out,
    output reg [3:0] o_wr_ptr,
    output wire full,
    output wire empty
);

    localparam FIFO_DEPTH  = 16;
    localparam FIFO_ADDR_WIDTH = 4; // 2^4 = 16, which is == 16.
    
    // ===============================================================
    // FIFO Memory and Pointers
    // ===============================================================
    reg [7:0] fifo_memory [0:FIFO_DEPTH-1];
    
    reg [FIFO_ADDR_WIDTH-1:0] wr_ptr;
    reg [FIFO_ADDR_WIDTH-1:0] rd_ptr;

    reg wr_toggle, rd_toggle;
    
    assign full = (wr_ptr == rd_ptr) && (wr_toggle != rd_toggle);
    assign empty = (wr_ptr == rd_ptr) && (wr_toggle == rd_toggle);
    
    assign o_wr_ptr = wr_ptr[3:0];


    always_ff @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            wr_ptr <= '0;
            rd_ptr <= '0;
            wr_toggle <= 1'b0;
            rd_toggle <= 1'b0;
        end else begin
            // Write pointer logic
            if (wr_en && !full) begin
                wr_ptr <= wr_ptr + 1'b1;
                if (wr_ptr == (FIFO_DEPTH - 1)) begin
                    wr_toggle <= ~wr_toggle;
                end
            end
            
            // Read pointer logic
            if (rd_en && !empty) begin
                rd_ptr <= rd_ptr + 1'b1;
                if (rd_ptr == (FIFO_DEPTH - 1)) begin
                    rd_toggle <= ~rd_toggle;
                end
            end
        end
    end
    
    // ===============================================================
    // Sequential Logic (always_ff) for Memory Write and Read
    // ===============================================================
    always_ff @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            for (int i=0; i<FIFO_DEPTH; i++) begin
                fifo_memory[i] <= '0;
            end
            data_out <= '0;
        end else begin
            // Write data into the memory
            if (wr_en && !full) begin
                fifo_memory[wr_ptr] <= data_in;
            end
            // Read data from the memory
            if (rd_en && !empty) begin
                data_out <= fifo_memory[rd_ptr];
            end
        end
    end

endmodule




