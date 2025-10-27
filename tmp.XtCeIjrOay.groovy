def filterClosure = { predicate ->
    return { list ->
        return list.findAll { item -> predicate(item) }
    }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Фильтруем четные числа
def evenFilter = filterClosure { it % 2 == 0 }
def evenNumbers = evenFilter(numbers)
println "Четные числа: ${evenNumbers}"

// Фильтруем числа больше 5
def greaterThanFiveFilter = filterClosure { it > 5 }
def filteredNumbers = greaterThanFiveFilter(numbers)
println "Числа больше 5: ${filteredNumbers}"

// Фильтруем строки по длине
def strings = ["hello", "world", "Groovy", "closure", "filter"]
def longStringFilter = filterClosure { it.length() > 5 }
def longStrings = longStringFilter(strings)
println "Строки длиннее 5 символов: ${longStrings}"
