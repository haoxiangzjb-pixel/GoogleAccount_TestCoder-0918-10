# Julia script for basic array operations

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum
sum_result = sum(arr)
println("Sum of array: ", sum_result)

# Calculate mean
mean_result = mean(arr)
println("Mean of array: ", mean_result)

# Additional operations
max_val = maximum(arr)
min_val = minimum(arr)
println("Maximum value: ", max_val)
println("Minimum value: ", min_val)

# Calculate standard deviation
std_dev = std(arr)
println("Standard deviation: ", std_dev)

# Create a 2D array and perform operations
matrix = [1 2 3; 4 5 6; 7 8 9]
println("2D Array (Matrix):")
println(matrix)

# Sum of all elements in 2D array
matrix_sum = sum(matrix)
println("Sum of 2D array: ", matrix_sum)

# Mean of 2D array
matrix_mean = mean(matrix)
println("Mean of 2D array: ", matrix_mean)

using Statistics