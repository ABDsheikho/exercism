const std = @import("std");

pub fn isIsogram(str: []const u8) bool {
    var char_set = std.bit_set.IntegerBitSet(26).initEmpty();
    var antiCounter: usize = 0;
    for (str) |char| {
        switch (char) {
            'A'...'Z' => char_set.set(char - 'A'),
            'a'...'z' => char_set.set(char - 'a'),
            else => antiCounter += 1, // counting non-alphabetic char
        }
    }

    return char_set.count() + antiCounter == str.len;
}
