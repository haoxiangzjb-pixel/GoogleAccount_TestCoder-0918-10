#!/usr/bin/env ruby

# Array of elements to iterate through
elements = ["apple", "banana", "cherry", "date", "elderberry"]

puts "Using each block to iterate through the array:"
elements.each do |element|
  puts element
end

puts "\nUsing map block to transform and print elements:"
elements.map { |element| puts "Fruit: #{element}" }

puts "\nUsing select block to filter and print elements with length > 5:"
long_elements = elements.select { |element| element.length > 5 }
long_elements.each { |element| puts element }

puts "\nUsing a range with block iteration:"
(1..5).each { |num| puts "Number: #{num}" }