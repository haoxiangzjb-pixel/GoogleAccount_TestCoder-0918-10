// Замыкание для фильтрации списка, оставляющее только четные числа
def filterEven = { list ->
    return list.findAll { it % 2 == 0 }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterEven(numbers)
println "Original list: $numbers"
println "Filtered list (even numbers only): $evenNumbers"

// Можно использовать и для других типов, если они поддерживают операцию остатка от деления
def filterByCondition = { condition ->
    return { list ->
        return list.findAll(condition)
    }
}

// Пример использования замыкания высшего порядка
def greaterThanFive = filterByCondition { it > 5 }
def filteredByCondition = greaterThanFive(numbers)
println "Numbers greater than 5: $filteredByCondition"
