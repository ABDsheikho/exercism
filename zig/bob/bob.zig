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
    //  - not a question
    //  - non-alpha
    //  - all-upper
    //  - whitespace
    var matcher = Matcher{ .w = true, .a = false, .q = false, .u = true };

    for (s) |char| {
        switch (char) {
            'A'...'Z' => {
                matcher.a = true;
                matcher.q = false;
                matcher.w = false;
            },
            'a'...'z' => {
                matcher.a = true;
                matcher.u = false;
                matcher.q = false;
                matcher.w = false;
            },
            '?' => {
                matcher.q = true;
                matcher.w = false;
            },
            ' ', '\t'...'\r' => continue,
            else => {
                matcher.q = false;
                matcher.w = false;
            },
        }
    }

    return switch (matcher) {
        .{ .w = false, .u = false, .a = true, .q = true } => "Sure.",
        .{ .w = false, .u = true, .a = false, .q = true } => "Sure.",
        // the following combination is impossible to get.
        .{ .w = false, .u = false, .a = false, .q = true } => unreachable,

        .{ .w = false, .u = true, .a = true, .q = true } => "Calm down, I know what I'm doing!",
        .{ .w = false, .u = true, .a = true, .q = false } => "Whoa, chill out!",
        // to answer "Fine." must be equal to the first assumption
        .{ .w = true, .u = true, .a = false, .q = false } => "Fine. Be that way!",

        else => "Whatever.",
    };
}

test "all question marks" {
    const std = @import("std");
    try std.testing.expectEqualStrings("Sure.", response("???"));
}
