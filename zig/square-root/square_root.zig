const std = @import("std");

pub fn squareRoot(radicand: usize) usize {
    var x: usize = radicand;
    var delta: usize = 1;
    while (delta > 0) : (x -= delta) {
        const y = x * x - radicand;
        if (y == 0) break;
        delta = y / (2 * x);
    } else x -= 1;
    return x;
}

test "root of 0" {
    const expected: usize = 0;
    const actual = squareRoot(0);
    try std.testing.expectEqual(expected, actual);
}
