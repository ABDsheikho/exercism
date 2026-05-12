/// Writes a reversed copy of `s` to `buffer`.
pub fn reverse(buffer: []u8, s: []const u8) []u8 {
    const len = s.len;
    return for (s, 1..) |char, i| {
        buffer[len - i] = char;
    } else buffer[0..len];
}
