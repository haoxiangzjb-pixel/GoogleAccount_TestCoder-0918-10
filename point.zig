// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const my_point = Point{ .x = 3.5, .y = 7.2 };
    
    // Используем стандартную библиотеку
    const std = @import("std");
    
    // Генерируем "случайное" имя файла (в реальном приложении можно использовать более надежный генератор случайных имен)
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&my_point)));
    const random_number = prng.random().int(u32);
    const random_name = try std.fmt.allocPrint(std.heap.page_allocator, "point_data_{}.txt", .{random_number});
    defer std.heap.page_allocator.free(random_name);
    
    // Открываем файл с случайным именем для записи
    var file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll("Point coordinates:\n");
    try file.writer().print("x = {}\n", .{my_point.x});
    try file.writer().print("y = {}\n", .{my_point.y});
}

// Для компиляции и запуска:
// zig run point.zig