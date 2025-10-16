# Ruby script using blocks to iterate through an array

# Create an array of sample elements
arr = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Use each block to iterate and print elements
puts 'Using each block:'
arr.each { |element| puts element }

# Another example with numbers
numbers = [1, 2, 3, 4, 5]
puts "\nUsing each block with numbers:"
numbers.each { |num| puts "Number: #{num}" }

# Using map to transform elements
puts "\nUsing map block to transform elements:"
uppercase = arr.map { |element| element.upcase }
uppercase.each { |element| puts element }