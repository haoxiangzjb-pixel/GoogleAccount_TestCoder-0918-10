// F# program to process a list of numbers
open System

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average numbers
    let max = List.max numbers
    let min = List.min numbers
    let evenCount = numbers |> List.filter (fun x -> x % 2 = 0) |> List.length
    let oddCount = numbers |> List.filter (fun x -> x % 2 <> 0) |> List.length
    
    (sum, average, max, min, evenCount, oddCount)

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let (sum, avg, max, min, evenCount, oddCount) = processNumbers numbers

// Print results
printfn "Original list: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" avg
printfn "Max: %d" max
printfn "Min: %d" min
printfn "Count of even numbers: %d" evenCount
printfn "Count of odd numbers: %d" oddCount

// Additional processing: square each number
let squaredNumbers = List.map (fun x -> x * x) numbers
printfn "Squared numbers: %A" squaredNumbers