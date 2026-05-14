const Matcher = packed struct(u4) {
    /// input has Alphabetical letters
    a: bool,
    /// input has possible UPPER CASE letters
    u: bool,
    /// the last non-whitespace character is `?`
    q: bool,
    /// input only has whitespace and no letters
    w: bool,
};

pub fn response(s: []const u8) []const u8 {
    // matcher start assuming that the text is:
    //  - non-alhph
    //  - all-upper
    //  - whitespace
    var matcher = Matcher{ .w = true, .a = false, .q = false, .u = true };

    for (s) |char| {
        switch (char) {
            'A'...'Z' => matcher = Matcher{ .a = true, .q = false, .w = false, .u = matcher.u },
            'a'...'z' => matcher = Matcher{ .a = true, .q = false, .w = false, .u = false },
            '?' => matcher.q = true,
            ' ', '\t'...'\r' => continue,
            else => {
                matcher.q = false;
                matcher.w = false;
            },
        }
    }

    return switch (matcher) {
        // to answer "Sure."
        //  - must be q
        //  - NAND u and a
        .{ .w = false, .u = false, .a = false, .q = true } => "Sure.",
        .{ .w = false, .u = false, .a = true, .q = true } => "Sure.",
        .{ .w = false, .u = true, .a = false, .q = true } => "Sure.",

        .{ .w = false, .u = true, .a = true, .q = true } => "Calm down, I know what I'm doing!",

        .{ .w = false, .u = true, .a = true, .q = false } => "Whoa, chill out!",

        // to answer "Fine."
        //  - must be w
        //  - not a, and not q
        //  - u can be both true and false
        .{ .w = true, .u = false, .a = false, .q = false } => "Fine. Be that way!",
        .{ .w = true, .u = true, .a = false, .q = false } => "Fine. Be that way!",

        else => "Whatever.",
    };
}
