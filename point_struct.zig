const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 10.5, .y = 20.3 };
    
    // Генерируем случайное имя файла
    var buf: [16]u8 = undefined;
    _ = std.crypto.random.bytes(buf[0..8]);
    const random_filename = try std.fmt.bufPrint(&buf, "point_{}.bin", .{std.fmt.fmtSliceHexLower(buf[0..8])});
    
    const file = try std.fs.cwd().createFile(random_filename, .{});
    defer file.close();
    
    // Записываем структуру в файл
    const writer = file.writer();
    try writer.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Point {{ x: {}, y: {} }} saved to file: {s}\n", .{ point.x, point.y, random_filename });
}