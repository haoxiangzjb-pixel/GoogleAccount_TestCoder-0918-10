fun filterStringsByLength(strings: List<String>, minLength: Int): List<String> {
    return strings.filter { it.length >= minLength }
}

fun main() {
    val inputStrings = listOf("hello", "hi", "kotlin", "programming", "fun")
    val filteredStrings = filterStringsByLength(inputStrings, 4)
    println("Original: $inputStrings")
    println("Filtered (min length 4): $filteredStrings")
}