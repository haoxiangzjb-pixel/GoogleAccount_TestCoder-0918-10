#!/usr/bin/env ruby

# Array to iterate through
fruits = ["apple", "banana", "orange", "grape", "kiwi"]

# Using a block to iterate through the array and print each element
puts "Iterating through the array using a block:"
fruits.each do |fruit|
  puts fruit
end

# Alternative syntax using curly braces
numbers = [1, 2, 3, 4, 5]
puts "\nIterating through numbers using a block with curly braces:"
numbers.each { |number| puts number }

# Using block with index
puts "\nIterating with index using each_with_index:"
fruits.each_with_index do |fruit, index|
  puts "#{index + 1}. #{fruit}"
end