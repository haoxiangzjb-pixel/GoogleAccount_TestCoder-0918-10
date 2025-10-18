// Traffic Light Controller using Finite State Machine
// This module controls traffic lights with a simple state machine

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // Reset signal (active high)
    input wire enable,        // Enable signal to control the state machine
    output reg [2:0] ns_light, // North-South lights: [2] Red, [1] Yellow, [0] Green
    output reg [2:0] ew_light  // East-West lights: [2] Red, [1] Yellow, [0] Green
);

    // Define states for the traffic light controller
    parameter IDLE      = 3'b000;
    parameter NS_GREEN  = 3'b001;
    parameter NS_YELLOW = 3'b010;
    parameter EW_GREEN  = 3'b011;
    parameter EW_YELLOW = 3'b100;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Counter for timing control
    reg [23:0] counter;  // 24-bit counter for timing
    parameter NS_GREEN_TIME = 24'd5000000;  // Time for North-South green (adjust for simulation)
    parameter YELLOW_TIME   = 24'd1000000;  // Time for yellow light (adjust for simulation)
    parameter EW_GREEN_TIME = 24'd5000000;  // Time for East-West green (adjust for simulation)
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 24'd0;
        end else begin
            if (enable) begin
                if (counter < NS_GREEN_TIME + YELLOW_TIME + EW_GREEN_TIME + YELLOW_TIME - 1) begin
                    counter <= counter + 1;
                end else begin
                    counter <= 24'd0;
                    current_state <= next_state;
                end
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = NS_GREEN;
            NS_GREEN: 
                if (counter >= NS_GREEN_TIME - 1)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            NS_YELLOW:
                if (counter >= NS_GREEN_TIME + YELLOW_TIME - 1)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            EW_GREEN:
                if (counter >= NS_GREEN_TIME + YELLOW_TIME + EW_GREEN_TIME - 1)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            EW_YELLOW:
                if (counter >= NS_GREEN_TIME + YELLOW_TIME + EW_GREEN_TIME + YELLOW_TIME - 1)
                    next_state = NS_GREEN;  // Cycle back to NS_GREEN
                else
                    next_state = EW_YELLOW;
            default: next_state = IDLE;
        endcase
    end
    
    // Output logic - set the lights based on the current state
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            ns_light <= 3'b100;  // North-South: Red ON, Yellow OFF, Green OFF
            ew_light <= 3'b100;  // East-West: Red ON, Yellow OFF, Green OFF
        end else begin
            case (current_state)
                IDLE: begin
                    ns_light <= 3'b100;  // Red ON
                    ew_light <= 3'b100;  // Red ON
                end
                NS_GREEN: begin
                    ns_light <= 3'b001;  // Green ON
                    ew_light <= 3'b100;  // Red ON
                end
                NS_YELLOW: begin
                    ns_light <= 3'b010;  // Yellow ON
                    ew_light <= 3'b100;  // Red ON
                end
                EW_GREEN: begin
                    ns_light <= 3'b100;  // Red ON
                    ew_light <= 3'b001;  // Green ON
                end
                EW_YELLOW: begin
                    ns_light <= 3'b100;  // Red ON
                    ew_light <= 3'b010;  // Yellow ON
                end
                default: begin
                    ns_light <= 3'b100;  // Red ON
                    ew_light <= 3'b100;  // Red ON
                end
            endcase
        end
    end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    reg enable;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end
    
    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        enable = 0;
        
        #20;
        reset = 0;
        enable = 1;
        
        // Run simulation for several cycles
        #20000000;  // Run for enough time to see multiple cycles
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS Lights: %b | EW Lights: %b | State: %s", 
                 $time, ns_light, ew_light, 
                 (uut.current_state == uut.IDLE) ? "IDLE" :
                 (uut.current_state == uut.NS_GREEN) ? "NS_GREEN" :
                 (uut.current_state == uut.NS_YELLOW) ? "NS_YELLOW" :
                 (uut.current_state == uut.EW_GREEN) ? "EW_GREEN" :
                 (uut.current_state == uut.EW_YELLOW) ? "EW_YELLOW" : "UNKNOWN");
    end
endmodule