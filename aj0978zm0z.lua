-- 学生成绩数据
local studentData = {
  grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88,
  },
  total = 439,
  count = 5,
  average = 87.80
}

-- 计算平均分函数
function studentData:getAverage()
  local sum = 0
  local count = 0
  for name, grade in pairs(self.grades) do
    sum = sum + grade
    count = count + 1
  end
  return sum / count
end

return studentData
