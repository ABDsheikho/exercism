const std = @import("std");

pub fn primes(buffer: []u32, comptime limit: u12) []u32 {
    var prime_numbers: std.ArrayList(u32) = .initBuffer(buffer);

    // sanity check
    switch (limit) {
        0, 1 => return &.{},
        // append `2` manually, since the rest doesn't account for it.
        else => prime_numbers.appendAssumeCapacity(2),
    }

    // bit-set mapped to odd numbers
    var is_odd_and_prime: std.StaticBitSet(limit / 2 + 1) = .initFull();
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

        while (rm_idx <= limit / 2) : (rm_idx += value) {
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
/// this is equivalent of the squire of value.
fn nextTarget(index: u32) u32 {
    return (2 * index * index) + (2 * index);
}

// edge-case test
test "integer overflow" {
    var buffer: [1000]u32 = undefined;
    _ = primes(&buffer, std.math.maxInt(u12));
}

test "zero is empty" {
    var buffer: [1000]u32 = undefined;
    _ = primes(&buffer, 0);
}
