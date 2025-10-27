// F# program to process a list of numbers with different operations

open System

// Define a list of floating point numbers
let floatNumbers = [1.5; 2.7; 3.2; 4.8; 5.1; 6.9; 7.3; 8.6; 9.4; 10.2]

// Function to round a number
let round x = Math.Round(x, 2)

// Function to check if a number is greater than 5
let isGreaterThanFive x = x > 5.0

// Process the list: round numbers and filter those greater than 5
let processedFloats = 
    floatNumbers
    |> List.map round
    |> List.filter isGreaterThanFive

// Calculate average of original numbers
let average = 
    floatNumbers 
    |> List.sum 
    |> fun sum -> sum / (float floatNumbers.Length)

// Find minimum value in processed list
let minValue = List.min processedFloats

// Print results
printfn "Original floating numbers: %A" floatNumbers
printfn "Processed numbers (rounded and filtered > 5): %A" processedFloats
printfn "Average of original numbers: %.2f" average
printfn "Minimum value in processed list: %.2f" minValue

// Create a function that applies multiple operations
let complexOperation x = 
    let squared = x * x
    let addedTen = squared + 10.0
    round(addedTen / 3.0)

// Apply complex operation to each number in the original list
let complexResults = List.map complexOperation floatNumbers
printfn "Results after complex operation: %A" complexResults