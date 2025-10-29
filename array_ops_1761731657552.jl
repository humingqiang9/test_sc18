# Julia script for basic array operations

using Statistics

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array elements: ", sum_result)

# Calculate the mean of the array
mean_result = mean(arr)
println("Mean of array elements: ", mean_result)

# Additional array operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))
println("Sorted array: ", sort(arr))

# Create another array with random values
using Random
random_arr = rand(1:100, 10)  # 10 random integers between 1 and 100
println("Random array: ", random_arr)
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))

# Perform operations on a 2D array
matrix = [1 2 3; 4 5 6; 7 8 9]
println("Matrix: ")
display(matrix)
println("Sum of all elements in matrix: ", sum(matrix))
println("Mean of all elements in matrix: ", mean(matrix))