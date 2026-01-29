// Ejemplo de cadenas interpoladas en Groovy
def nombre = "Mundo"
def saludo = "Hola, ${nombre}!"
println saludo

// Interpolación con expresiones
def x = 10
def y = 5
def resultado = "La suma de ${x} + ${y} es ${x + y}"
println resultado

// Interpolación con métodos
def frase = "Groovy es divertido"
def mayusculas = "En mayúsculas: ${frase.toUpperCase()}"
println mayusculas

// Interpolación con objetos
def persona = [nombre: "Ana", edad: 30]
def info = "Nombre: ${persona.nombre}, Edad: ${persona.edad}"
println info
