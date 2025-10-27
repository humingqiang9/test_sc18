# 创建一个矩阵并进行转置操作的Julia程序

# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
display(matrix)
println()

# 进行转置操作
transposed_matrix = transpose(matrix)

println("转置后的矩阵:")
display(transposed_matrix)
println()

# 创建另一个不同大小的矩阵作为示例
matrix2 = [1 2 3 4; 5 6 7 8]

println("第二个矩阵 (2x4):")
display(matrix2)
println()

# 对第二个矩阵进行转置
transposed_matrix2 = transpose(matrix2)

println("第二个矩阵转置后 (4x2):")
display(transposed_matrix2)
println()

# 使用' operator作为转置的另一种方式
println("使用'操作符进行转置:")
matrix3 = [1 2; 3 4; 5 6]
println("原矩阵3:")
display(matrix3)
println("转置后:")
display(matrix3')