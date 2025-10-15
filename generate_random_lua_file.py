import random
import string
import os

def generate_random_filename():
    """生成随机的Lua文件名"""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}.lua"

def create_lua_file_with_grades():
    # 学生成绩数据
    student_grades = {
        "Alice": 85,
        "Bob": 92,
        "Charlie": 78,
        "Diana": 96,
        "Eve": 88
    }
    
    # 计算平均分
    total = sum(student_grades.values())
    count = len(student_grades)
    average = total / count
    
    # 生成随机文件名
    filename = generate_random_filename()
    
    # 创建Lua文件并写入数据
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("-- 学生成绩数据\n")
        f.write("local studentData = {\n")
        
        # 写入学生成绩
        f.write("  grades = {\n")
        for name, grade in student_grades.items():
            f.write(f'    ["{name}"] = {grade},\n')
        f.write("  },\n")
        
        # 写入统计信息
        f.write(f"  total = {total},\n")
        f.write(f"  count = {count},\n")
        f.write(f"  average = {average:.2f}\n")
        f.write("}\n\n")
        
        # 添加一些操作函数
        f.write("-- 计算平均分函数\n")
        f.write("function studentData:getAverage()\n")
        f.write("  local sum = 0\n")
        f.write("  local count = 0\n")
        f.write("  for name, grade in pairs(self.grades) do\n")
        f.write("    sum = sum + grade\n")
        f.write("    count = count + 1\n")
        f.write("  end\n")
        f.write("  return sum / count\n")
        f.write("end\n\n")
        
        f.write("return studentData\n")
    
    print(f"已创建文件: {filename}")
    print("学生成绩:")
    for name, grade in student_grades.items():
        print(f"{name}: {grade}")
    print(f"\n总分: {total}")
    print(f"学生人数: {count}")
    print(f"平均分: {average:.2f}")
    
    return filename

if __name__ == "__main__":
    created_file = create_lua_file_with_grades()
    print(f"\n随机生成的Lua文件 '{created_file}' 已创建成功！")