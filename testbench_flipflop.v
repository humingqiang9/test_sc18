// Bancada de testes para o flip-flop JK
`timescale 1ns/1ps

module testbench_flipflop;

// Declaração de sinais
reg clk;
reg reset;
reg j;
reg k;
wire q;
wire q_bar;

// Instanciação do módulo a ser testado
flipflop_jk uut (
    .clk(clk),
    .reset(reset),
    .j(j),
    .k(k),
    .q(q),
    .q_bar(q_bar)
);

// Geração de clock
initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Clock de 10ns de período (100MHz)
end

// Testes
initial begin
    // Inicialização
    $display("Tempo\tClk\tReset\tJ\tK\tQ\tQ_bar");
    $monitor("%0t\t%b\t%b\t%b\t%b\t%b\t%b", $time, clk, reset, j, k, q, q_bar);
    
    // Reset inicial
    reset = 1;
    j = 0;
    k = 0;
    #10;
    
    // Libera o reset
    reset = 0;
    #10;
    
    // Testa as diferentes combinações de J e K
    // J=0, K=0 - Mantém estado
    j = 0; k = 0;
    #20;
    
    // J=0, K=1 - Limpa (seta Q=0)
    j = 0; k = 1;
    #20;
    
    // J=0, K=0 - Mantém estado
    j = 0; k = 0;
    #20;
    
    // J=1, K=0 - Seta (seta Q=1)
    j = 1; k = 0;
    #20;
    
    // J=0, K=0 - Mantém estado
    j = 0; k = 0;
    #20;
    
    // J=1, K=1 - Toggle
    j = 1; k = 1;
    #40;  // Toggle por 4 períodos de clock
    
    // Testa reset assíncrono
    reset = 1;
    #10;
    reset = 0;
    #20;
    
    // Finaliza simulação
    $finish;
end

endmodule