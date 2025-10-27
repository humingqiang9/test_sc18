// Testbench for D Flip-Flop
module dff_testbench;
  
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D Flip-Flop module
  // Assuming the DFF module is named 'dff' with inputs clk, reset, d and outputs q, q_bar
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10 time units period
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test sequence
    #10;
    d = 1;      // Set D to 1
    #10;
    d = 0;      // Set D to 0
    #10;
    d = 1;      // Set D to 1
    #10;
    reset = 1;  // Apply reset again
    #10;
    reset = 0;
    #10;
    d = 1;
    #10;
    d = 0;
    
    // End simulation
    #20;
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time=%0t, CLK=%b, RESET=%b, D=%b, Q=%b, Q_BAR=%b", $time, clk, reset, d, q, q_bar);
  end

endmodule