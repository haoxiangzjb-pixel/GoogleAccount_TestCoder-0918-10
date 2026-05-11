#ifndef RECTANGULO_H
#define RECTANGULO_H

class Rectangulo {
private:
    double base;
    double altura;

public:
    // Constructor
    Rectangulo(double b, double a) : base(b), altura(a) {}

    // Método para calcular el área
    double area() const {
        return base * altura;
    }

    // Método para calcular el perímetro
    double perimetro() const {
        return 2 * (base + altura);
    }

    // Getters
    double getBase() const { return base; }
    double getAltura() const { return altura; }

    // Setters
    void setBase(double b) { base = b; }
    void setAltura(double a) { altura = a; }
};

#endif // RECTANGULO_H
