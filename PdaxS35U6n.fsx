// F# program to process a list of numbers
open System

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25; 30]

// Function to filter even numbers
let getEvenNumbers lst = 
    lst |> List.filter (fun x -> x % 2 = 0)

// Function to square each number
let squareNumbers lst = 
    lst |> List.map (fun x -> x * x)

// Function to calculate sum of numbers
let sumNumbers lst = 
    lst |> List.sum

// Function to calculate average of numbers
let avgNumbers lst = 
    if List.isEmpty lst then 0.0
    else 
        let sum = lst |> List.sum
        float sum / float (List.length lst)

// Function to find max number
let maxNumber lst = 
    match lst with
    | [] -> None
    | _ -> Some (lst |> List.max)

// Function to find min number
let minNumber lst = 
    match lst with
    | [] -> None
    | _ -> Some (lst |> List.min)

// Process the numbers
let evenNumbers = getEvenNumbers numbers
let squaredNumbers = squareNumbers numbers
let sum = sumNumbers numbers
let average = avgNumbers numbers
let max = maxNumber numbers
let min = minNumber numbers

// Print results
printfn "Original numbers: %A" numbers
printfn "Even numbers: %A" evenNumbers
printfn "Squared numbers: %A" squaredNumbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Max: %A" max
printfn "Min: %A" min

// Save results to a text file
let results = 
    sprintf 
        "Original numbers: %A\nEven numbers: %A\nSquared numbers: %A\nSum: %d\nAverage: %.2f\nMax: %A\nMin: %A"
        numbers evenNumbers squaredNumbers sum average max min

System.IO.File.WriteAllText("number_processing_results.txt", results)
printfn "\nResults saved to number_processing_results.txt"