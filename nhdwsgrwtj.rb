#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, "hello", "world", 10, 15, "Ruby"]

puts "Using .each block to iterate through the array:"
array.each do |element|
  puts element
end

puts "\nUsing .each_with_index block:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

puts "\nUsing block with different syntax:"
array.each { |element| puts "Element: #{element}" }

puts "\nUsing select with block to filter elements:"
numbers = array.select { |item| item.is_a?(Numeric) }
puts "Numbers in the array: #{numbers}"

puts "\nUsing map with block to transform elements:"
doubled_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers: #{doubled_numbers}"

puts "\nUsing reject with block to exclude elements:"
non_numbers = array.reject { |item| item.is_a?(Numeric) }
puts "Non-numeric elements: #{non_numbers}"
