-- Haskell recursive function to calculate the length of a list
listLength :: [a] -> Int
listLength [] = 0
listLength (x:xs) = 1 + listLength xs

-- Example usage
exampleList = [1, 2, 3, 4, 5]
result = listLength exampleList
main = print result
