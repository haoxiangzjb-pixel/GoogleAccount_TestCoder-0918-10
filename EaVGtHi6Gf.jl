# Create a matrix
A = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix A:")
display(A)

# Perform transpose operation
A_transpose = transpose(A)  # or A'

println("\nTransposed Matrix A':")
display(A_transpose)

# You can also use the shorthand ' operator for transpose
A_transpose2 = A'
println("\nUsing ' operator for transpose:")
display(A_transpose2)