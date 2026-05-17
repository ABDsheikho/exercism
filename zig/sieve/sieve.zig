const std = @import("std");

pub fn primes(buffer: []u32, limit: u12) []u32 {
    const sieve_size = std.math.maxInt(@TypeOf(limit));
    var is_prime = std.bit_set.IntegerBitSet(sieve_size).full;

    var prime_numbers: std.ArrayList(u32) = .initBuffer(buffer);

    // define indices.
    var idx: u32 = 1; // indices are down-shifted by one. 1 -> 2, 2 -> 3, etc.
    var og_idx: u32 = undefined; // define it here, mutate it later.

    while (idx < limit) : (idx += 1) {
        if (!is_prime.isSet(idx)) continue;

        og_idx = idx + 1; // original index, shifted-up.

        prime_numbers.appendAssumeCapacity(og_idx);

        var rm_idx = og_idx * og_idx - 1; // start removing from next squired-index, and shift it down.
        while (rm_idx < limit) : (rm_idx += og_idx) {
            is_prime.unset(rm_idx);
        }
    }

    return prime_numbers.items;
}

test "integer overflow" {
    var buffer: [1000]u32 = undefined;
    _ = primes(&buffer, std.math.maxInt(u12));
}
