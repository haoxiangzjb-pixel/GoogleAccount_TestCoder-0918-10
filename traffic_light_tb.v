// Testbench for Traffic Light Controller
// This testbench verifies the functionality of the traffic light FSM

module traffic_light_tb;

    // Inputs
    reg clk;
    reg reset;
    
    // Outputs
    wire red;
    wire yellow;
    wire green;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .yellow(yellow),
        .green(green)
    );
    
    // Clock generation (1 second period to simulate real timing)
    initial begin
        clk = 0;
        forever #500 clk = ~clk; // Toggle every 500 time units (1000 time units = 1 second)
    end
    
    // Test sequence
    initial begin
        // Initialize
        $display("Time\tRed\tYellow\tGreen\tState");
        $monitor("%0t\t%b\t%b\t%b", $time, red, yellow, green);
        
        // Apply reset
        reset = 1;
        #1000;
        
        // Release reset and start the traffic light sequence
        reset = 0;
        #10000; // Run for 10 seconds to see multiple cycles
        
        // Finish simulation
        $finish;
    end

endmodule