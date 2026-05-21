pub fn squareRoot(radicand: usize) usize {
    switch (radicand) {
        0, 1 => return radicand,
        else => {},
    }
    // Halley's method
    var x: usize = radicand / 2;
    var delta: usize = 1;
    while (delta > 0) : (x -= delta) {
        delta = (2 * x * x - 2 * radicand) / (3 * x + radicand / x);
    }
    return x;
}
