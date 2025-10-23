#!/usr/bin/env ruby

# Array to iterate through
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Using each block to iterate through array:"
array.each do |element|
  puts element
end

puts "\nUsing each block with a different approach:"
array.each { |element| puts "Element: #{element}" }

puts "\nUsing map block to transform and print:"
doubled = array.select { |element| element.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numeric values: #{doubled}"

puts "\nUsing select block to filter and print:"
strings = array.select { |element| element.is_a?(String) }
puts "String elements: #{strings}"