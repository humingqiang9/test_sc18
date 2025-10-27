// F# program to process a list of numbers
open System

// Function to process a list of numbers
let processNumbers numbers =
    printfn "Original list: %A" numbers
    
    // Filter out negative numbers
    let positiveNumbers = List.filter (fun x -> x >= 0) numbers
    printfn "Positive numbers: %A" positiveNumbers
    
    // Square each number
    let squaredNumbers = List.map (fun x -> x * x) positiveNumbers
    printfn "Squared numbers: %A" squaredNumbers
    
    // Calculate sum
    let sum = List.sum squaredNumbers
    printfn "Sum of squared positive numbers: %d" sum
    
    // Find maximum value
    let maxVal = 
        match squaredNumbers with
        | [] -> None
        | _ -> Some (List.max squaredNumbers)
    printfn "Maximum value: %A" maxVal
    
    (positiveNumbers, squaredNumbers, sum, maxVal)

// Example usage
let numbers = [1; -2; 3; 4; -5; 6; 7; -8; 9; 10]
let result = processNumbers numbers

// Additional processing: calculate average of positive numbers
let (positiveNums, _, _, _) = result
if List.length positiveNums > 0 then
    let average = (float (List.sum positiveNums)) / (float (List.length positiveNums))
    printfn "Average of positive numbers: %.2f" average
else
    printfn "No positive numbers to calculate average"

printfn "Processing completed successfully!"