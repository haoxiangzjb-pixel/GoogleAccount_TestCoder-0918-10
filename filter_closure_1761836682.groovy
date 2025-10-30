// Замыкание для фильтрации списка
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Четные числа: ${evenNumbers}"

def strings = ["apple", "banana", "cherry", "date", "elderberry"]
def longStrings = filterClosure(strings) { it.length() > 5 }
println "Строки длинее 5 символов: ${longStrings}"

// Альтернативное замыкание с предопределенным условием
def greaterThanFive = { list ->
    return list.findAll { it > 5 }
}

def result = greaterThanFive([1, 3, 6, 8, 10, 2])
println "Числа больше 5: ${result}"