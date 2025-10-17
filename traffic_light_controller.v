// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South lights: [2] Red, [1] Yellow, [0] Green
    output reg [2:0] ew_light   // East-West lights: [2] Red, [1] Yellow, [0] Green
);

    // Define states
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,
              NS_YELLOW = 3'b010,
              EW_GREEN = 3'b011,
              EW_YELLOW = 3'b100;

    reg [2:0] current_state, next_state;
    
    // Timer for controlling light durations
    reg [23:0] timer;  // 24-bit timer for longer periods
    parameter NS_GREEN_TIME = 24'd5000000,  // 5 seconds at 1MHz clock
              NS_YELLOW_TIME = 24'd2000000, // 2 seconds at 1MHz clock
              EW_GREEN_TIME = 24'd5000000,  // 5 seconds at 1MHz clock
              EW_YELLOW_TIME = 24'd2000000; // 2 seconds at 1MHz clock

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Timer control
    always @(posedge clk or posedge reset) begin
        if (reset)
            timer <= 24'd0;
        else if (current_state == NS_GREEN && timer < NS_GREEN_TIME)
            timer <= timer + 1'b1;
        else if (current_state == NS_YELLOW && timer < NS_YELLOW_TIME)
            timer <= timer + 1'b1;
        else if (current_state == EW_GREEN && timer < EW_GREEN_TIME)
            timer <= timer + 1'b1;
        else if (current_state == EW_YELLOW && timer < EW_YELLOW_TIME)
            timer <= timer + 1'b1;
        else
            timer <= 24'd0;  // Reset timer when changing states
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = NS_GREEN;
            NS_GREEN: 
                if (timer >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            NS_YELLOW:
                if (timer >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            EW_GREEN:
                if (timer >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            EW_YELLOW:
                if (timer >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            default: next_state = IDLE;
        endcase
    end

    // Output logic - set light values based on current state
    always @(*) begin
        case (current_state)
            IDLE: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b100;  // EW: Red
            end
            NS_GREEN: begin
                ns_light = 3'b001;  // NS: Green
                ew_light = 3'b100;  // EW: Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS: Yellow
                ew_light = 3'b100;  // EW: Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b001;  // EW: Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b010;  // EW: Yellow
            end
            default: begin
                ns_light = 3'b100;  // NS: Red (safe default)
                ew_light = 3'b100;  // EW: Red (safe default)
            end
        endcase
    end

endmodule