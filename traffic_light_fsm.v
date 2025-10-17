// Traffic Light Controller using Finite State Machine
module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] car_lights,     // [2] Red, [1] Yellow, [0] Green
    output reg [2:0] ped_lights     // [2] Red, [1] Yellow, [0] Green
);

    // Define states
    parameter IDLE = 3'b000;
    parameter CAR_GREEN = 3'b001;
    parameter CAR_YELLOW = 3'b010;
    parameter CAR_RED_PED_GREEN = 3'b011;
    parameter PED_YELLOW = 3'b100;
    parameter COUNT = 4'd10;  // Counter for state timing

    // Internal signals
    reg [2:0] current_state, next_state;
    reg [15:0] counter;
    reg [3:0] counter_max;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Counter for timing
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            counter <= 16'd0;
        end
        else if (current_state != next_state) begin  // State changed
            counter <= 16'd0;
        end
        else begin
            counter <= counter + 1;
        end
    end

    // Next state logic
    always @(*) begin
        case(current_state)
            IDLE: begin
                if (counter >= 16'd50000000)  // Initial wait time
                    next_state = CAR_GREEN;
                else
                    next_state = IDLE;
            end
            
            CAR_GREEN: begin
                if (counter >= 16'd150000000)  // Green for 15 seconds (approx)
                    next_state = CAR_YELLOW;
                else
                    next_state = CAR_GREEN;
            end
            
            CAR_YELLOW: begin
                if (counter >= 16'd50000000)  // Yellow for 5 seconds (approx)
                    next_state = CAR_RED_PED_GREEN;
                else
                    next_state = CAR_YELLOW;
            end
            
            CAR_RED_PED_GREEN: begin
                if (counter >= 16'd100000000)  // Pedestrian green for 10 seconds (approx)
                    next_state = PED_YELLOW;
                else
                    next_state = CAR_RED_PED_GREEN;
            end
            
            PED_YELLOW: begin
                if (counter >= 16'd20000000)  // Pedestrian yellow for 2 seconds (approx)
                    next_state = CAR_GREEN;
                else
                    next_state = PED_YELLOW;
            end
            
            default: next_state = IDLE;
        endcase
    end

    // Output logic - Determine light states based on current state
    always @(*) begin
        case(current_state)
            IDLE: begin
                car_lights = 3'b100;  // Red light for cars
                ped_lights = 3'b100;  // Red light for pedestrians
            end
            
            CAR_GREEN: begin
                car_lights = 3'b001;  // Green light for cars
                ped_lights = 3'b100;  // Red light for pedestrians
            end
            
            CAR_YELLOW: begin
                car_lights = 3'b010;  // Yellow light for cars
                ped_lights = 3'b100;  // Red light for pedestrians
            end
            
            CAR_RED_PED_GREEN: begin
                car_lights = 3'b100;  // Red light for cars
                ped_lights = 3'b001;  // Green light for pedestrians
            end
            
            PED_YELLOW: begin
                car_lights = 3'b100;  // Red light for cars
                ped_lights = 3'b010;  // Yellow light for pedestrians
            end
            
            default: begin
                car_lights = 3'b100;  // Default to red for cars
                ped_lights = 3'b100;  // Default to red for pedestrians
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    wire [2:0] car_lights;
    wire [2:0] ped_lights;

    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .car_lights(car_lights),
        .ped_lights(ped_lights)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period = 100MHz clock
    end

    // Stimulus
    initial begin
        // Initialize
        reset = 1;
        #20;
        reset = 0;

        // Run simulation for some time
        #5000;

        // Display final values
        $display("Final car lights: %b, ped lights: %b", car_lights, ped_lights);
        
        $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t, State=%b, Car Lights=[R=%b,Y=%b,G=%b], Ped Lights=[R=%b,Y=%b,G=%b]", 
                 $time, uut.current_state, 
                 car_lights[2], car_lights[1], car_lights[0],
                 ped_lights[2], ped_lights[1], ped_lights[0]);
    end

endmodule