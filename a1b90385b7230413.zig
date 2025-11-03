// Function to return the maximum of two numbers
fn max(a: anytype, b: anytype) @TypeOf(a, b) {
    return if (a > b) a else b;
}

// Example usage
pub fn main() void {
    const result = max(10, 5);
    std.debug.print("Max of 10 and 5 is: {}\n", .{result});
    
    const result2 = max(3.14, 2.71);
    std.debug.print("Max of 3.14 and 2.71 is: {}\n", .{result2});
}

const std = @import("std");