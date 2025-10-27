open System
open System.IO

// Function to process a list of numbers (for example, square each number and filter even results)
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number
    |> List.filter (fun x -> x % 2 = 0)  // Keep only even results

// Generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [1..10] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> System.String
    sprintf "%s%s" randomString extension

// Example list of numbers to process
let originalNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers originalNumbers

// Print the original and processed numbers
printfn "Original numbers: %A" originalNumbers
printfn "Processed numbers: %A" processedNumbers

// Generate a random filename and save the results
let fileName = generateRandomFileName ".txt"
let content = sprintf "Original numbers: %A\nProcessed numbers: %A" originalNumbers processedNumbers

File.WriteAllText(fileName, content)
printfn "Results saved to file: %s" fileName