pub const TriangleError = error{
    Invalid,
};

pub const Triangle = struct {
    // This struct, as well as its fields and methods, needs to be implemented.
    a: f64,
    b: f64,
    c: f64,

    pub fn init(a: f64, b: f64, c: f64) TriangleError!Triangle {
        if (a == 0 or b == 0 or c == 0) return TriangleError.Invalid;
        if (a + b < c) return TriangleError.Invalid;
        if (b + c < a) return TriangleError.Invalid;
        if (c + a < b) return TriangleError.Invalid;

        var t: Triangle = undefined;
        t.a = a;
        t.b = b;
        t.c = c;
        return t;
    }

    pub fn isEquilateral(self: Triangle) bool {
        return (self.a == self.b) and (self.b == self.c);
    }

    pub fn isIsosceles(self: Triangle) bool {
        return (self.a == self.b) or (self.b == self.c) or (self.c == self.a);
    }

    pub fn isScalene(self: Triangle) bool {
        return !(isEquilateral(self) or isIsosceles(self));
    }
};
