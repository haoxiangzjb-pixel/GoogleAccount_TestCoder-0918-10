# Julia script for basic array operations

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional operations
array_length = length(arr)
println("Length of array: ", array_length)

array_max = maximum(arr)
println("Maximum value in array: ", array_max)

array_min = minimum(arr)
println("Minimum value in array: ", array_min)

# Calculate the product of all elements
array_product = prod(arr)
println("Product of array elements: ", array_product)

# Create another array to demonstrate more operations
arr2 = [2, 4, 6, 8, 10]

println("\nSecond array: ", arr2)

# Element-wise operations
elementwise_sum = arr2 .+ arr[1:length(arr2)]  # Adding corresponding elements
println("Element-wise addition (first 5 elements of first array + second array): ", elementwise_sum)

# Calculate mean of second array
mean_arr2 = mean(arr2)
println("Mean of second array: ", mean_arr2)