// Traffic Light Controller using Finite State Machine
// States: Red, Red-Amber, Green, Amber
// Controls two traffic lights: Main Road and Side Road

module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] main_light,    // Red(2), Yellow(1), Green(0)
    output reg [2:0] side_light     // Red(2), Yellow(1), Green(0)
);

    // Define states
    parameter IDLE = 3'b000;
    parameter MAIN_RED = 3'b001;
    parameter MAIN_RED_AMBER = 3'b010;
    parameter MAIN_GREEN = 3'b011;
    parameter MAIN_AMBER = 3'b100;
    parameter SIDE_RED = 3'b101;
    parameter SIDE_RED_AMBER = 3'b110;
    parameter SIDE_GREEN = 3'b111;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling light durations
    reg [23:0] timer;  // 24-bit timer for longer periods
    parameter MAIN_GREEN_TIME = 24'd5000000;  // 5 seconds at 1MHz clock
    parameter MAIN_AMBER_TIME = 24'd2000000;   // 2 seconds
    parameter CHANGE_TIME = 24'd1000000;       // 1 second (red-amber or red only)
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end
    
    // Timer logic
    always @(posedge clk or posedge reset) begin
        if (reset)
            timer <= 24'd0;
        else if (current_state == next_state)  // Stay in same state, increment timer
            timer <= timer + 1'b1;
        else
            timer <= 24'd0;  // Reset timer when state changes
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: 
                if (timer >= 24'd100000)  // Brief delay in idle
                    next_state = MAIN_GREEN;
                else
                    next_state = IDLE;
                    
            MAIN_GREEN:
                if (timer >= MAIN_GREEN_TIME)
                    next_state = MAIN_AMBER;
                else
                    next_state = MAIN_GREEN;
                    
            MAIN_AMBER:
                if (timer >= MAIN_AMBER_TIME)
                    next_state = SIDE_RED;
                else
                    next_state = MAIN_AMBER;
                    
            SIDE_RED:
                if (timer >= CHANGE_TIME)
                    next_state = SIDE_GREEN;
                else
                    next_state = SIDE_RED;
                    
            SIDE_GREEN:
                if (timer >= MAIN_GREEN_TIME)
                    next_state = MAIN_RED;
                else
                    next_state = SIDE_GREEN;
                    
            MAIN_RED:
                if (timer >= CHANGE_TIME)
                    next_state = MAIN_GREEN;
                else
                    next_state = MAIN_RED;
                    
            default:
                next_state = IDLE;
        endcase
    end
    
    // Output logic - set traffic lights based on current state
    always @(*) begin
        case (current_state)
            IDLE: begin
                main_light = 3'b100;  // Main: Red
                side_light = 3'b100;  // Side: Red
            end
            
            MAIN_GREEN: begin
                main_light = 3'b001;  // Main: Green
                side_light = 3'b100;  // Side: Red
            end
            
            MAIN_AMBER: begin
                main_light = 3'b010;  // Main: Amber
                side_light = 3'b100;  // Side: Red
            end
            
            SIDE_RED: begin
                main_light = 3'b100;  // Main: Red
                side_light = 3'b100;  // Side: Red (both red during transition)
            end
            
            SIDE_GREEN: begin
                main_light = 3'b100;  // Main: Red
                side_light = 3'b001;  // Side: Green
            end
            
            MAIN_RED: begin
                main_light = 3'b100;  // Main: Red
                side_light = 3'b100;  // Side: Red (both red during transition)
            end
            
            default: begin
                main_light = 3'b100;  // Default to red
                side_light = 3'b100;  // Both red for safety
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] main_light;
    wire [2:0] side_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #500 clk = ~clk;  // 1MHz clock (1us period)
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #1000;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #15000000;  // Run for 15 seconds of simulated time
        
        $display("Simulation completed");
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time=%0t ns, State=%b, Main Light=%b, Side Light=%b", 
                 $time, uut.current_state, main_light, side_light);
    end
    
endmodule