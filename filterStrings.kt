/**
 * Function that filters a list of strings based on a given predicate
 * @param strings List of strings to filter
 * @param predicate Function that determines if a string should be included in the result
 * @return A new list containing only the strings that match the predicate
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Example usage:
fun main() {
    val inputList = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Filter strings that start with 'a'
    val filteredStartWithA = filterStrings(inputList) { it.startsWith('a') }
    println("Strings starting with 'a': $filteredStartWithA")
    
    // Filter strings with length greater than 5
    val filteredLongStrings = filterStrings(inputList) { it.length > 5 }
    println("Strings with length > 5: $filteredLongStrings")
    
    // Filter strings containing the letter 'e'
    val filteredContainE = filterStrings(inputList) { it.contains('e') }
    println("Strings containing 'e': $filteredContainE")
}