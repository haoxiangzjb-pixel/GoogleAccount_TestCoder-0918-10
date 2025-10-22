const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const myPoint = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    myPoint.display();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&myPoint)));
    var rand = prng.random();
    
    // Создаем имя файла со случайным числом
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var filename = try std.fmt.allocPrint(allocator, "point_data_{}.txt", .{rand.int(u32)});
    defer allocator.free(filename);
    
    // Сохраняем информацию о точке в файл
    var file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    try file.writeAll(try std.fmt.allocPrint(allocator, "Point(x: {}, y: {})", .{ myPoint.x, myPoint.y }));
    
    print("Point data saved to file: {}\n", .{filename});
}