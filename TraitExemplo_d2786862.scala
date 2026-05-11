trait ExemploTrait {
  // Método abstrato (deve ser implementado pela classe que usar o trait)
  def metodoAbstrato(): String

  // Método concreto com implementação padrão
  def metodoConcreto(): String = {
    "Este é um método concreto do trait: " + metodoAbstrato()
  }

  // Outro método concreto com lógica adicional
  def calcular(x: Int, y: Int): Int = {
    x + y
  }
}
