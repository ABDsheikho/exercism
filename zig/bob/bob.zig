const ascii = @import("std").ascii;

pub fn response(s: []const u8) []const u8 {
    // checking `s` right-to-left for whitespaces
    var i = s.len;

    // if the loop didn't broke, means it's all whitespaces.
    // if the loop didn't run at all, means it's empty string.
    while (i > 0) : (i -= 1) {
        if (!ascii.isWhitespace(s[i - 1])) break;
    } else return "Fine. Be that way!";

    // if we got here, this means char isn't whitespace.

    // we need to check for overlapped patters.
    var matcher: u2 = 0b00;

    // is char `?`?
    if (s[i - 1] == '?') matcher |= 0b01;

    // checking if char is alpha & upper.
    var hasAlpha = false;
    while (i > 0) : (i -= 1) {
        if (!ascii.isAlphabetic(s[i - 1])) continue else hasAlpha = true;
        if (!ascii.isUpper(s[i - 1])) break;
    } else if (hasAlpha) matcher |= 0b10;

    return switch (matcher) {
        0b01 => "Sure.",
        0b10 => "Whoa, chill out!",
        0b11 => "Calm down, I know what I'm doing!",
        else => "Whatever.",
    };
}
