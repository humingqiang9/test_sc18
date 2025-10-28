const std = @import("std");
const print = std.debug.print;
const File = std.fs.File;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    z: f32 = 0, // по умолчанию z = 0 если это 2D точка
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point({d}, {d}, {d})\n", .{ self.x, self.y, self.z });
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры точки
    const my_point = Point{ .x = 3.5, .y = 7.2, .z = 1.8 };
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&my_point)));
    var rand = prng.random();
    
    // Используем временный буфер для имени файла
    var file_name_buffer: [64]u8 = undefined;
    const file_name = try std.fmt.bufPrint(&file_name_buffer, "point_data_{d}.dat", .{rand.int(u32)});
    
    // Открываем файл для записи
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Сохраняем точку в файл
    try file.writer().writeStruct(my_point);
    
    print("Point data saved to file: {s}\n", .{file_name});
    my_point.display();
}