// Testbench for D-FlipFlop
module dff_testbench;
  
  // Declare inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q;
  
  // Instantiate the D-FlipFlop module
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // Toggle clock every 5 time units
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input values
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
    d = 1;
    
    #20;
    
    // End simulation
    $finish;
  end
  
  // Monitor signals
  initial begin
    $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);
  end
  
endmodule

// D-FlipFlop module definition (for completeness)
module dff (
  input clk,
  input reset,
  input d,
  output reg q
);
  
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end
  
endmodule