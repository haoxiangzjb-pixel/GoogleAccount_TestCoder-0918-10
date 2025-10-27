-- Lua表存储学生成绩
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- 计算平均分的函数
function calculateAverage(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- 输出每个学生的成绩
print("学生成绩列表:")
for i, student in ipairs(studentGrades) do
    print("学生: " .. student.name .. ", 成绩: " .. student.grade)
end

-- 计算并输出平均分
local average = calculateAverage(studentGrades)
print("\n平均分: " .. string.format("%.2f", average))

-- 返回数据，以便其他脚本可以使用
return {
    students = studentGrades,
    average = average
}