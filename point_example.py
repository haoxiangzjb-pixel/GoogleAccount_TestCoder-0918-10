import random
import os

# 定义一个表示坐标点的类（类似Scala的样例类）
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def __repr__(self):
        return self.__str__()

# 创建一个坐标点实例
point = Point(3.5, 7.2)

# 生成随机文件名
random_filename = f"point_{random.randint(1000, 9999)}.txt"

# 将坐标点信息保存到文件中
with open(random_filename, 'w') as file:
    file.write(str(point))

print(f"坐标点已保存到文件: {random_filename}")
print(f"坐标点信息: {point}")

# 验证文件内容
print(f"\n文件 {random_filename} 的内容:")
with open(random_filename, 'r') as file:
    content = file.read()
    print(content)