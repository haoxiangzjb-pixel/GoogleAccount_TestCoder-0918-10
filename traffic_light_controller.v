// Traffic Light Controller using Finite State Machine
// Controls traffic lights for a crossroad with main road and side road
// Main road: Red, Yellow, Green lights (MR, MY, MG)
// Side road: Red, Yellow, Green lights (SR, SY, SG)

module traffic_light_controller (
    input wire clk,          // System clock
    input wire reset,        // System reset
    output reg MR, MY, MG,   // Main road lights
    output reg SR, SY, SG    // Side road lights
);

    // Define states for the traffic light controller
    parameter IDLE = 3'b000,
              MAIN_GREEN = 3'b001,
              MAIN_YELLOW = 3'b010,
              SIDE_GREEN = 3'b011,
              SIDE_YELLOW = 3'b100;

    reg [2:0] current_state, next_state;

    // Clock divider to slow down the state transitions
    reg [23:0] counter;
    parameter COUNT_MAX = 24'd25000000; // For 1 second at 25MHz clock

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 24'b0;
        end
        else begin
            if (counter >= COUNT_MAX) begin
                current_state <= next_state;
                counter <= 24'b0;
            end
            else begin
                counter <= counter + 1;
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = MAIN_GREEN;
            MAIN_GREEN: next_state = MAIN_YELLOW;
            MAIN_YELLOW: next_state = SIDE_GREEN;
            SIDE_GREEN: next_state = SIDE_YELLOW;
            SIDE_YELLOW: next_state = MAIN_GREEN; // Loop back to main green
            default: next_state = IDLE;
        endcase
    end

    // Output logic - set the traffic lights based on current state
    always @(*) begin
        // Default: turn off all lights
        MR = 1'b0; MY = 1'b0; MG = 1'b0;
        SR = 1'b0; SY = 1'b0; SG = 1'b0;

        case (current_state)
            IDLE: begin
                // In idle state, both sides show red
                MR = 1'b1; // Main road red
                SR = 1'b1; // Side road red
            end
            MAIN_GREEN: begin
                // Main road green, side road red
                MG = 1'b1; // Main road green
                SR = 1'b1; // Side road red
            end
            MAIN_YELLOW: begin
                // Main road yellow, side road red
                MY = 1'b1; // Main road yellow
                SR = 1'b1; // Side road red
            end
            SIDE_GREEN: begin
                // Main road red, side road green
                MR = 1'b1; // Main road red
                SG = 1'b1; // Side road green
            end
            SIDE_YELLOW: begin
                // Main road red, side road yellow
                MR = 1'b1; // Main road red
                SY = 1'b1; // Side road yellow
            end
            default: begin
                MR = 1'b1; // Default to main red
                SR = 1'b1; // Default to side red
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk, reset;
    wire MR, MY, MG, SR, SY, SG;

    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .MR(MR),
        .MY(MY),
        .MG(MG),
        .SR(SR),
        .SY(SY),
        .SG(SG)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #10 clk = ~clk; // 50MHz clock (20ns period)
    end

    // Stimulus
    initial begin
        reset = 1;
        #100;
        reset = 0;

        // Run simulation for several cycles to observe state transitions
        #1000000; // Run for 100ms
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time=%0t, State=%b, Main(R=%b,Y=%b,G=%b), Side(R=%b,Y=%b,G=%b)", 
                 $time, uut.current_state, MR, MY, MG, SR, SY, SG);
    end

endmodule