fun filterStrings(stringList: List<String>): List<String> {
    return stringList.filter { it.contains("a", ignoreCase = true) }
}

fun main() {
    val inputList = listOf("Hello", "Apple", "World", "Banana", "Kotlin")
    val filteredList = filterStrings(inputList)
    println(filteredList)
}