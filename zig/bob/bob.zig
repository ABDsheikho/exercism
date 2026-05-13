const mem = @import("std").mem;
const ascii = @import("std").ascii;

const Matcher = enum(usize) {
    nothing = 0b00,
    question = 0b01,
    yelling = 0b10,
    yellingAndQuestioning = 0b11,

    fn observe_pattern(self: *Matcher, value: Matcher) void {
        // doing bitwise Or operation.
        self.* = @enumFromInt(@intFromEnum(self.*) | @intFromEnum(value));
    }
};

pub fn response(s: []const u8) []const u8 {
    // checking `s` right-to-left for whitespaces
    var rev_iter = mem.reverseIterator(s);

    // if the loop didn't broke, means it's all whitespaces.
    // if the loop didn't run at all, means it's empty string.
    while (rev_iter.next()) |char| {
        if (!ascii.isWhitespace(char)) break;
    } else return "Fine. Be that way!";

    // if we got here, this means char isn't whitespace.

    // we need to check for overlapped patterns, let's start with nothing.
    var matcher = Matcher.nothing;

    // is char `?`?
    if (s[rev_iter.index] == '?') matcher.observe_pattern(Matcher.question);

    // checking if char is alpha & upper.
    var hasAlpha = false;
    while (rev_iter.next()) |char| {
        switch (char) {
            'A'...'Z' => {
                hasAlpha = true;
                continue;
            },
            'a'...'z' => break,
            else => continue,
        }
    } else if (hasAlpha) matcher.observe_pattern(Matcher.yelling);

    return switch (matcher) {
        .question => "Sure.",
        .yelling => "Whoa, chill out!",
        .yellingAndQuestioning => "Calm down, I know what I'm doing!",
        else => "Whatever.",
    };
}
