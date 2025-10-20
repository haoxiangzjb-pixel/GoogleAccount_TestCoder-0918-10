# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate other basic statistics
function basic_stats(arr)
    println("Array: ", arr)
    println("Sum: ", calculate_sum(arr))
    println("Mean: ", calculate_mean(arr))
    println("Length: ", length(arr))
    println("Minimum: ", minimum(arr))
    println("Maximum: ", maximum(arr))
    println("Standard Deviation: ", std(arr))
end

# Import Statistics package for mean and std functions
using Statistics

# Example usage
println("Basic Array Operations in Julia")
println("="^35)

# Create sample arrays
sample_array1 = [1, 2, 3, 4, 5]
sample_array2 = [10.5, 20.3, 15.7, 8.9, 12.1, 18.4]

println("Sample Array 1:")
basic_stats(sample_array1)

println()
println("Sample Array 2:")
basic_stats(sample_array2)

# Test with random array
println()
println("Random Array (10 elements between 1 and 100):")
random_array = rand(1:100, 10)
basic_stats(random_array)