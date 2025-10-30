-- Test script for our Lua table with metatable
local myTable = require("lua_table_with_metatable")

-- Test the methods
myTable:add("Hello")
myTable:add("World")
myTable:add(42)

print("Size: " .. myTable:size())
myTable:display()

print("Element at index 2: " .. myTable:get(2))

-- Test the metatable behaviors
print("String representation: " .. tostring(myTable))

-- Test __newindex behavior
myTable.customProperty = "This is a custom property"

-- Test __add behavior
local anotherTable = require("lua_table_with_metatable")
anotherTable:add("Lua")
anotherTable:add("Metatables")

print("\nCombining tables:")
local combinedTable = myTable + anotherTable
combinedTable:display()