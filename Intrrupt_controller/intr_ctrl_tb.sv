`timescale 1ns/1ps
`include "./Intrrupt_controller/intr_ctrl.sv" 
module intr_ctrl_tb;

    parameter NUM_OF_DEVICES = 16;
    localparam ADDR_WIDTH = $clog2(NUM_OF_DEVICES); // 4//
    localparam DATA_WIDTH = $clog2(NUM_OF_DEVICES); // 4

    // Testbench Inputs
    logic [NUM_OF_DEVICES-1:0] intr_active_i;  
    logic intr_serviced_i; 
    logic pclk_i, prstn_i, pwrite_i, penable_i;
    logic [ADDR_WIDTH-1:0] paddr_i;
    logic [DATA_WIDTH-1:0] pwdata_i;

    // Testbench Outputs
    logic [DATA_WIDTH-1:0] prdata_o;
    logic [NUM_OF_DEVICES-1:0] intr_to_service_o;
    logic pready_o;
    logic intr_valid_o;
    
    int num_interrupts_serviced = 0;

    intr_ctrl #(
        .NUM_OF_DEVICES(NUM_OF_DEVICES))
    INTR_CTRL_U (
        .intr_active_i      (intr_active_i),
        .intr_serviced_i    (intr_serviced_i),
        .pclk_i             (pclk_i),
        .prstn_i            (prstn_i),
        .pwrite_i           (pwrite_i),
        .penable_i          (penable_i),
        .paddr_i            (paddr_i),
        .pwdata_i           (pwdata_i),
        .prdata_o           (prdata_o),
        // .o_prio_reg         (o_prio_reg),
        .intr_to_service_o  (intr_to_service_o),
        .pready_o           (pready_o),
        .intr_valid_o       (intr_valid_o)
    );


    initial begin
        pclk_i = 0;
        forever begin
            #5 pclk_i = ~pclk_i;
        end
    end
    
    initial begin
        intr_serviced_i = 0;
        prstn_i         = 0;
        pwrite_i        = 0;
        penable_i       = 0;
        paddr_i         = 0;
        pwdata_i        = 0;
        intr_active_i   = 0;
        #20 prstn_i     = 1;
    end

    task automatic apb_write(input [ADDR_WIDTH-1:0] addr, input [DATA_WIDTH-1:0] data);
        $display("Time: %0t | APB Write: Start writing %h to address %h", $time, data, addr);
        @(negedge pclk_i); 
        paddr_i   = addr;
        pwdata_i  = data;
        pwrite_i  = 1;
        penable_i = 0; 
        @(negedge pclk_i);
        penable_i = 1;         
    endtask

    task deactivate_apb_bus();
        @(negedge pclk_i);
        $display("--- DEACTIVATING APB BUS ---"); 
        paddr_i   = 0;
        pwdata_i  = 0;
        pwrite_i  = 0;
        penable_i = 0;   
        $display("--- APB BUS DECTIVATED ---");    
    endtask

    task while_loop();
        while (intr_active_i != '0) begin
            $display("--- ENTERED IN WHILE LOOP ---");
            wait(intr_valid_o === 1); 
            repeat (2) @(posedge pclk_i); // delay to service interrupt
            // @(posedge pclk_i);
            intr_serviced_i = 1;
            intr_active_i[intr_to_service_o] = 1'b0; 
            @(posedge pclk_i);
            intr_serviced_i = 0; 
            // @(posedge pclk_i);
            $display("--- Time: %0t | Interrupt Serviced = %h ---", $time, intr_to_service_o );
            num_interrupts_serviced++;
            $display("Time: %0t | Service: Count=%0d, Remaining active=%h", 
                     $time, num_interrupts_serviced, intr_active_i);
            // repeat(2) @(posedge pclk_i); 
        end
    endtask 

    task case_1();
        $display("\n--- Testing Interrupt Prioritization and Service ---");
        intr_active_i = 16'h3524; 
        $display("Time: %0t | Test: Driving active interrupts: %h", $time, intr_active_i);
        while_loop();
        $display("\n--- All Interrupts Serviced. Testbench Finished For Case 1 ---");
    endtask

    task case_2();
        $display("\n--- Testing Interrupt Prioritization and Service ---");
        intr_active_i = 16'h5321; 
        $display("Time: %0t | Test: Driving active interrupts: %h", $time, intr_active_i);
        while_loop();
        $display("\n--- All Interrupts Serviced. Testbench Finished For Case 2 ---");
    endtask
    
    // Main Test Sequence
    initial begin
        @(posedge prstn_i); // Wait for reset de-assertion
        $display("\n--- Programming Priority Registers ---");
        for (int i = 0; i < NUM_OF_DEVICES; i++) begin
            apb_write(i,i); 
        end
        $display("Time: %0t | APB Write: Finished transaction.", $time);
        deactivate_apb_bus();
        repeat (2) @(posedge pclk_i);   // delay after programming the priority register
        case_1();        
        repeat (5) @(posedge pclk_i);   
        case_2();
    end

    initial begin 
        #1000 $finish;
    end

    initial begin
        // $monitor("o_prio_reg = %0h", o_prio_reg);
    end
    
endmodule
