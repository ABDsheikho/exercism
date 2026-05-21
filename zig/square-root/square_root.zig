const std = @import("std");

const tolerence: f32 = 0.9;

pub fn squareRoot(radicand: usize) usize {
    var x: f32 = @floatFromInt(radicand); // 4
    var delta: f32 = 1;
    while (delta > tolerence) : (x -= delta) {
        const y = x * x - @as(f32, @floatFromInt(radicand));
        if (y == 0) break;
        const m = 2 * x;
        delta = y / m;
    }
    return @intFromFloat(x);
}

test "root of 0" {
    const expected: usize = 0;
    const actual = squareRoot(0);
    try std.testing.expectEqual(expected, actual);
}
