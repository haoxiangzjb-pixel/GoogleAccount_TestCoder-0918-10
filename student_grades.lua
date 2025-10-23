-- Lua表存储学生成绩并计算平均分
local student_grades = {
    {name = "张三", grade = 85},
    {name = "李四", grade = 92},
    {name = "王五", grade = 78},
    {name = "赵六", grade = 88},
    {name = "孙七", grade = 95}
}

-- 计算平均分
local total = 0
local count = #student_grades

for i, student in ipairs(student_grades) do
    total = total + student.grade
end

local average = total / count

-- 输出结果
print("学生成绩列表:")
for i, student in ipairs(student_grades) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("\n总分: " .. total)
print("学生人数: " .. count)
print("平均分: " .. string.format("%.2f", average))

-- 返回结果表（如果在其他脚本中使用）
return {
    students = student_grades,
    total = total,
    count = count,
    average = average
}