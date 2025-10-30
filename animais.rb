# Classe base
class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "O animal faz um som"
  end

  def nome
    @nome
  end
end

# Classe derivada que herda de Animal
class Cachorro < Animal
  def initialize(nome)
    super(nome)  # Chama o construtor da classe pai
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "O #{@nome} late: Au au!"
  end
end

# Exemplo de uso
cachorro = Cachorro.new("Rex")
puts cachorro.nome
puts cachorro.fazer_som