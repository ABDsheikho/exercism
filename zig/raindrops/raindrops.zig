const std = @import("std");

const game_size = 3;

const nums = [game_size]u32{ 3, 5, 7 };
const sounds = [game_size][]const u8{ "Pling", "Plang", "Plong" };

pub fn convert(buffer: []u8, n: u32) []const u8 {
    var idx: usize = 0;
    var isDivisible: bool = false;

    for (nums, sounds) |num, sound| {
        if (@mod(n, num) == 0) {
            for (sound) |char| {
                buffer[idx] = char;
                idx += 1;
            }
            isDivisible = true;
        }
    }

    if (!isDivisible) {
        // return number as string
        const stringNumber = std.fmt.bufPrint(buffer, "{}", .{n}) catch undefined;
        return stringNumber;
    }

    return buffer[0..idx];
}
