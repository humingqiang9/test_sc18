# Create a multidimensional array in Julia
using Random

# Create a 3D array (3x4x2)
array_3d = Array{Int64, 3}(undef, 3, 4, 2)
for i in 1:3
    for j in 1:4
        for k in 1:2
            array_3d[i, j, k] = rand(1:100)  # Fill with random integers between 1 and 100
        end
    end
end

# Generate a random filename
random_name = join(rand('a':'z', 10), "") * ".bson"

# Save the array to the file using Julia's built-in Serialization
using Serialization
serialize(random_name, array_3d)

println("Created 3D array and saved to file: ", random_name)
println("Array dimensions: ", size(array_3d))
println("Array content:")
display(array_3d)