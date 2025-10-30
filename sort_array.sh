#!/bin/bash

# Create an array with some elements
array=(5 2 8 1 9 3 7 4 6)

echo "Original array: ${array[@]}"

# Sort the array
sorted_array=($(printf '%s\n' "${array[@]}" | sort -n))

echo "Sorted array: ${sorted_array[@]}"

# Generate a random filename
random_name="array_$(shuf -i 100000-999999 -n 1).txt"

# Write the sorted array to the file
echo "${sorted_array[@]}" | tr ' ' ',' > "$random_name"

echo "Sorted array saved to file: $random_name"