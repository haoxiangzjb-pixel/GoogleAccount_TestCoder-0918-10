# 创建一个矩阵并进行转置操作

# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
println(transposed_matrix)

# 也可以使用 ' 做转置操作
transposed_matrix2 = matrix'

println("\n使用 ' 操作符转置后的矩阵:")
println(transposed_matrix2)

# 创建一个非方阵进行测试
rect_matrix = [1 2 3 4; 5 6 7 8]

println("\n矩形矩阵:")
println(rect_matrix)

println("\n矩形矩阵的转置:")
println(transpose(rect_matrix))