// Traffic Light Controller using Finite State Machine
module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] traffic_light // [2] = Red, [1] = Yellow, [0] = Green
);

    // Define states
    parameter RED_STATE    = 3'b001;
    parameter GREEN_STATE  = 3'b010;
    parameter YELLOW_STATE = 3'b100;

    // State register
    reg [2:0] current_state, next_state;

    // Timer for state duration
    reg [23:0] timer; // 24-bit timer for longer delays
    parameter RED_TIME = 24'd5000000;     // Time for red light (adjust for simulation)
    parameter GREEN_TIME = 24'd3000000;   // Time for green light
    parameter YELLOW_TIME = 24'd1000000;  // Time for yellow light

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            timer <= 24'd0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                timer <= 24'd0; // Reset timer when changing states
            end else begin
                timer <= timer + 24'd1;
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                if (timer >= RED_TIME)
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
            end
            GREEN_STATE: begin
                if (timer >= GREEN_TIME)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            YELLOW_STATE: begin
                if (timer >= YELLOW_TIME)
                    next_state = RED_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            default: next_state = RED_STATE;
        endcase
    end

    // Output logic
    always @(*) begin
        case (current_state)
            RED_STATE: traffic_light = 3'b100;      // Red light on (binary: 100)
            GREEN_STATE: traffic_light = 3'b010;    // Green light on (binary: 010)
            YELLOW_STATE: traffic_light = 3'b001;   // Yellow light on (binary: 001)
            default: traffic_light = 3'b100;        // Default to red
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] traffic_light;

    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .traffic_light(traffic_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10 time unit period
    end

    // Stimulus
    initial begin
        $display("Time\tRed\tYellow\tGreen\tState");
        reset = 1;
        #20;
        reset = 0;

        // Run simulation for a while to see state transitions
        #100000;

        $finish;
    end

    // Monitor outputs
    always @(posedge clk) begin
        if (!reset) begin
            $display("%0t\t%b\t%b\t%b", 
                     $time, 
                     traffic_light[2], // Red
                     traffic_light[1], // Yellow
                     traffic_light[0]); // Green
        end
    end

endmodule