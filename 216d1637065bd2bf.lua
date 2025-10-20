-- Lua表存储学生成绩并计算平均分
-- 随机生成的文件名: 216d1637065bd2bf.lua

-- 创建一个包含学生成绩的表
local student_grades = {
    ["张三"] = 85,
    ["李四"] = 92,
    ["王五"] = 78,
    ["赵六"] = 96,
    ["钱七"] = 88,
    ["孙八"] = 94,
    ["周九"] = 81,
    ["吴十"] = 89
}

-- 计算平均分的函数
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        total = total + grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- 计算平均分
local average = calculate_average(student_grades)

-- 打印结果
print("学生成绩:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade .. "分")
end

-- 计算学生总数和总分
local student_count = 0
local total_score = 0
for name, grade in pairs(student_grades) do
    student_count = student_count + 1
    total_score = total_score + grade
end

print("\n学生总数: " .. student_count)
print("总分: " .. total_score)
print("平均分: " .. string.format("%.2f", average))

-- 返回表和平均分
return {
    grades = student_grades,
    average = average
}