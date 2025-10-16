// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with 3 states:
// - Red (stop)
// - Yellow (prepare to stop/go)
// - Green (go)

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] lights   // 3-bit output: [2] Red, [1] Yellow, [0] Green
);

    // Define states for the traffic light FSM
    typedef enum logic [1:0] {
        RED_STATE   = 2'b00,  // Red light on
        GREEN_STATE = 2'b01,  // Green light on
        YELLOW_STATE = 2'b10  // Yellow light on
    } state_t;
    
    state_t current_state, next_state;
    
    // Timer counter to control duration of each light
    reg [23:0] timer; // 24-bit timer for longer delays
    parameter RED_TIME = 24'd5000000;     // Time for red light (adjust for simulation)
    parameter GREEN_TIME = 24'd3000000;   // Time for green light
    parameter YELLOW_TIME = 24'd1000000;  // Time for yellow light
    
    // State register - updates on clock edge
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            timer <= 24'd0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                timer <= 24'd0;  // Reset timer when changing states
            end else begin
                timer <= timer + 24'd1;  // Increment timer
            end
        end
    end
    
    // Next state logic - determines next state based on current state and timer
    always_comb begin
        case (current_state)
            RED_STATE: begin
                if (timer >= RED_TIME - 1) begin
                    next_state = GREEN_STATE;
                end else begin
                    next_state = RED_STATE;
                end
            end
            
            GREEN_STATE: begin
                if (timer >= GREEN_TIME - 1) begin
                    next_state = YELLOW_STATE;
                end else begin
                    next_state = GREEN_STATE;
                end
            end
            
            YELLOW_STATE: begin
                if (timer >= YELLOW_TIME - 1) begin
                    next_state = RED_STATE;
                end else begin
                    next_state = YELLOW_STATE;
                end
            end
            
            default: next_state = RED_STATE;  // Safety: default to red
        endcase
    end
    
    // Output logic - sets the light outputs based on current state
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            lights <= 3'b100;  // Initially red light on
        end else begin
            case (current_state)
                RED_STATE: lights <= 3'b100;    // Red only
                GREEN_STATE: lights <= 3'b001;  // Green only
                YELLOW_STATE: lights <= 3'b010; // Yellow only
                default: lights <= 3'b100;      // Default to red
            endcase
        end
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Clock generation - 50 MHz clock (20ns period)
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // Toggle every 10 time units
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #50;
        reset = 0;
        
        // Run for several cycles to observe state transitions
        #100000000;  // Run for a long time to see multiple cycles
        
        $display("Simulation completed");
        $finish;
    end
    
    // Monitor state changes
    initial begin
        $monitor("Time: %0t | State: %b | Lights (R,Y,G): %b", $time, uut.current_state, lights);
    end

endmodule