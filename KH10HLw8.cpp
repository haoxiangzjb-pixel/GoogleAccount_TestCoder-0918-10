#include <iostream>
#include <string>

// Classe base
class Animal {
protected:
    std::string nome;
    int idade;

public:
    Animal(std::string n, int i) : nome(n), idade(i) {}

    virtual void fazerSom() const {
        std::cout << "O animal está fazendo um som." << std::endl;
    }

    virtual void mostrarInfo() const {
        std::cout << "Nome: " << nome << ", Idade: " << idade << std::endl;
    }

    virtual ~Animal() {
        std::cout << "Destrutor da classe Animal chamado." << std::endl;
    }
};

// Classe derivada
class Cachorro : public Animal {
private:
    std::string raca;

public:
    Cachorro(std::string n, int i, std::string r) : Animal(n, i), raca(r) {}

    void fazerSom() const override {
        std::cout << "O cachorro está latindo: Au Au!" << std::endl;
    }

    void mostrarInfo() const override {
        std::cout << "Nome: " << nome << ", Idade: " << idade 
                  << ", Raça: " << raca << std::endl;
    }

    ~Cachorro() {
        std::cout << "Destrutor da classe Cachorro chamado." << std::endl;
    }
};

int main() {
    Animal* animal1 = new Animal("Generico", 5);
    Cachorro* cachorro1 = new Cachorro("Rex", 3, "Pastor Alemão");

    std::cout << "--- Informações do Animal ---" << std::endl;
    animal1->mostrarInfo();
    animal1->fazerSom();

    std::cout << "\n--- Informações do Cachorro ---" << std::endl;
    cachorro1->mostrarInfo();
    cachorro1->fazerSom();

    // Polimorfismo: ponteiro de base apontando para objeto derivado
    Animal* animalPolimorfico = cachorro1;
    std::cout << "\n--- Polimorfismo ---" << std::endl;
    animalPolimorfico->mostrarInfo();
    animalPolimorfico->fazerSom();

    delete animal1;
    delete cachorro1;

    return 0;
}
