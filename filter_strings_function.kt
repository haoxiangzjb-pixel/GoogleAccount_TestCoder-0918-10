fun filterStrings(stringList: List<String>, filterPredicate: (String) -> Boolean): List<String> {
    return stringList.filter(filterPredicate)
}

// Пример использования:
fun main() {
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry")
    val filtered = filterStrings(strings) { it.length > 5 }
    println("Строки с длиной больше 5 символов: $filtered")
    
    val startsWithA = filterStrings(strings) { it.startsWith("a", ignoreCase = true) }
    println("Строки, начинающиеся с 'a': $startsWithA")
}