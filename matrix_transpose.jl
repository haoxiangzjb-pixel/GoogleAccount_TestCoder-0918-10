# 创建一个矩阵
A = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix A:")
display(A)
println()

# 进行转置操作
At = transpose(A)

println("Transposed Matrix A':")
display(At)
println()

# 也可以使用 ' 号进行转置
A_transposed = A'
println("Using ' operator, transposed matrix:")
display(A_transposed)
println()

# 创建另一个不同大小的矩阵进行演示
B = [1 2 3 4; 5 6 7 8]

println("Original Matrix B:")
display(B)
println()

Bt = B'
println("Transposed Matrix B':")
display(Bt)