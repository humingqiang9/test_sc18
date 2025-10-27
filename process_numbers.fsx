open System
open System.IO

// Function to process a list of numbers (example: calculate squares)
let processNumbers numbers =
    List.map (fun x -> x * x) numbers

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers numbers

// Generate a random filename
let random = Random()
let fileName = sprintf "output_%d.txt" (random.Next(10000, 99999))

// Save the processed numbers to the file
let content = 
    processedNumbers
    |> List.map string
    |> String.concat ", "
    |> sprintf "Original: %s\nProcessed (squared): %s" (String.concat ", " (List.map string numbers))

File.WriteAllText(fileName, content)

printfn "Processed numbers saved to %s" fileName
printfn "Original numbers: %A" numbers
printfn "Processed numbers: %A" processedNumbers