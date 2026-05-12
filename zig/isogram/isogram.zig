const std = @import("std");

pub fn isIsogram(str: []const u8) bool {
    var char_set = std.bit_set.IntegerBitSet(26).initEmpty();
    var counter: usize = 0;
    for (str) |char| {
        if (std.ascii.isAlphabetic(char)) {
            counter += 1;
            char_set.set(std.ascii.toLower(char) - 'a');
        }
    }

    return char_set.count() == counter;
}
