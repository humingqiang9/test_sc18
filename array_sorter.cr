require "random"

# Create an array with random elements
original_array = [5, 2, 8, 1, 9, 3, 7, 4, 6]
puts "Original array: #{original_array}"

# Sort the array
sorted_array = original_array.sort
puts "Sorted array: #{sorted_array}"

# Generate a random filename
random_filename = "array_output_#{Random.rand(UInt32)}.txt"

# Write the sorted array to the file
File.write(random_filename, sorted_array.join(", "))

puts "Sorted array saved to file: #{random_filename}"