// Flip-flop JK com reset assíncrono
module flipflop_jk (
    input clk,
    input reset,
    input j,
    input k,
    output reg q,
    output reg q_bar
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        q <= 0;
        q_bar <= 1;
    end
    else begin
        case ({j, k})
            2'b00: ; // Mantém o estado
            2'b01: begin q <= 0; q_bar <= 1; end
            2'b10: begin q <= 1; q_bar <= 0; end
            2'b11: begin q <= ~q; q_bar <= ~q_bar; end
        endcase
    end
end

endmodule