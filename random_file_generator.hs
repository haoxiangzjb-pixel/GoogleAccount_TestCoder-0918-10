import Data.List
import System.CPUTime
import Data.Time
import Data.Char

-- Haskell recursive function to calculate the length of a list
listLength :: [a] -> Int
listLength [] = 0
listLength (x:xs) = 1 + listLength xs

-- Convert a number to a string with letters
numberToString :: Integer -> String
numberToString n = map (\d -> ['a'..'z'] !! fromInteger (d `mod` 26)) (digits n)
  where
    digits 0 = [0]
    digits x = digits (x `div` 10) ++ [x `mod` 10]

-- Create a filename based on current CPU time
generateRandomFilename :: IO String
generateRandomFilename = do
    cpuTime <- getCPUTime
    let baseName = take 10 $ numberToString cpuTime ++ "abcdefghij"  -- Ensure at least 10 chars
    return $ baseName ++ ".hs"

-- Main function
main :: IO ()
main = do
    -- Generate a random filename
    randomFileName <- generateRandomFilename
    putStrLn $ "Generated random filename: " ++ randomFileName
    
    -- Content to write to the file
    let fileContent = "-- Haskell recursive function to calculate the length of a list\n" ++
                      "listLength :: [a] -> Int\n" ++
                      "listLength [] = 0\n" ++
                      "listLength (x:xs) = 1 + listLength xs\n" ++
                      "\n" ++
                      "-- Example usage\n" ++
                      "exampleList = [1, 2, 3, 4, 5]\n" ++
                      "result = listLength exampleList\n" ++
                      "main = print result\n"
    
    -- Write the function to the randomly named file
    writeFile randomFileName fileContent
    putStrLn $ "Successfully wrote the listLength function to " ++ randomFileName
    
    -- Also print the content that was written
    putStrLn "\nContent written to the file:"
    putStrLn fileContent