const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;
const heap = std.heap;
const time = std.time;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    print("Point: x = {}, y = {}\n", .{ point.x, point.y });
    
    // Генерируем случайное имя файла
    const random_suffix = [_]u8{ 'a', 'b', 'c', 'd', 'e', 'f', '0', '1', '2', '3', '4', '5', '6', '7', '8', '9' };
    var random_name_buffer: [32]u8 = undefined;
    var random_name = ArrayList(u8).init(heap.page_allocator);
    defer random_name.deinit();
    
    try random_name.appendSlice("point_data_");
    var i: usize = 0;
    while (i < 8) : (i += 1) {
        // Используем текущее время в качестве "случайного" источника
        const time_val = @as(usize, @truncate(@as(u64, @bitCast(std.time.milliTimestamp()))));
        const random_char = random_suffix[(time_val + i) % random_suffix.len];
        try random_name.append(random_char);
    }
    try random_name.append('.');
    try random_name.append('z');
    try random_name.append('i');
    try random_name.append('g');
    
    var file = std.fs.cwd().createFile(random_name.items, .{}) catch |err| {
        print("Error creating file: {}\n", .{err});
        return;
    };
    defer file.close();
    
    // Записываем информацию о точке в файл
    const point_info = std.fmt.allocPrint(file.allocator, "Point {{ .x = {}, .y = {} }}\n", .{ point.x, point.y }) catch |err| {
        print("Error allocating string: {}\n", .{err});
        return;
    };
    file.writeAll(point_info) catch |err| {
        print("Error writing to file: {}\n", .{err});
        return;
    };
    
    print("Point data saved to file: {s}\n", .{random_name.items});
}