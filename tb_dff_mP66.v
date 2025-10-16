// Тестовая плата для D-триггера
`timescale 1ns/1ps

module tb_dff;

    reg clk;
    reg rst_n;
    reg d;
    wire q;

    // Instantiate the D flip-flop
    dff uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period (100MHz clock)
    end

    // Test sequence
    initial begin
        // Initialize signals
        rst_n = 0;
        d = 0;
        
        // Release reset after 10ns
        #10;
        rst_n = 1;
        
        // Apply test vectors
        #10 d = 1;      // Set D to 1 on next clock edge
        #10 $display("Time: %0t, D: %b, Q: %b", $time, d, q);
        
        #10 d = 0;      // Set D to 0 on next clock edge
        #10 $display("Time: %0t, D: %b, Q: %b", $time, d, q);
        
        #10 d = 1;      // Set D to 1 on next clock edge
        #10 $display("Time: %0t, D: %b, Q: %b", $time, d, q);
        
        #20;
        $display("Test completed.");
        $finish;
    end

endmodule