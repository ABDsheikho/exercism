const ascii = @import("std").ascii;

pub fn isPangram(str: []const u8) bool {
    const eng_size = 26;
    var alphas: [eng_size]u8 = undefined;
    var counter: u8 = 0;

    var idx: u8 = 0;
    for (str) |char| {
        if (!ascii.isAlphabetic(char)) continue;
        idx = ascii.toLower(char) - 'a';
        alphas[idx] = 1;
    }
    return eng_size == for (alphas) |v| {
        if (v == 1) counter += 1;
    } else counter;
}
