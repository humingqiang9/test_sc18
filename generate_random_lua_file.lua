-- 生成随机命名的Lua文件存储学生成绩
math.randomseed(os.time()) -- 设置随机种子

-- 生成随机文件名
local random_name = "student_data_" .. math.random(1000, 9999) .. ".lua"

-- 学生成绩数据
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
end

local average = total / count

-- 创建文件内容
local file_content = "-- 学生成绩数据\n"
file_content = file_content .. "local student_grades = {\n"

for name, grade in pairs(student_grades) do
    file_content = file_content .. string.format("    [\"%s\"] = %d,\n", name, grade)
end

file_content = file_content .. "}\n\n"
file_content = file_content .. string.format("-- 平均分: %.2f\n", average)
file_content = file_content .. string.format("print(\"平均分: %.2f\")\n", average)

-- 写入文件
local file = io.open(random_name, "w")
if file then
    file:write(file_content)
    file:close()
    print("学生成绩数据已保存到文件: " .. random_name)
else
    print("无法创建文件: " .. random_name)
end