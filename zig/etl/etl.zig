const std = @import("std");
const mem = std.mem;

pub fn transform(allocator: mem.Allocator, legacy: std.AutoHashMap(i5, []const u8)) mem.Allocator.Error!std.AutoHashMap(u8, i5) {
    var new: std.AutoHashMap(u8, i5) = .init(allocator);
    var iter = legacy.iterator();
    while (iter.next()) |nxt| {
        const key = nxt.key_ptr.*;
        for (nxt.value_ptr.*) |alpha| {
            try new.put(std.ascii.toLower(alpha), key);
        }
    }
    return new;
}
