// Groovy closure for filtering a list
// This closure filters elements based on a condition

def filterClosure = { list, condition ->
    list.findAll(condition)
}

// Example usage:
// def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
// def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
// println evenNumbers
