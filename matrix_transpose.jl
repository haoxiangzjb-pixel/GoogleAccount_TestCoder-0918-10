# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
display(matrix)

# 对矩阵进行转置操作
transposed_matrix = transpose(matrix)
# 或者可以使用 matrix' (撇号) 进行转置

println("\n转置后的矩阵:")
display(transposed_matrix)