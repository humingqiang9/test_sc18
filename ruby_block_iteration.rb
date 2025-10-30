# Ruby script to demonstrate iterating through an array using blocks

# Define an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Using .each block to iterate through the array:"
elements.each do |element|
  puts element
end

puts "\nUsing .each_with_index block:"
elements.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

puts "\nUsing block with array of numbers:"
numbers = [1, 2, 3, 4, 5]
puts "Squared values:"
numbers.each { |num| puts num ** 2 }