open System
open System.IO

// Function to generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let fileName = 
        [|1..10|] 
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String
    sprintf "%s%s" fileName extension

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    
    sprintf """Original numbers: %A
Sum: %d
Average: %.2f
Max: %d
Min: %d
Squared values: %A""" numbers sum average max min squared

// Main program
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

let processedResult = processNumbers numbers

// Generate a random filename with .txt extension
let randomFileName = generateRandomFileName ".txt"

// Save the processed result to the file
File.WriteAllText(randomFileName, processedResult)

printfn "Processed numbers list: %A" numbers
printfn "Results saved to file: %s" randomFileName
printfn "File contents:\n%s" processedResult