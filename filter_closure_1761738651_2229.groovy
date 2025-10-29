#!/usr/bin/env groovy

// Замыкание для фильтрации списка
def filterClosure = { predicate ->
    return { list ->
        return list.findAll { item -> predicate(item) }
    }
}

// Пример использования:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure({ it % 2 == 0 })(numbers)
println "Четные числа: ${evenNumbers}"

def strings = ["apple", "banana", "cherry", "date", "elderberry"]
def longStrings = filterClosure({ it.length() > 5 })(strings)
println "Строки длиной больше 5 символов: ${longStrings}"

def filterByCondition = filterClosure({ it > 3 })
def filteredNumbers = filterByCondition(numbers)
println "Числа больше 3: ${filteredNumbers}"