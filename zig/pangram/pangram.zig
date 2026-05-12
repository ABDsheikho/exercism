const eng_size = 26;

pub fn isPangram(str: []const u8) bool {
    if (str.len < eng_size) return false;

    var alphas: [eng_size]bool = undefined;

    for (str) |char| {
        switch (char) {
            'A'...'Z' => alphas[char - 'A'] = true,
            'a'...'z' => alphas[char - 'a'] = true,
            else => continue,
        }
    }
    return for (alphas) |v| {
        if (!v) break false;
    } else true;
}
