-- Create a table with methods using metatables
local MyTable = {}

-- Define methods for the table
function MyTable:new(value)
    local obj = {
        value = value or 0,
        items = {}
    }
    setmetatable(obj, self)
    self.__index = self
    return obj
end

function MyTable:add_item(item)
    table.insert(self.items, item)
    print("Added item: " .. tostring(item))
end

function MyTable:get_count()
    return #self.items
end

function MyTable:set_value(val)
    self.value = val
end

function MyTable:get_value()
    return self.value
end

-- Metamethods
function MyTable:__tostring()
    return "MyTable object with value: " .. tostring(self.value) .. " and " .. self:get_count() .. " items"
end

function MyTable:__add(other)
    local result = MyTable:new(self.value + other.value)
    for _, item in ipairs(self.items) do
        table.insert(result.items, item)
    end
    for _, item in ipairs(other.items) do
        table.insert(result.items, item)
    end
    return result
end

function MyTable:__call(...)
    print("MyTable object called with arguments:", ...)
    return self
end

-- Example usage:
local obj1 = MyTable:new(10)
obj1:add_item("apple")
obj1:add_item("banana")

local obj2 = MyTable:new(20)
obj2:add_item("orange")

print(obj1)
print(obj2)

local obj3 = obj1 + obj2
print(obj3)

obj1("test", "arguments")

return MyTable