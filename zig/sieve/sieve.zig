const std = @import("std");
const heap = @import("std").heap;

pub fn primes(_: []u32, limit: u12) []u32 {
    if (limit < 2) return &.{}; // empty slice

    const cap = limit + 1; // upper limit is inclusive

    var arena = heap.ArenaAllocator.init(heap.page_allocator);
    defer arena.deinit();

    const arean_alc = arena.allocator();

    // calling `unreachable` feels dirty, but I'll settle on it for now
    var sieve = arean_alc.alloc(bool, cap) catch unreachable;

    @memset(sieve, true); // I can do without this by revising the logic
    sieve[0] = false;
    sieve[1] = false;

    const page_alc = heap.page_allocator;
    var prime_numbers: std.ArrayList(u32) = .empty;

    var idx: u32 = 2;
    while (idx < cap) : (idx += 1) {
        if (sieve[idx] == false) continue;

        prime_numbers.append(page_alc, idx) catch unreachable;

        const step = idx;
        var rm_idx = idx + step;

        while (rm_idx < cap) : (rm_idx += step) {
            sieve[rm_idx] = false;
        }
    }

    return prime_numbers.items;
}
