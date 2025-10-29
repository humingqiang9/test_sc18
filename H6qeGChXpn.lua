-- Lua表存储学生成绩并计算平均分

-- 创建学生成绩表
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- 计算平均分
local total = 0
for i, student in ipairs(student_grades) do
    total = total + student.grade
end

local average = total / #student_grades

-- 打印结果
print("学生成绩列表:")
for i, student in ipairs(student_grades) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("\n平均分: " .. string.format("%.2f", average))

-- 返回结果以便其他脚本使用
return {
    students = student_grades,
    average = average
}