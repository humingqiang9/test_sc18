// F# program to process a list of numbers

open System

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Processing functions
let square x = x * x
let isEven x = x % 2 = 0
let sum a b = a + b

// Process the list: square even numbers, keep odd numbers as is
let processedNumbers = 
    numbers
    |> List.map (fun x -> if isEven x then square x else x)

// Calculate sum of processed numbers
let total = List.fold sum 0 processedNumbers

// Find the maximum value
let maxValue = List.max processedNumbers

// Print results
printfn "Original numbers: %A" numbers
printfn "Processed numbers (even numbers squared): %A" processedNumbers
printfn "Sum of processed numbers: %d" total
printfn "Maximum value in processed list: %d" maxValue

// Additional processing: filter numbers greater than 10
let filteredNumbers = List.filter (fun x -> x > 10) processedNumbers
printfn "Numbers greater than 10 after processing: %A" filteredNumbers