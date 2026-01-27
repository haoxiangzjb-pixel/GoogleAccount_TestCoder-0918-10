// Тестовая плата для D-триггера
module dff_testbench;

    // Сигналы
    reg clk, rst, d;
    wire q, q_bar;
    
    // Время задержки
    localparam T = 10;
    
    // Модуль D-триггера (подключается к тестируемому модулю)
    dff uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );
    
    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #(T/2) clk = ~clk;
    end
    
    // Инициализация тестов
    initial begin
        // Начальные значения
        rst = 1;
        d = 0;
        
        // Выход из сброса
        #5 rst = 0;
        
        // Тест 1: Установка d=1
        #10 d = 1;
        
        // Тест 2: Изменение на d=0
        #20 d = 0;
        
        // Тест 3: Переключение обратно на d=1
        #20 d = 1;
        
        // Завершение моделирования
        #30 $stop;
    end
    
    // Вывод результатов
    initial begin
        $monitor("Time=%0t | CLK=%b | RST=%b | D=%b | Q=%b | Q_BAR=%b", 
                 $time, clk, rst, d, q, q_bar);
    end

endmodule

// Модель D-триггера для тестирования
module dff (
    input clk,
    input rst,
    input d,
    output reg q,
    output q_bar
);
    assign q_bar = ~q;
    
    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 0;
        else
            q <= d;
    end
endmodule