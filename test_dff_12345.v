// Testbench for D Flip-Flop
module test_d_flipflop;
    
    // Declare signals
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;
    
    // Instantiate the D flip-flop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );
    
    // Generate clock signal (10 time units period)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        reset = 0;
        
        // Test different input values
        #10 d = 1;
        #20 d = 0;
        #20 d = 1;
        #20 d = 0;
        
        // Test reset again
        #10 reset = 1;
        #10 reset = 0;
        #10 d = 1;
        
        // Finish simulation
        #30 $finish;
    end
    
    // Monitor signals
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_bar: %b", $time, reset, d, q, q_bar);
    end

endmodule