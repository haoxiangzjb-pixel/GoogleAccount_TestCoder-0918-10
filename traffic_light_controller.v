// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] NS_light,  // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] EW_light   // East-West lights: [2]Red, [1]Yellow, [0]Green
);

// Define states for the traffic light controller
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,   // North-South Green, East-West Red
          NS_YELLOW = 3'b010,  // North-South Yellow, East-West Red
          EW_GREEN = 3'b011,   // North-South Red, East-West Green
          EW_YELLOW = 3'b100;  // North-South Red, East-West Yellow

// Internal signals
reg [2:0] current_state, next_state;
reg [23:0] counter;  // 24-bit counter for timing (enough for ~16M clock cycles)
parameter NS_GREEN_TIME = 24'd5000000;   // Time for NS Green (e.g., 5 seconds at 1MHz)
parameter NS_YELLOW_TIME = 24'd1000000;  // Time for NS Yellow (e.g., 1 second at 1MHz)
parameter EW_GREEN_TIME = 24'd5000000;   // Time for EW Green (e.g., 5 seconds at 1MHz)
parameter EW_YELLOW_TIME = 24'd1000000;  // Time for EW Yellow (e.g., 1 second at 1MHz)

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        counter <= 24'd0;
    end
    else begin
        current_state <= next_state;
        if (current_state == next_state)  // Stay in state, increment counter
            counter <= counter + 1;
        else  // Changing state, reset counter
            counter <= 24'd0;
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
            if (counter >= NS_YELLOW_TIME) next_state = EW_GREEN;
            else next_state = NS_YELLOW;
            
        EW_GREEN:
            if (counter >= EW_GREEN_TIME) next_state = EW_YELLOW;
            else next_state = EW_GREEN;
            
        EW_YELLOW:
            if (counter >= EW_YELLOW_TIME) next_state = NS_GREEN;
            else next_state = EW_YELLOW;
            
        default: next_state = IDLE;
    endcase
end

// Output logic
always @(*) begin
    case (current_state)
        IDLE: begin
            NS_light = 3'b100;  // North-South: Red
            EW_light = 3'b100;  // East-West: Red
        end
        NS_GREEN: begin
            NS_light = 3'b001;  // North-South: Green
            EW_light = 3'b100;  // East-West: Red
        end
        NS_YELLOW: begin
            NS_light = 3'b010;  // North-South: Yellow
            EW_light = 3'b100;  // East-West: Red
        end
        EW_GREEN: begin
            NS_light = 3'b100;  // North-South: Red
            EW_light = 3'b001;  // East-West: Green
        end
        EW_YELLOW: begin
            NS_light = 3'b100;  // North-South: Red
            EW_light = 3'b010;  // East-West: Yellow
        end
        default: begin
            NS_light = 3'b100;  // Default: Red
            EW_light = 3'b100;  // Default: Red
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
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period (50MHz if time units are ns)
    end
    
    // Initialize and run simulation
    initial begin
        // Initialize signals
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #150000000;  // Run for ~150 million time units
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time=%0t, Reset=%b, NS_Light=[R%b,Y%b,G%b], EW_Light=[R%b,Y%b,G%b]", 
                 $time, reset, NS_light[2], NS_light[1], NS_light[0], 
                 EW_light[2], EW_light[1], EW_light[0]);
    end
    
    // Write VCD file for waveform viewing
    initial begin
        $dumpfile("traffic_light_controller.vcd");
        $dumpvars(0, tb_traffic_light_controller);
    end
endmodule