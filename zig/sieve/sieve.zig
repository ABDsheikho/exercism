const std = @import("std");
const heap = @import("std").heap;

pub fn primes(buffer: []u32, limit: u12) []u32 {
    if (limit < 2) return &.{}; // empty slice

    const cap = @as(usize, limit) + 1; // upper limit is inclusive

    const sieve_size: u12 = std.math.maxInt(@TypeOf(limit));
    var sieve: [sieve_size]bool = @splat(true);

    var prime_numbers: std.ArrayList(u32) = .initBuffer(buffer);

    var idx: u32 = 2;
    while (idx < sieve_size and idx < cap) : (idx += 1) {
        if (sieve[idx] == false) continue;

        prime_numbers.appendAssumeCapacity(idx);

        var rm_idx = idx * idx; // start removing from next squired-index
        while (rm_idx < sieve_size) : (rm_idx += idx) {
            sieve[rm_idx] = false;
        }
    }

    return prime_numbers.items;
}

test "integer overflow" {
    var buffer: [1000]u32 = undefined;
    _ = primes(&buffer, std.math.maxInt(u12));
}
