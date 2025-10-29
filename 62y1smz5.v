// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with red, yellow, and green lights
// The timing can be adjusted by changing the counter values

module traffic_light_fsm(
    input clk,           // System clock
    input reset,         // Reset signal (active high)
    output reg red,      // Red light output
    output reg yellow,   // Yellow light output
    output reg green     // Green light output
);

    // Define states for the traffic light FSM
    parameter RED_STATE     = 3'b001;
    parameter GREEN_STATE   = 3'b010;
    parameter YELLOW_STATE  = 3'b100;
    
    // State register
    reg [2:0] current_state;
    reg [2:0] next_state;
    
    // Timing parameters (in clock cycles)
    parameter RED_TIME     = 20;  // Red light duration
    parameter GREEN_TIME   = 15;  // Green light duration
    parameter YELLOW_TIME  = 5;   // Yellow light duration
    
    // Counter for timing
    reg [7:0] counter;
    
    // State register - synchronous reset
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            counter <= 0;
        end
        else begin
            current_state <= next_state;
            if (next_state != current_state) begin
                counter <= 0;  // Reset counter when changing states
            end
            else if (counter < 30) begin  // Prevent overflow
                counter <= counter + 1;
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                if (counter >= RED_TIME)
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
            end
            
            GREEN_STATE: begin
                if (counter >= GREEN_TIME)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            
            YELLOW_STATE: begin
                if (counter >= YELLOW_TIME)
                    next_state = RED_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            
            default: next_state = RED_STATE;
        endcase
    end
    
    // Output logic - Moore outputs (outputs depend only on current state)
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                red = 1'b1;
                yellow = 1'b0;
                green = 1'b0;
            end
            
            GREEN_STATE: begin
                red = 1'b0;
                yellow = 1'b0;
                green = 1'b1;
            end
            
            YELLOW_STATE: begin
                red = 1'b0;
                yellow = 1'b1;
                green = 1'b0;
            end
            
            default: begin
                red = 1'b1;   // Default to red for safety
                yellow = 1'b0;
                green = 1'b0;
            end
        endcase
    end
    
endmodule

// Testbench for traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    wire red, yellow, green;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .yellow(yellow),
        .green(green)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #10;
        reset = 0;
        
        // Run for several cycles to observe state transitions
        #500;
        
        $display("Test completed");
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time=%0t | Reset=%b | Red=%b | Yellow=%b | Green=%b | State=%b", 
                 $time, reset, red, yellow, green, uut.current_state);
    end
    
endmodule