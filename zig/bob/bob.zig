const std = @import("std");

const Matcher = packed struct(u2) {
    /// input has all UPPER CASE alphabetical letters
    u: bool,
    /// the last non-whitespace character is `?`
    q: bool,
};

pub fn response(s: []const u8) []const u8 {
    var matcher = Matcher{ .q = false, .u = false };

    const clean_s = std.mem.trim(u8, s, " \t\n\r");
    if (std.mem.eql(u8, clean_s, "")) return "Fine. Be that way!";

    matcher.q = std.mem.endsWith(u8, clean_s, "?");

    for (s) |char| {
        switch (char) {
            'A'...'Z' => matcher.u = true,
            'a'...'z' => {
                matcher.u = false;
                break;
            },
            else => continue,
        }
    }

    return switch (matcher) {
        .{ .q = true, .u = false } => "Sure.",
        .{ .q = false, .u = true } => "Whoa, chill out!",
        .{ .q = true, .u = true } => "Calm down, I know what I'm doing!",

        else => "Whatever.",
    };
}

test "all question marks" {
    try std.testing.expectEqualStrings("Sure.", response("???"));
}
