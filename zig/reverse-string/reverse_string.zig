/// Writes a reversed copy of `s` to `buffer`.
const std = @import("std");

pub fn reverse(buffer: []u8, s: []const u8) []u8 {
    const ln = s.len;
    var v: []u8 = buffer[0..ln];
    return for (s, 1..) |char, idx| {
        v[ln - idx] = char;
    } else v;
}
