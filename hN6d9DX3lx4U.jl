# Basic Array Operations in Julia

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
    println()
end

# Import Statistics package for mean and std functions
using Statistics

# Example arrays
array1 = [1, 2, 3, 4, 5]
array2 = [10.5, 20.3, 30.7, 40.1, 50.9]
array3 = [100, -50, 0, 75, -25]

println("Basic Array Operations in Julia")
println("="^30)

# Perform operations on example arrays
basic_stats(array1)
basic_stats(array2)
basic_stats(array3)

# Additional array operations
println("Additional Operations:")
println("Element-wise addition (array1 + array2[1:5]): ", array1 .+ array2)
println("Element-wise multiplication (array1 .* 2): ", array1 .* 2)
println("Array concatenation: ", vcat(array1, array2))