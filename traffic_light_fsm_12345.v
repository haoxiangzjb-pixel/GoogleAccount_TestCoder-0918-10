// Traffic Light Controller using Finite State Machine
// Controls traffic lights for two directions (North-South and East-West)

module traffic_light_controller (
    input clk,
    input reset,
    output reg [2:0] ns_light,  // North-South light: [2]=Red, [1]=Yellow, [0]=Green
    output reg [2:0] ew_light   // East-West light: [2]=Red, [1]=Yellow, [0]=Green
);

// State definitions
parameter RED_NS = 3'b001;
parameter YELLOW_NS = 3'b010;
parameter GREEN_NS = 3'b100;
parameter RED_EW = 3'b001;
parameter YELLOW_EW = 3'b010;
parameter GREEN_EW = 3'b100;

// Timer values (in clock cycles)
parameter RED_NS_TIME = 20;    // Red for North-South
parameter YELLOW_NS_TIME = 5;  // Yellow for North-South
parameter GREEN_NS_TIME = 15;  // Green for North-South
parameter RED_EW_TIME = 20;    // Red for East-West
parameter YELLOW_EW_TIME = 5;  // Yellow for East-West
parameter GREEN_EW_TIME = 15;  // Green for East-West

// State machine states
parameter NS_RED = 4'b0001;
parameter NS_YELLOW = 4'b0010;
parameter NS_GREEN = 4'b0100;
parameter EW_RED = 4'b1000;

// Internal signals
reg [3:0] current_state, next_state;
reg [4:0] timer;
reg [4:0] timer_limit;

// State register
always @(posedge clk or posedge reset) begin
    if (reset)
        current_state <= NS_GREEN;
    else
        current_state <= next_state;
end

// Timer
always @(posedge clk or posedge reset) begin
    if (reset) begin
        timer <= 0;
    end
    else if (current_state != next_state) begin  // State changed
        timer <= 0;
    end
    else begin
        timer <= timer + 1;
    end
end

// Timer limit based on current state
always @(*) begin
    case (current_state)
        NS_GREEN: timer_limit = GREEN_NS_TIME;
        NS_YELLOW: timer_limit = YELLOW_NS_TIME;
        NS_RED: timer_limit = RED_NS_TIME;
        EW_RED: timer_limit = RED_EW_TIME;
        default: timer_limit = 5'd10;
    endcase
end

// Next state logic
always @(*) begin
    case (current_state)
        NS_GREEN: 
            if (timer >= GREEN_NS_TIME)
                next_state = NS_YELLOW;
            else
                next_state = NS_GREEN;
                
        NS_YELLOW:
            if (timer >= YELLOW_NS_TIME)
                next_state = NS_RED;
            else
                next_state = NS_YELLOW;
                
        NS_RED:
            if (timer >= RED_NS_TIME)
                next_state = EW_RED;  // Transition to East-West green
            else
                next_state = NS_RED;
                
        EW_RED:  // This state handles East-West green and yellow
            if (timer >= RED_EW_TIME)
                next_state = NS_GREEN;  // Go back to North-South green
            else
                next_state = EW_RED;
                
        default:
            next_state = NS_GREEN;
    endcase
end

// Output logic
always @(*) begin
    case (current_state)
        // North-South Green, East-West Red
        NS_GREEN: begin
            ns_light = 3'b100;  // Green for NS
            ew_light = 3'b001;  // Red for EW
        end
        // North-South Yellow, East-West Red
        NS_YELLOW: begin
            ns_light = 3'b010;  // Yellow for NS
            ew_light = 3'b001;  // Red for EW
        end
        // North-South Red, East-West Red (transition state)
        NS_RED: begin
            ns_light = 3'b001;  // Red for NS
            ew_light = 3'b001;  // Red for EW
        end
        // North-South Red, East-West Green
        EW_RED: begin
            ns_light = 3'b001;  // Red for NS
            ew_light = 3'b100;  // Green for EW
        end
        default: begin
            ns_light = 3'b001;  // Default to Red for NS
            ew_light = 3'b001;  // Default to Red for EW
        end
    endcase
end

endmodule

// Testbench module
module traffic_light_tb;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Stimulus
    initial begin
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #500;
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS: R=%b Y=%b G=%b | EW: R=%b Y=%b G=%b | State: %h", 
                 $time, 
                 ns_light[2], ns_light[1], ns_light[0],
                 ew_light[2], ew_light[1], ew_light[0],
                 uut.current_state);
    end
    
endmodule