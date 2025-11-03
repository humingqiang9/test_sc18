-- Lua表存储学生成绩并计算平均分
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- 计算平均分
local total = 0
local count = 0

for name, grade in pairs(student_grades) do
    total = total + grade
    count = count + 1
    print("学生: " .. name .. ", 成绩: " .. grade)
end

local average = total / count
print("\n总分: " .. total)
print("学生人数: " .. count)
print("平均分: " .. average)

-- 也可以使用函数方式计算
function calculate_average(grades)
    local sum = 0
    local num = 0
    
    for name, grade in pairs(grades) do
        sum = sum + grade
        num = num + 1
    end
    
    if num > 0 then
        return sum / num
    else
        return 0
    end
end

local avg_grade = calculate_average(student_grades)
print("\n通过函数计算的平均分: " .. avg_grade)