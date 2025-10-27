// Testbench for D-flipflop module
module testbench_dff();
    
    // Declare signals
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;
    
    // Instantiate the D-flipflop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );
    
    // Clock generation - 10 time units period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clk every 5 time units
    end
    
    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        $display("Time: %0t, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Release reset
        reset = 0;
        #10;
        $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Test with D = 0
        d = 0;
        #10;
        $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Test with D = 1
        d = 1;
        #10;
        $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Test with D = 0 again
        d = 0;
        #10;
        $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Test with reset again
        reset = 1;
        #10;
        $display("Time: %0t, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // Release reset and test
        reset = 0;
        #10;
        $display("Time: %0t, Reset=0, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
        
        // End simulation
        #20;
        $finish;
    end
    
    // Monitor all signals
    initial begin
        $monitor("Time: %0t | CLK=%b, RESET=%b, D=%b, Q=%b, Q_bar=%b", 
                 $time, clk, reset, d, q, q_bar);
    end
    
endmodule