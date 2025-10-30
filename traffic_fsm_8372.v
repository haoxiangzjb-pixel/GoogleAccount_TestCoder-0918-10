// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with red, yellow, and green lights

module traffic_light_controller (
    input wire clk,           // System clock
    input wire reset,         // Active high reset
    output reg [2:0] ns_light, // North-South lights: [2] Red, [1] Yellow, [0] Green
    output reg [2:0] ew_light  // East-West lights: [2] Red, [1] Yellow, [0] Green
);

    // Define states for the traffic light FSM
    typedef enum logic [2:0] {
        NS_GREEN    = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW   = 3'b001,  // North-South Yellow, East-West Red
        EW_GREEN    = 3'b010,  // North-South Red, East-West Green
        EW_YELLOW   = 3'b011,  // North-South Red, East-West Yellow
        ALL_RED     = 3'b100   // All Red (safety state)
    } state_t;

    state_t current_state, next_state;

    // Counter for timing control (assuming 1 second per count at 1Hz clock)
    reg [23:0] timer;  // 24-bit counter for longer timing periods
    parameter NS_GREEN_TIME = 24'd50;   // 50 seconds for NS Green
    parameter NS_YELLOW_TIME = 24'd5;   // 5 seconds for NS Yellow
    parameter EW_GREEN_TIME = 24'd50;   // 50 seconds for EW Green
    parameter EW_YELLOW_TIME = 24'd5;   // 5 seconds for EW Yellow
    parameter ALL_RED_TIME = 24'd2;     // 2 seconds for All Red (safety)

    // State register - updates on clock edge
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            timer <= 24'd0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                timer <= 24'd0;  // Reset timer when changing states
            end else begin
                timer <= timer + 24'd1;  // Increment timer otherwise
            end
        end
    end

    // Next state logic - determines next state based on current state and timer
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                if (timer >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            
            NS_YELLOW: begin
                if (timer >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            end
            
            EW_GREEN: begin
                if (timer >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            
            EW_YELLOW: begin
                if (timer >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            end
            
            ALL_RED: begin
                if (timer >= ALL_RED_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = ALL_RED;
            end
            
            default: next_state = NS_GREEN;  // Default to NS_GREEN on undefined state
        endcase
    end

    // Output logic - set the light values based on current state
    always_comb begin
        // Default values (all lights off)
        ns_light = 3'b000;
        ew_light = 3'b000;
        
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // NS Green ON
                ew_light = 3'b100;  // EW Red ON
            end
            
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS Yellow ON
                ew_light = 3'b100;  // EW Red ON
            end
            
            EW_GREEN: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b001;  // EW Green ON
            end
            
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b010;  // EW Yellow ON
            end
            
            ALL_RED: begin
                ns_light = 3'b100;  // NS Red ON
                ew_light = 3'b100;  // EW Red ON
            end
            
            default: begin
                ns_light = 3'b100;  // NS Red ON (safe default)
                ew_light = 3'b100;  // EW Red ON (safe default)
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #500 clk = ~clk;  // 1KHz clock (1ms period)
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #1000;
        reset = 0;
        
        // Run for several cycles to observe state transitions
        #1000000;  // Run for 1000ms to see multiple state changes
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t ns | NS_Light: %b | EW_Light: %b | State: %s", 
                 $time, ns_light, ew_light, 
                 uut.current_state == uut.NS_GREEN ? "NS_GREEN" :
                 uut.current_state == uut.NS_YELLOW ? "NS_YELLOW" :
                 uut.current_state == uut.EW_GREEN ? "EW_GREEN" :
                 uut.current_state == uut.EW_YELLOW ? "EW_YELLOW" :
                 uut.current_state == uut.ALL_RED ? "ALL_RED" : "UNKNOWN");
    end

endmodule