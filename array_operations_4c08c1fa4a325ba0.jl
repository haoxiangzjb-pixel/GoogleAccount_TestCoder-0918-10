# Julia script for basic array operations

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate other basic statistics
function calculate_min(arr)
    return minimum(arr)
end

function calculate_max(arr)
    return maximum(arr)
end

# Example array
my_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", my_array)

# Calculate and display results
println("Sum of array: ", calculate_sum(my_array))
println("Mean of array: ", calculate_mean(my_array))
println("Minimum value: ", calculate_min(my_array))
println("Maximum value: ", calculate_max(my_array))

# Additional examples with different arrays
println("\nTesting with different arrays:")

# Array of random numbers
random_array = rand(5)
println("Random array: ", random_array)
println("Sum: ", calculate_sum(random_array))
println("Mean: ", calculate_mean(random_array))

# Array with negative numbers
mixed_array = [-5, -2, 0, 3, 7, -1]
println("\nMixed array (with negative numbers): ", mixed_array)
println("Sum: ", calculate_sum(mixed_array))
println("Mean: ", calculate_mean(mixed_array))
