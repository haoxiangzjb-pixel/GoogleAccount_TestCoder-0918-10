-- Lua table to store student grades
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return total / count
    end
end

-- Calculate the average
local avg = calculate_average(student_grades)

-- Print the student grades and average
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", avg))

-- Return the table and average for potential use elsewhere
return {
    students = student_grades,
    average = avg
}