-- Define a basic table
local myTable = {}
myTable.data = {}

-- Define methods for the table
local methods = {}

-- Method to add data
function methods:add(value)
    table.insert(self.data, value)
    print("Added: " .. tostring(value))
end

-- Method to get data
function methods:get(index)
    return self.data[index]
end

-- Method to get the size of the data
function methods:size()
    return #self.data
end

-- Method to display all data
function methods:display()
    print("Table contents:")
    for i, v in ipairs(self.data) do
        print(i .. ": " .. tostring(v))
    end
end

-- Create a metatable
local meta = {
    __index = methods,  -- This allows access to methods through the table
    __newindex = function(table, key, value)
        -- Custom behavior when setting a new value
        print("Setting " .. tostring(key) .. " to " .. tostring(value))
        rawset(table, key, value)
    end,
    __tostring = function(table)
        return "Custom Table with " .. table:size() .. " elements"
    end,
    __add = function(table1, table2)
        local newTable = {}
        newTable.data = {}
        for _, v in ipairs(table1.data) do
            table.insert(newTable.data, v)
        end
        for _, v in ipairs(table2.data) do
            table.insert(newTable.data, v)
        end
        setmetatable(newTable, getmetatable(table1))
        return newTable
    end
}

-- Set the metatable for myTable
setmetatable(myTable, meta)

-- Return the table so it can be used elsewhere
return myTable