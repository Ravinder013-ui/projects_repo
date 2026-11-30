module intr_ctrl #(
    parameter NUM_OF_DEVICES = 10, // number of peripheral devices/ number of interrupts
    parameter ADDR_WIDTH = $clog2(NUM_OF_DEVICES),
    parameter DATA_WIDTH = $clog2(NUM_OF_DEVICES)
)(
    
//signals to processor (master)
    input  logic intr_serviced_i,
    output logic intr_valid_o,
    output logic [DATA_WIDTH-1:0] intr_to_service_o,
    
// APB interface signals [processor (master) to intrrupt controller(slave)]
    input  logic pclk_i, prstn_i, pwrite_i, penable_i, 
    input  logic [ADDR_WIDTH-1:0] paddr_i, 
    input  logic [DATA_WIDTH-1:0] pwdata_i,
    output logic [DATA_WIDTH-1:0] prdata_o,
    output logic pready_o,
    
    // output logic [DATA_WIDTH-1:0] o_prio_reg,


// signal from peripherals
    input  logic [NUM_OF_DEVICES-1:0] intr_active_i 
);
    
    typedef enum logic [DATA_WIDTH-1:0] {
        S0_NO_INTR        = 4'b0001,
        S1_INTR_ACTIVE    = 4'b0010,
        S2_INTR_ADDRESSED = 4'b0100
    } states;
    states present_state, next_state;

    reg [DATA_WIDTH-1:0] prio_reg [0:NUM_OF_DEVICES-1];  // to handle the priority data of the peripheral devices 
    // reg [DATA_WIDTH-1:0] prio_reg [NUM_OF_DEVICES-1:0];  // to handle the priority data of the peripheral devices 

    reg first_match_flag;
    reg intr_highest_priority; // NOTE : Greater the num
    integer i;
// State change logic
    always_ff @(posedge pclk_i or negedge prstn_i) begin
        if(!prstn_i)begin
            present_state <= S0_NO_INTR;
        end
        else begin
            present_state <= next_state;
        end
    end

// logic to handle the intrrupts 
    always_comb begin
        case (present_state)
            S0_NO_INTR : begin
                intr_highest_priority = 'b0;
                first_match_flag      = 'b0;
                intr_valid_o          = 'b0;
                next_state            = present_state;
                intr_to_service_o     = 'b0;
                if (intr_active_i)begin
                    next_state  = S1_INTR_ACTIVE;
                    first_match_flag = 'b1;
                end
            end
            S1_INTR_ACTIVE : begin
                for (i = 0; i < NUM_OF_DEVICES; i++)begin
                    if(intr_active_i[i])begin // check if any interrupt came from any peripheral device
                        if(first_match_flag)begin   // first flag is here to compare first comming interrupt with other comming interrupt if any
                            intr_highest_priority = i;
                            intr_to_service_o     = prio_reg[i];
                            first_match_flag      = 'b0;
                            
                        end
                        else begin
                            if(prio_reg[i] > intr_to_service_o) begin
                                intr_highest_priority = i;
                                intr_to_service_o     = prio_reg[i];
                                first_match_flag      = 'b0;
                            end
                        end
                    end
                end
                // intr_to_service_o = intr_to_service_o;
                intr_valid_o      = 'b1;
                next_state        = S2_INTR_ADDRESSED;
            end
            S2_INTR_ADDRESSED : begin  // interrupt has been addressed by the processor
                if (intr_serviced_i) begin 
                    intr_highest_priority = 'b0;
                    first_match_flag      = 'b0;
                    intr_valid_o          = 'b0;

                    if (intr_active_i) begin
                        next_state  = S1_INTR_ACTIVE;
                        first_match_flag  = 'b1;
                    end
                    else begin
                        next_state  = S0_NO_INTR;
                    end
                end
            end 
        endcase
    end

// logic to propgram the priority register
    always_ff @ (posedge pclk_i, negedge prstn_i) begin
        if (!prstn_i) begin
            prdata_o <= 'b0;
            pready_o <= 'b0;
        end
        else begin 
            if ( penable_i)begin
                pready_o <= 'b1;
                if(pwrite_i) begin
                    prio_reg[paddr_i] <= pwdata_i;
                    prdata_o <= 'b0;
                end
                else begin
                    prdata_o <= prio_reg[paddr_i];
                end
            end
            else begin
                prdata_o <= 'b0;
                pready_o <= 'b0;
            end
        end
    end

endmodule