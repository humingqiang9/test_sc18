# Create an array in Crystal, sort its elements, and save to a file with random name

# Create an array with some elements
array = [5, 2, 8, 1, 9, 3, 7, 4, 6]

puts "Original array: #{array}"

# Sort the array
sorted_array = array.sort

puts "Sorted array: #{sorted_array}"

# Generate a random filename
random_name = "array_#{rand(1000000)}.txt"

# Write the sorted array to the file
File.write(random_name, sorted_array.join(", "))

puts "Sorted array saved to file: #{random_name}"