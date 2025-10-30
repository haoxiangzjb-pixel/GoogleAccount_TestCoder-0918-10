#!/usr/bin/env groovy

// Exemplo de closure em Groovy para manipular coleções
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Closure para filtrar números pares
def filterEven = { it % 2 == 0 }

// Closure para dobrar o valor
def doubleValue = { it * 2 }

// Closure para somar dois valores
def sum = { a, b -> a + b }

println "Coleção original: ${numbers}"

// Usando o closure para filtrar números pares
def evenNumbers = numbers.findAll(filterEven)
println "Números pares: ${evenNumbers}"

// Usando o closure para dobrar valores dos números pares
def doubledEvenNumbers = evenNumbers.collect(doubleValue)
println "Números pares dobrados: ${doubledEvenNumbers}"

// Usando o closure para somar todos os números dobrados
def total = doubledEvenNumbers.inject(0, sum)
println "Soma total dos números pares dobrados: ${total}"

// Exemplo de closure como parâmetro de função
def processCollection = { collection, closure ->
    return collection.collect(closure)
}

def squaredNumbers = processCollection(numbers, { it ** 2 })
println "Quadrados dos números: ${squaredNumbers}"

// Closure com múltiplos parâmetros
def multiply = { x, y -> x * y }
def result = numbers.find { it > 5 }.with { n -> multiply(n, 10) }
println "Primeiro número > 5 multiplicado por 10: ${result}"