/**
 * Filters a list of strings based on the provided predicate
 * @param strings The input list of strings to filter
 * @param predicate A function that determines if a string should be included in the result
 * @return A new list containing only the strings that match the predicate
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter { predicate(it) }
}

/**
 * Example usage of the filterStrings function
 */
fun main() {
    val inputStrings = listOf("apple", "", "banana", "cherry", "", "date", "apricot")
    
    // Filter out empty strings
    val nonEmptyStrings = filterStrings(inputStrings) { it.isNotEmpty() }
    println("Non-empty strings: $nonEmptyStrings")
    
    // Filter strings that start with 'a'
    val stringsStartingWithA = filterStrings(inputStrings) { it.startsWith('a', ignoreCase = true) }
    println("Strings starting with 'a': $stringsStartingWithA")
    
    // Filter strings with length greater than 5
    val longStrings = filterStrings(inputStrings) { it.length > 5 }
    println("Strings with length > 5: $longStrings")
}