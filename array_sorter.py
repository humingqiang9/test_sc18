import random

# Create an array with random elements
original_array = [5, 2, 8, 1, 9, 3, 7, 4, 6]
print(f"Original array: {original_array}")

# Sort the array
sorted_array = sorted(original_array)
print(f"Sorted array: {sorted_array}")

# Generate a random filename
random_filename = f"array_output_{random.randint(10000, 99999)}.txt"

# Write the sorted array to the file
with open(random_filename, 'w') as f:
    f.write(", ".join(map(str, sorted_array)))

print(f"Sorted array saved to file: {random_filename}")