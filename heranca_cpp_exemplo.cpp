#include <iostream>
#include <string>

// Classe base
class Animal {
protected:
    std::string nome;
    int idade;

public:
    // Construtor da classe base
    Animal(std::string n, int i) : nome(n), idade(i) {
        std::cout << "Construtor da classe Animal chamado para " << nome << std::endl;
    }

    // Método virtual para demonstrar polimorfismo
    virtual void fazerSom() {
        std::cout << nome << " está fazendo um som genérico." << std::endl;
    }

    // Método para mostrar informações do animal
    void mostrarInfo() {
        std::cout << "Nome: " << nome << ", Idade: " << idade << " anos" << std::endl;
    }

    // Destrutor da classe base
    virtual ~Animal() {
        std::cout << "Destrutor da classe Animal chamado para " << nome << std::endl;
    }
};

// Classe derivada
class Cachorro : public Animal {
private:
    std::string raca;

public:
    // Construtor da classe derivada
    Cachorro(std::string n, int i, std::string r) : Animal(n, i), raca(r) {
        std::cout << "Construtor da classe Cachorro chamado para " << nome << std::endl;
    }

    // Sobrescrita do método fazerSom da classe base
    void fazerSom() override {
        std::cout << nome << " está latindo: Au au!" << std::endl;
    }

    // Método específico da classe derivada
    void mostrarRaca() {
        std::cout << "Raça: " << raca << std::endl;
    }

    // Destrutor da classe derivada
    ~Cachorro() {
        std::cout << "Destrutor da classe Cachorro chamado para " << nome << std::endl;
    }
};

// Função para demonstrar o uso das classes
int main() {
    std::cout << "=== Demonstração de Herança em C++ ===" << std::endl;

    // Criando um objeto da classe base
    Animal* animal1 = new Animal("Bicho", 5);
    animal1->fazerSom();
    animal1->mostrarInfo();

    std::cout << std::endl;

    // Criando um objeto da classe derivada
    Animal* cachorro1 = new Cachorro("Rex", 3, "Labrador");
    cachorro1->fazerSom();  // Chama o método sobrescrito
    cachorro1->mostrarInfo();

    // Acessando método específico da classe derivada (necessário fazer cast)
    Cachorro* cachorro_real = dynamic_cast<Cachorro*>(cachorro1);
    if (cachorro_real) {
        cachorro_real->mostrarRaca();
    }

    std::cout << std::endl;

    // Demonstrando polimorfismo
    Cachorro dog("Bobby", 2, "Poodle");
    dog.fazerSom();  // Chama o método sobrescrito
    dog.mostrarInfo();
    dog.mostrarRaca();

    // Liberação de memória
    delete animal1;
    delete cachorro1;

    return 0;
}