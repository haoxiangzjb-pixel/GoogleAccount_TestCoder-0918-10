# Julia script to create a matrix and perform transpose operation

# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix:")
display(matrix)

# Perform transpose operation
transposed_matrix = transpose(matrix)
# Alternative: transposed_matrix = matrix'

println("\nTransposed matrix:")
display(transposed_matrix)

# Create another example with a non-square matrix
matrix2 = [1 2 3 4; 5 6 7 8]

println("\nSecond matrix (non-square):")
display(matrix2)

transposed_matrix2 = matrix2'
println("\nTransposed second matrix:")
display(transposed_matrix2)