// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with the following sequence:
// Green -> Yellow -> Red -> Green (repeating)
// Inputs: clock, reset
// Outputs: red, yellow, green lights

module traffic_light_fsm (
    input clk,          // System clock
    input reset,        // Reset signal (active high)
    output reg red,     // Red light output
    output reg yellow,  // Yellow light output
    output reg green    // Green light output
);

    // Define states for the traffic light FSM
    parameter IDLE = 2'b00,
              GREEN = 2'b01,
              YELLOW = 2'b10,
              RED = 2'b11;

    // State register
    reg [1:0] current_state, next_state;

    // Counter for timing control (assuming 1 second per count at 1Hz)
    reg [23:0] counter; // 24-bit counter for longer timing
    parameter GREEN_TIME = 24'd5;   // Green light duration (5 seconds)
    parameter YELLOW_TIME = 24'd2;  // Yellow light duration (2 seconds)
    parameter RED_TIME = 24'd5;     // Red light duration (5 seconds)

    // State register (synchronous)
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 24'd0;
        end else begin
            current_state <= next_state;
            // Update counter based on state
            case (current_state)
                IDLE: counter <= 24'd0;
                GREEN: counter <= counter + 1;
                YELLOW: counter <= counter + 1;
                RED: counter <= counter + 1;
                default: counter <= 24'd0;
            endcase
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: 
                if (reset) 
                    next_state = IDLE;
                else 
                    next_state = GREEN;
                    
            GREEN:
                if (counter >= GREEN_TIME - 1)
                    next_state = YELLOW;
                else
                    next_state = GREEN;
                    
            YELLOW:
                if (counter >= YELLOW_TIME - 1)
                    next_state = RED;
                else
                    next_state = YELLOW;
                    
            RED:
                if (counter >= RED_TIME - 1)
                    next_state = GREEN;
                else
                    next_state = RED;
                    
            default: next_state = IDLE;
        endcase
    end

    // Output logic (Moore outputs - outputs depend only on current state)
    always @(*) begin
        case (current_state)
            IDLE: begin
                red = 1'b0;
                yellow = 1'b0;
                green = 1'b0;
            end
            GREEN: begin
                red = 1'b0;
                yellow = 1'b0;
                green = 1'b1;
            end
            YELLOW: begin
                red = 1'b0;
                yellow = 1'b1;
                green = 1'b0;
            end
            RED: begin
                red = 1'b1;
                yellow = 1'b0;
                green = 1'b0;
            end
            default: begin
                red = 1'b0;
                yellow = 1'b0;
                green = 1'b0;
            end
        endcase
    end

endmodule