#!/usr/bin/env ruby

# 定义一个数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "使用each块遍历数组:"
array.each do |element|
  puts element
end

puts "\n使用each_with_index块遍历数组，同时获取索引:"
array.each_with_index do |element, index|
  puts "索引: #{index}, 元素: #{element}"
end

# 使用select和块来过滤数组元素
puts "\n只打印数字元素:"
numbers = array.select { |element| element.is_a?(Numeric) }
numbers.each { |num| puts num }

# 使用map和块来转换数组元素
puts "\n将数字元素乘以2:"
doubled = array.map do |element|
  if element.is_a?(Numeric)
    element * 2
  else
    element
  end
end
doubled.each { |item| puts item }