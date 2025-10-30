// Тестовая плата для D-триггера
module dff_testbench;
  
  // Объявление сигналов
  reg clk;
  reg reset;
  reg d;
  wire q;
  wire q_bar;
  
  // Создание экземпляра тестируемого модуля (предполагаемый D-триггер)
  d_flip_flop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Генерация тактового сигнала
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10
  end
  
  // Основной тестовый процесс
  initial begin
    // Инициализация сигналов
    reset = 1;
    d = 0;
    
    // Сброс
    #10;
    reset = 0;
    
    // Тестирование различных значений на входе D
    #10;
    d = 1;
    #20;
    d = 0;
    #20;
    d = 1;
    #20;
    d = 0;
    #20;
    
    // Тестирование сброса
    reset = 1;
    #10;
    reset = 0;
    #20;
    
    // Повторное тестирование
    d = 1;
    #20;
    d = 0;
    #20;
    
    $display("Тест завершен");
    $finish;
  end
  
  // Мониторинг сигналов
  initial begin
    $monitor("Time=%0t, CLK=%b, RESET=%b, D=%b, Q=%b, Q_BAR=%b", $time, clk, reset, d, q, q_bar);
  end

endmodule