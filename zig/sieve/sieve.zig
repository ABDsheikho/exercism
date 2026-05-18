const std = @import("std");

pub fn primes(buffer: []u32, limit: u12) []u32 {
    // sanity check
    if (limit < 2) return buffer[0..0];

    var prime_numbers: std.ArrayList(u32) = .initBuffer(buffer);
    // append `2` manually, since the rest doesn't account for it.
    prime_numbers.appendAssumeCapacity(2);

    // bit-set mapped to odd numbers
    var is_odd_and_prime: std.StaticBitSet(std.math.maxInt(@TypeOf(limit))) = .full;
    // indices are mapped to odd numbers.
    // 0 -> 1
    // 1 -> 3
    // 2 -> 5
    var idx: u32 = 1; // let's start with the index of value `3`.

    const lmt_idx = setIndex(limit);

    while (idx <= lmt_idx) : (idx += 1) {
        if (!is_odd_and_prime.isSet(idx)) continue;

        const value: u32 = getValue(idx);
        prime_numbers.appendAssumeCapacity(value);

        var rm_idx = nextTarget(idx);

        while (rm_idx <= lmt_idx) : (rm_idx += value) {
            is_odd_and_prime.unset(rm_idx);
        }
    }

    return prime_numbers.items;
}

/// Get the corresponding value from index
fn getValue(index: u32) u32 {
    return (2 * index) + 1;
}

/// Set the index for a given value
fn setIndex(value: u32) u32 {
    return (value - 1) / 2;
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
