# 随机命名的Ruby文件，演示使用块遍历数组并打印元素

fruits = ["苹果", "香蕉", "橙子", "葡萄", "草莓"]

# 使用each方法遍历数组
fruits.each do |fruit|
  puts fruit
end

puts "---"

# 另一种写法
fruits.each { |item| puts item }
