const std = @import("std");
const mem = std.mem;

pub fn sum(allocator: mem.Allocator, factors: []const u32, limit: u32) !u64 {
    var num_set: std.AutoHashMap(u64, void) = .init(allocator);
    defer num_set.deinit();

    for (factors) |factor| {
        if (factor == 0) continue;
        var mul: u32 = factor;
        while (mul < limit) : (mul += factor) {
            try num_set.put(mul, {});
        }
    }

    var iter = num_set.keyIterator();
    var result: u64 = 0;
    while (iter.next()) |val| {
        result += val.*;
    }
    return result;
}
