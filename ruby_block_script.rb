#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Using each block to iterate through the array and print elements
puts "Using each block to iterate:"
array.each do |element|
  puts element
end

puts "\nUsing map block to iterate and transform:"
doubled_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers: #{doubled_numbers}"

puts "\nUsing collect block to iterate:"
squared_numbers = array.select { |item| item.is_a?(Numeric) && item.is_a?(Integer) }.collect { |num| num ** 2 }
puts "Squared numbers: #{squared_numbers}"

# Using block with index
puts "\nUsing each_with_index block:"
array.each_with_index do |element, index|
  puts "Index: #{index}, Element: #{element}"
end