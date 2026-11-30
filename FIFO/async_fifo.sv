module async_fifo (
    // Inputs
    input wire rd_clk,
    input wire wr_clk,
    input wire rstn,
    input wire [7:0] data_in,
    input wire wr_en,
    input wire rd_en,
    
    // Outputs
    output reg [7:0] data_out,
    output wire [3:0] o_wr_ptr,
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

    wire [FIFO_ADDR_WIDTH-1:0] wr_grey_ptr;
    wire [FIFO_ADDR_WIDTH-1:0] rd_grey_ptr;

    reg [FIFO_ADDR_WIDTH-1:0] wr_ptr_rd_clk_sync1, wr_ptr_rd_clk_sync2;
    reg [FIFO_ADDR_WIDTH-1:0] rd_ptr_wr_clk_sync1, rd_ptr_wr_clk_sync2;

    reg wr_toggle, rd_toggle;
    reg wr_toggle_sync1, wr_toggle_sync2; 
    reg rd_toggle_sync1, rd_toggle_sync2;
    

// ==============================================================================
// Full and Empty Conditions
// ==============================================================================    
    // full will happen when we do write opereation so rd_ptr synchronized with wr_clk
    assign full = (wr_grey_ptr == rd_ptr_wr_clk_sync2) && (wr_toggle != rd_toggle_sync2);  

    // empty will happen when we do read opereation so wr_ptr synchronized with rd_clk
    assign empty = (wr_ptr_rd_clk_sync2 == rd_grey_ptr) && (wr_toggle_sync2 == rd_toggle);

    assign o_wr_ptr = wr_ptr;


// ==============================================================================
// Gray Code Conversion
// ==============================================================================
// Combinatorial conversion of binary to Gray code
    assign wr_grey_ptr = {wr_ptr[FIFO_ADDR_WIDTH-1],wr_ptr[FIFO_ADDR_WIDTH-1:1]^wr_ptr[FIFO_ADDR_WIDTH-2:0]};
    assign rd_grey_ptr = {rd_ptr[FIFO_ADDR_WIDTH-1],rd_ptr[FIFO_ADDR_WIDTH-1:1]^rd_ptr[FIFO_ADDR_WIDTH-2:0]};

// ==============================================================================
// Write-Side Logic (wr_clk domain)
// ==============================================================================
    always_ff @(posedge wr_clk or negedge rstn) begin
        if (!rstn) begin
            wr_ptr <= '0;
            wr_toggle <= 1'b0;
            for (int i=0; i < FIFO_DEPTH; i++) begin
                fifo_memory[i] <= '0;  
            end
            //wr_grey_ptr <= '0;
        end else begin
            // Write pointer logic
            if (wr_en && !full) begin
                fifo_memory[wr_ptr] <= data_in;
                wr_ptr <= wr_ptr + 1'b1;
                // wr_grey_ptr <= {wr_ptr[FIFO_ADDR_WIDTH-1],wr_ptr[FIFO_ADDR_WIDTH-1:1]^wr_ptr[FIFO_ADDR_WIDTH-2:0]};
                if (wr_ptr == (FIFO_DEPTH - 1)) begin
                    wr_toggle <= ~wr_toggle;
                end
            end
        end
    end

// ==============================================================================
// Read-Side Logic (rd_clk domain)
// ==============================================================================
    always_ff @(posedge rd_clk or negedge rstn) begin
        if (!rstn) begin
            rd_ptr <= '0;
            rd_toggle <= 1'b0;
            data_out <= '0;
            // rd_grey_ptr <= '0;
        end else begin
            // Read pointer logic
            if (rd_en && !empty) begin
                data_out <= fifo_memory[rd_ptr];
                rd_ptr <= rd_ptr + 1'b1;
                // rd_grey_ptr <= {rd_ptr[FIFO_ADDR_WIDTH-1],rd_ptr[FIFO_ADDR_WIDTH-1:1]^rd_ptr[FIFO_ADDR_WIDTH-2:0]};
                if (rd_ptr == (FIFO_DEPTH - 1)) begin
                    rd_toggle <= ~rd_toggle;
                end
            end
        end
    end

// ==============================================================================
// Clock Domain Crossing (CDC) Synchronizers
// ==============================================================================
// CDC for wr_ptr_gray from wr_clk to rd_clk
    always_ff @(posedge wr_clk or negedge rstn) begin
        if (!rstn) begin
            rd_toggle_sync1 <= 0;
            rd_toggle_sync2 <= 0;
            rd_ptr_wr_clk_sync1 <= 0;
            rd_ptr_wr_clk_sync2 <= 0;
        end
        else begin
            rd_toggle_sync1 <= rd_toggle;
            rd_toggle_sync2 <= rd_toggle_sync1;
            rd_ptr_wr_clk_sync1 <= rd_grey_ptr;
            rd_ptr_wr_clk_sync2 <= rd_ptr_wr_clk_sync1;
        end
    end
    
    always_ff @(posedge rd_clk or negedge rstn) begin
        if (!rstn) begin
            wr_toggle_sync1 <= 0;
            wr_toggle_sync2 <= 0;
            wr_ptr_rd_clk_sync1 <= 0;
            wr_ptr_rd_clk_sync2 <= 0;
        end
        else begin
            wr_toggle_sync1 <= wr_toggle;
            wr_toggle_sync2 <= wr_toggle_sync1;
            wr_ptr_rd_clk_sync1 <= wr_grey_ptr;
            wr_ptr_rd_clk_sync2 <= wr_ptr_rd_clk_sync1;
        end
    end
endmodule
