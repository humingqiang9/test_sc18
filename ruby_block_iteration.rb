#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Iterating through array using each block:"
array.each do |element|
  puts element
end

puts "\nIterating using map block (demonstrating transformation):"
doubled_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers: #{doubled_numbers}"

puts "\nIterating using select block:"
string_elements = array.select { |item| item.is_a?(String) }
puts "String elements: #{string_elements}"