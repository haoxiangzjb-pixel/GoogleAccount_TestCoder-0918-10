const std = @import("std");

/// Структура для хранения информации о точке в 2D пространстве
const Point = struct {
    x: f64,
    y: f64,

    /// Конструктор для создания новой точки
    pub fn init(x: f64, y: f64) Point {
        return Point{
            .x = x,
            .y = y,
        };
    }

    /// Вычисление расстояния до другой точки
    pub fn distanceTo(self: Point, other: Point) f64 {
        const dx = self.x - other.x;
        const dy = self.y - other.y;
        return std.math.sqrt(dx * dx + dy * dy);
    }

    /// Вывод информации о точке в строку
    pub fn format(self: Point, comptime fmt: []const u8, options: std.fmt.FormatOptions, writer: anytype) !void {
        _ = fmt;
        _ = options;
        try writer.print("Point({d:.2}, {d:.2})", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создание точек
    const p1 = Point.init(3.0, 4.0);
    const p2 = Point.init(0.0, 0.0);

    // Вывод информации о точках
    std.debug.print("Точка 1: {}\n", .{p1});
    std.debug.print("Точка 2: {}\n", .{p2});

    // Вычисление расстояния между точками
    const distance = p1.distanceTo(p2);
    std.debug.print("Расстояние между точками: {d:.2}\n", .{distance});
}
