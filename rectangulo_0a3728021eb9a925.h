#ifndef RECTANGULO_H
#define RECTANGULO_H

class Rectangulo {
private:
    double base;
    double altura;

public:
    // Constructor por defecto
    Rectangulo() : base(0.0), altura(0.0) {}

    // Constructor con parámetros
    Rectangulo(double b, double a) : base(b), altura(a) {}

    // Setter para la base
    void setBase(double b) {
        base = b;
    }

    // Setter para la altura
    void setAltura(double a) {
        altura = a;
    }

    // Getter para la base
    double getBase() const {
        return base;
    }

    // Getter para la altura
    double getAltura() const {
        return altura;
    }

    // Método para calcular el área
    double area() const {
        return base * altura;
    }

    // Método para calcular el perímetro
    double perimetro() const {
        return 2.0 * (base + altura);
    }
};

#endif // RECTANGULO_H
