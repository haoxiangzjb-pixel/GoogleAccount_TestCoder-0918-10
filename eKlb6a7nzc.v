// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input clk,
    input reset,
    output reg [2:0] NS_light,  // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] EW_light   // East-West lights: [2]Red, [1]Yellow, [0]Green
);

// Define states for the traffic light controller
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,    // North-South Green, East-West Red
          NS_YELLOW = 3'b010,   // North-South Yellow, East-West Red
          EW_GREEN = 3'b011,    // North-South Red, East-West Green
          EW_YELLOW = 3'b100;   // North-South Red, East-West Yellow

reg [2:0] current_state, next_state;

// Counter for timing control
reg [21:0] counter;  // 22-bit counter for timing
parameter NS_GREEN_TIME = 22'd50000000,  // 50 million cycles (about 5 seconds at 10MHz)
          YELLOW_TIME = 22'd10000000,    // 10 million cycles (about 1 second at 10MHz)
          EW_GREEN_TIME = 22'd50000000;  // 50 million cycles (about 5 seconds at 10MHz)

always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        counter <= 22'b0;
    end else begin
        current_state <= next_state;
        if (current_state != next_state) begin
            counter <= 22'b0;  // Reset counter when state changes
        end else begin
            counter <= counter + 1;
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE: 
            if (!reset) next_state = NS_GREEN;
            else next_state = IDLE;
            
        NS_GREEN:
            if (counter >= NS_GREEN_TIME) next_state = NS_YELLOW;
            else next_state = NS_GREEN;
            
        NS_YELLOW:
            if (counter >= YELLOW_TIME) next_state = EW_GREEN;
            else next_state = NS_YELLOW;
            
        EW_GREEN:
            if (counter >= EW_GREEN_TIME) next_state = EW_YELLOW;
            else next_state = EW_GREEN;
            
        EW_YELLOW:
            if (counter >= YELLOW_TIME) next_state = NS_GREEN;
            else next_state = EW_YELLOW;
            
        default: next_state = IDLE;
    endcase
end

// Output logic
always @(*) begin
    case (current_state)
        IDLE: begin
            NS_light = 3'b100;  // Red
            EW_light = 3'b100;  // Red
        end
        NS_GREEN: begin
            NS_light = 3'b001;  // Green
            EW_light = 3'b100;  // Red
        end
        NS_YELLOW: begin
            NS_light = 3'b010;  // Yellow
            EW_light = 3'b100;  // Red
        end
        EW_GREEN: begin
            NS_light = 3'b100;  // Red
            EW_light = 3'b001;  // Green
        end
        EW_YELLOW: begin
            NS_light = 3'b100;  // Red
            EW_light = 3'b010;  // Yellow
        end
        default: begin
            NS_light = 3'b100;  // Red
            EW_light = 3'b100;  // Red
        end
    endcase
end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] NS_light;
    wire [2:0] EW_light;
    
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period (100MHz)
    end
    
    // Test sequence
    initial begin
        $display("Time, NS_light (R Y G), EW_light (R Y G)");
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #1500000000;  // Run for about 150 million cycles
        
        $finish;
    end
    
    // Monitor outputs
    always @(posedge clk) begin
        if (!reset) begin
            $display("%0t ns, NS: %b%b%b, EW: %b%b%b", 
                     $time, 
                     NS_light[2], NS_light[1], NS_light[0],
                     EW_light[2], EW_light[1], EW_light[0]);
        end
    end
    
endmodule