// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 3 states: Green, Yellow, Red
// The timing can be adjusted by changing the COUNTER_MAX value

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] lights   // Output: [2] Red, [1] Yellow, [0] Green
);

    // Timing parameters - adjust these to change timing
    parameter COUNTER_MAX = 25000000; // Counter max value for 1 second at 25MHz clock
    parameter GREEN_TIME = 5 * COUNTER_MAX;  // 5 seconds for green
    parameter YELLOW_TIME = 2 * COUNTER_MAX; // 2 seconds for yellow
    parameter RED_TIME = 5 * COUNTER_MAX;    // 5 seconds for red

    // State definitions
    parameter RED_STATE = 2'b00,
                GREEN_STATE = 2'b01,
                YELLOW_STATE = 2'b10;

    // Internal registers
    reg [1:0] current_state, next_state;
    reg [$bits(COUNTER_MAX)-1:0] counter;

    // State register - updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            counter <= 0;
        end else begin
            if (counter >= get_timeout_threshold(current_state)) begin
                current_state <= next_state;
                counter <= 0;
            end else begin
                counter <= counter + 1;
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            RED_STATE: next_state = GREEN_STATE;
            GREEN_STATE: next_state = YELLOW_STATE;
            YELLOW_STATE: next_state = RED_STATE;
            default: next_state = RED_STATE;
        endcase
    end

    // Function to get timeout threshold for each state
    function [$bits(COUNTER_MAX)-1:0] get_timeout_threshold;
        input [1:0] state;
        begin
            case (state)
                RED_STATE: get_timeout_threshold = RED_TIME;
                GREEN_STATE: get_timeout_threshold = GREEN_TIME;
                YELLOW_STATE: get_timeout_threshold = YELLOW_TIME;
                default: get_timeout_threshold = RED_TIME;
            endcase
        end
    endfunction

    // Output logic - control the lights based on current state
    always @(*) begin
        case (current_state)
            RED_STATE: lights = 3'b100;      // Red on, others off
            GREEN_STATE: lights = 3'b001;    // Green on, others off
            YELLOW_STATE: lights = 3'b010;   // Yellow on, others off
            default: lights = 3'b100;        // Default to red
        endcase
    end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;

    reg clk;
    reg reset;
    wire [2:0] lights;

    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );

    // Clock generation - 25MHz clock (40ns period)
    initial begin
        clk = 0;
        forever #20 clk = ~clk; // Toggle every 20ns (40ns period = 25MHz)
    end

    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #100;
        reset = 0;

        // Run for a few cycles to observe state transitions
        #100000000; // Run for about 100ms

        $display("Simulation completed");
        $finish;
    end

    // Monitor state changes
    initial begin
        $monitor("Time: %0t ns, State: %b, Lights [R Y G]: %b", $time, uut.current_state, lights);
    end

endmodule