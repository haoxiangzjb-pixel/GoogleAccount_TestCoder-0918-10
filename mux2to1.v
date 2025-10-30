// Módulo Verilog para un multiplexor 2:1
module mux2to1(
    input wire [7:0] data0,    // Entrada 0
    input wire [7:0] data1,    // Entrada 1
    input wire sel,            // Seleccionador
    output reg [7:0] out       // Salida
);

    always @(*) begin
        if (sel == 1'b0)
            out = data0;
        else
            out = data1;
    end

endmodule