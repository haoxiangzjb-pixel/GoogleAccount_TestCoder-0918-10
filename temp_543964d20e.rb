#!/usr/bin/env ruby

# Create an array of elements
array = [1, 2, 3, 4, 5, "hello", "world", 6.28, "Ruby", "block"]

puts "Iterating through array using each block:"
array.each do |element|
  puts element
end

puts "\nUsing block with index:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

puts "\nUsing select block to filter numbers:"
numbers = array.select { |element| element.is_a?(Numeric) }
puts "Numbers in the array: #{numbers}"

puts "\nUsing map block to transform elements:"
transformed = array.map { |element| element.to_s.upcase if element.respond_to?(:to_s) }
puts "Transformed elements: #{transformed.compact}"