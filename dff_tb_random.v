// Тестовая плата для D-триггера
module dff_testbench;
  
  // Объявление сигналов
  reg clk;
  reg rst;
  reg d;
  wire q;
  
  // Инстанс D-триггера (предполагаем, что модуль называется dff)
  dff uut (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q)
  );
  
  // Генерация тактового сигнала
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10
  end
  
  // Тестирование
  initial begin
    // Инициализация
    rst = 1;
    d = 0;
    
    // Сброс
    #10;
    rst = 0;
    
    // Тестовые векторы
    #10 d = 1;  // Установка D в 1
    #10 d = 0;  // Установка D в 0
    #10 d = 1;  // Установка D в 1
    #10 d = 1;  // Поддержание D в 1
    #10 d = 0;  // Установка D в 0
    
    // Завершение симуляции
    #20 $finish;
  end
  
  // Отображение результатов
  initial begin
    $monitor("Time: %0t | CLK: %b | RST: %b | D: %b | Q: %b", $time, clk, rst, d, q);
  end

endmodule