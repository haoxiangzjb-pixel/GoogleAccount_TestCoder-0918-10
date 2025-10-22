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
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Using a different array for demonstration
arr2 = [2.5, 4.7, 1.3, 8.9, 5.1]
println("\nSecond array: ", arr2)
println("Sum of second array: ", sum(arr2))
println("Mean of second array: ", mean(arr2))

# Function to calculate sum and mean for any array
function calculate_sum_and_mean(input_array)
    s = sum(input_array)
    m = mean(input_array)
    return s, m
end

# Test the function
test_array = [10, 20, 30, 40, 50]
sum_val, mean_val = calculate_sum_and_mean(test_array)
println("\nTest array: ", test_array)
println("Sum: ", sum_val)
println("Mean: ", mean_val)