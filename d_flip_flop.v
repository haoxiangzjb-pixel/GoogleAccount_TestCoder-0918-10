// D Flip-Flop with reset
`timescale 1ns/1ps

module dff(
  input clk,
  input reset,
  input d,
  output reg q,
  output q_bar
);

  // Assign the inverted output
  assign q_bar = ~q;

  // Positive edge triggered D flip-flop with asynchronous reset
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;  // Reset output to 0
    else
      q <= d;  // Store input value
  end

endmodule