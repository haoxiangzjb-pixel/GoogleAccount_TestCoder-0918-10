// F# program to process a list of numbers

open System

// Function to calculate sum of numbers
let sumNumbers numbers = 
    List.sum numbers

// Function to calculate average of numbers
let averageNumbers numbers = 
    if List.isEmpty numbers then 0.0
    else 
        let sum = List.sum numbers
        float sum / float (List.length numbers)

// Function to find maximum number
let maxNumber numbers = 
    if List.isEmpty numbers then None
    else Some(List.max numbers)

// Function to find minimum number
let minNumber numbers = 
    if List.isEmpty numbers then None
    else Some(List.min numbers)

// Function to filter even numbers
let evenNumbers numbers = 
    List.filter (fun x -> x % 2 = 0) numbers

// Function to filter odd numbers
let oddNumbers numbers = 
    List.filter (fun x -> x % 2 <> 0) numbers

// Main processing function
let processNumbers inputList =
    printfn "Original list: %A" inputList
    printfn "Sum: %d" (sumNumbers inputList)
    printfn "Average: %.2f" (averageNumbers inputList)
    printfn "Maximum: %A" (maxNumber inputList)
    printfn "Minimum: %A" (minNumber inputList)
    printfn "Even numbers: %A" (evenNumbers inputList)
    printfn "Odd numbers: %A" (oddNumbers inputList)
    printfn "---"

// Example usage with different lists
let numbers1 = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
let numbers2 = [15; 23; 8; 42; 7; 91; 12]
let numbers3 = [-5; -2; 0; 3; 8; -1; 15]

printfn "Processing list 1:"
processNumbers numbers1

printfn "Processing list 2:"
processNumbers numbers2

printfn "Processing list 3:"
processNumbers numbers3

// Generate random list
let random = Random()
let randomList = [for _ in 1..10 -> random.Next(1, 100)]
printfn "Processing random list:"
processNumbers randomList

printfn "Program completed successfully!"