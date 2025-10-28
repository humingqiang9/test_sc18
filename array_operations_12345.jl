# Julia script for basic array operations

# Import the Statistics package for mean function
using Statistics

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array: ", array_mean)

# Additional operations
array_length = length(arr)
println("Length of array: ", array_length)

array_max = maximum(arr)
println("Maximum value in array: ", array_max)

array_min = minimum(arr)
println("Minimum value in array: ", array_min)

# Create another array to demonstrate more operations
arr2 = [2, 4, 6, 8, 10]

println("\nSecond array: ", arr2)
println("Sum of second array: ", sum(arr2))
println("Mean of second array: ", mean(arr2))

# Element-wise operations
println("\nElement-wise addition of both arrays (arr + arr2 for common elements):")
for i in 1:min(length(arr), length(arr2))
    println("$(arr[i]) + $(arr2[i]) = $(arr[i] + arr2[i])")
end

# Using built-in functions
println("\nUsing built-in functions:")
println("Sum using built-in function: ", sum([1, 2, 3, 4, 5]))
println("Mean using built-in function: ", mean([1, 2, 3, 4, 5]))