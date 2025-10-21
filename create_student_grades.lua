#!/usr/bin/env lua

-- Function to calculate average of a table of numbers
function calculate_average(grades)
    local sum = 0
    local count = 0
    for name, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Create a table to store student grades
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88,
    ["Frank"] = 79,
    ["Grace"] = 94,
    ["Henry"] = 87
}

-- Calculate average grade
local total_average = calculate_average(student_grades)

-- Print the student grades and average
print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\nAverage Grade: " .. string.format("%.2f", total_average))

-- Generate a random filename
math.randomseed(os.time())
local random_filename = "student_grades_" .. math.random(1000, 9999) .. ".lua"

-- Create the Lua file with the student grades table and average
local file = io.open(random_filename, "w")
if file then
    file:write("-- Student Grades Table\n")
    file:write("local student_grades = {\n")
    for name, grade in pairs(student_grades) do
        file:write("    [\"" .. name .. "\"] = " .. grade .. ",\n")
    end
    file:write("}\n\n")
    
    file:write("-- Average Grade\n")
    file:write("local average_grade = " .. string.format("%.2f", total_average) .. "\n\n")
    
    file:write("-- Return the data\n")
    file:write("return {\n")
    file:write("    grades = student_grades,\n")
    file:write("    average = average_grade\n")
    file:write("}\n")
    
    file:close()
    print("\nData saved to: " .. random_filename)
else
    print("Error: Could not create file " .. random_filename)
end