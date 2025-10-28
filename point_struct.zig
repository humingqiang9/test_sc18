const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
    
    // Метод для вычисления расстояния до начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры точки
    var point = Point{ .x = 3.5, .y = 4.2 };
    
    // Выводим информацию о точке
    point.display();
    print("Distance from origin: {}\n", .{point.distanceFromOrigin()});
    
    // Сохраняем информацию о точке в файл со случайным именем
    const random_name = try generateRandomFileName();
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    try file.writeAll("Point coordinates:\n");
    try file.writer().print("x: {}\n", .{point.x});
    try file.writer().print("y: {}\n", .{point.y});
    try file.writer().print("Distance from origin: {}\n", .{point.distanceFromOrigin()});
    
    print("Point data saved to file: {s}\n", .{random_name});
}

// Функция для генерации случайного имени файла
fn generateRandomFileName() ![]const u8 {
    const allocator = std.heap.page_allocator;
    var buffer: [16]u8 = undefined;
    const chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    
    var i: usize = 0;
    while (i < buffer.len) : (i += 1) {
        const random_index = std.crypto.random.intRangeAtMost(usize, 0, chars.len - 1);
        buffer[i] = chars[random_index];
    }
    
    return try std.fmt.allocPrint(allocator, "point_data_{}.txt", .{std.fmt.fmtSliceHexLower(&buffer[0..8])});
}