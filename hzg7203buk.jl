#!/usr/bin/env julia

# Basic Array Operations in Julia

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array: ", sum_result)

# Calculate the mean of the array
mean_result = mean(arr)
println("Mean of array: ", mean_result)

# Additional array operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Create another array for more operations
arr2 = [2, 4, 6, 8, 10]

println("\nSecond array: ", arr2)
println("Sum of second array: ", sum(arr2))
println("Mean of second array: ", mean(arr2))

# Element-wise operations
println("\nElement-wise sum of both arrays (arr + arr2): ", arr[1:length(arr2)] + arr2)
println("Element-wise product of both arrays (arr[1:5] .* arr2): ", arr[1:length(arr2)] .* arr2)

# Using anonymous functions with arrays
println("\nSquare of each element in first array: ", map(x -> x^2, arr))

# Filtering
println("Elements greater than 5 in first array: ", filter(x -> x > 5, arr))