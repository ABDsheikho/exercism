const std = @import("std");

pub fn primes(buffer: []u32, limit: u12) []u32 {
    // sanity check
    if (limit < 2) return buffer[0..0];

    var prime_numbers: std.ArrayList(u32) = .initBuffer(buffer);
    // append `2` manually, since the rest doesn't account for it.
    prime_numbers.appendAssumeCapacity(2);

    // bit-set mapped to odd numbers
    const half_sieve_size = std.math.maxInt(@TypeOf(limit)) / 2 + 1;
    var is_odd_and_prime: std.StaticBitSet(half_sieve_size) = .full;
    // indices are mapped to odd numbers.
    // 0 -> 1
    // 1 -> 3
    // 2 -> 5
    var idx: u32 = 1; // let's start with the index of value `3`.

    const lmt_idx = toIndex(limit);

    while (idx <= lmt_idx) : (idx += 1) {
        if (!is_odd_and_prime.isSet(idx)) continue;

        const value: u32 = valueFromIndex(idx);
        prime_numbers.appendAssumeCapacity(value);

        var rm_idx = nextTarget(idx);

        while (rm_idx <= lmt_idx) : (rm_idx += value) {
            is_odd_and_prime.unset(rm_idx);
        }
    }

    return prime_numbers.items;
}

/// Get the corresponding odd-value from index
///
/// | idx | val |
/// |-----|-----|
/// |  0  |  1  |
/// |  1  |  3  |
/// |  2  |  5  |
fn valueFromIndex(index: u32) u32 {
    return (2 * index) + 1;
}

/// Set the index for a given value
///
/// Odd-numbers represented correctly.
/// Even-numbers truncated by half!
///
/// | val | idx |
/// |-----|-----|
/// |  1  |  0  |
/// |  2  |  0  | !! Even-numbers mapped down
/// |  3  |  1  |
/// |  4  |  1  |
/// |  5  |  2  |
fn toIndex(value: u32) u32 {
    return (value - 1) / 2;
    // return (value / 2) - 1;
}

/// Get the next _undesired_ number from index,
/// this is equivalent of the square of value.
fn nextTarget(index: u32) u32 {
    return (2 * index * index) + (2 * index);
}

// a collection of edge-case tests

test "integer overflow" {
    var buffer: [1000]u32 = undefined;
    _ = primes(&buffer, std.math.maxInt(u12));
}

test "zero is empty" {
    var buffer: [1000]u32 = undefined;
    const actual = primes(&buffer, 0);
    const expected: []const u32 = &.{};
    try std.testing.expectEqualSlices(u32, expected, actual);
}

test "limit is run time known" {
    var buffer: [100]u32 = undefined;
    var runtime_known_limit: u12 = 0;
    runtime_known_limit = 17;
    const actual = primes(&buffer, runtime_known_limit);
    const expected: []const u32 = &.{ 2, 3, 5, 7, 11, 13, 17 };
    try std.testing.expectEqualSlices(u32, expected, actual);
}

test "index 2 -> value 5" {
    const expected: u32 = 5;
    const actual: u32 = valueFromIndex(2);
    try std.testing.expectEqual(expected, actual);
}
test "index 3 -> value 7" {
    const expected: u32 = 7;
    const actual: u32 = valueFromIndex(3);
    try std.testing.expectEqual(expected, actual);
}
test "value 5 -> index 2" {
    const expected: u32 = 2;
    const actual: u32 = toIndex(5);
    try std.testing.expectEqual(expected, actual);
}
test "value 6 -> index 2" {
    const expected: u32 = 3;
    const actual: u32 = toIndex(7);
    try std.testing.expectEqual(expected, actual);
}
test "value 7 -> index 3" {
    const expected: u32 = 3;
    const actual: u32 = toIndex(7);
    try std.testing.expectEqual(expected, actual);
}
test "index -> value -> index, is preserved" {
    const expected: u32 = 8;
    const actual: u32 = toIndex(valueFromIndex(expected));
    try std.testing.expectEqual(expected, actual);
}
test "odd-value -> index -> value, number is preserved" {
    const number: u32 = 7;
    const expected: u32 = number;
    const actual: u32 = valueFromIndex(toIndex(number));
    try std.testing.expectEqual(expected, actual);
}
test "even-value -> index -> value, number is truncated by half!" {
    const number: u32 = 8;
    const expected: u32 = number - 1;
    const actual: u32 = valueFromIndex(toIndex(number));
    try std.testing.expectEqual(expected, actual);
}
