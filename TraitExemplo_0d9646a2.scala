trait ExemploTrait {
  // Método abstrato
  def metodoAbstrato(x: Int): Int

  // Método concreto
  def metodoConcreto(y: Int): Int = y * 2

  // Outro método concreto com implementação padrão
  def calcular(z: Int): Int = metodoConcreto(z) + 10
}
