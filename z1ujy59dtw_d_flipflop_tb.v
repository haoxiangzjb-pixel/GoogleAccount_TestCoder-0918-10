// Testbench for D Flip-Flop
`timescale 1ns/1ps

module d_flipflop_tb();
  
  // Declare signals
  reg clk;
  reg reset;
  reg d;
  wire q;
  wire q_bar;
  
  // Instantiate the D Flip-Flop (assuming module name is d_flipflop)
  // Note: This assumes you have a D flip-flop module named 'd_flipflop'
  // If your module has a different name/interface, adjust accordingly
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Generate clock
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input combinations
    #10;
    d = 1;
    #20;
    d = 0;
    #20;
    d = 1;
    #20;
    reset = 1;
    #10;
    reset = 0;
    #20;
    d = 1;
    #20;
    d = 0;
    
    // End simulation
    #20;
    $display("Simulation finished");
    $finish;
  end
  
  // Monitor signals
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end

endmodule