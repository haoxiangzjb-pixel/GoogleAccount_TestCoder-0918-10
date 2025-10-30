object EjemploPatternMatching {
  def clasificarDato(dato: Any): String = dato match {
    case s: String => s"Es una cadena: $s"
    case i: Int if i > 0 => s"Es un número entero positivo: $i"
    case i: Int => s"Es un número entero: $i"
    case b: Boolean => s"Es un valor booleano: $b"
    case lista: List[_] => s"Es una lista con ${lista.length} elementos"
    case _ => "Tipo desconocido"
  }

  def main(args: Array[String]): Unit = {
    println(clasificarDato("Hola"))
    println(clasificarDato(42))
    println(clasificarDato(-5))
    println(clasificarDato(true))
    println(clasificarDato(List(1, 2, 3)))
    println(clasificarDato(3.14))
  }
}