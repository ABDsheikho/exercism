const std = @import("std");

const RainDrop = struct {
    number: u32,
    sound: []const u8,
};

const game = [_]RainDrop{
    .{ .number = 3, .sound = "Pling" },
    .{ .number = 5, .sound = "Plang" },
    .{ .number = 7, .sound = "Plong" },
};

pub fn convert(buffer: []u8, n: u32) []const u8 {
    var writer = std.Io.Writer.fixed(buffer);

    for (game) |e| if (n % e.number == 0) writer.writeAll(e.sound) catch unreachable;
    if (writer.end == 0) writer.print("{d}", .{n}) catch unreachable;

    return writer.buffered();
}
