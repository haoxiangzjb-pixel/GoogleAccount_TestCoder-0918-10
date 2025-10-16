fun filterStrings(inputList: List<String>, minLength: Int): List<String> {
    return inputList.filter { it.length >= minLength }
}

fun main() {
    val strings = listOf("hello", "world", "kotlin", "programming", "ai")
    val filtered = filterStrings(strings, 5)
    println(filtered)
}