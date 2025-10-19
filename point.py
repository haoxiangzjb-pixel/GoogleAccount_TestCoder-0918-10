import uuid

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
print(f"创建的坐标点: {point}")

# 生成随机文件名
random_file_name = f"point_{str(uuid.uuid4())[:8]}.txt"
print(f"将坐标点保存到文件: {random_file_name}")

# 将坐标点信息写入文件
with open(random_file_name, 'w') as file:
    file.write(str(point))

print(f"坐标点已保存到文件: {random_file_name}")

# 验证文件内容
with open(random_file_name, 'r') as file:
    content = file.read()
    print(f"从文件中读取的内容: {content}")