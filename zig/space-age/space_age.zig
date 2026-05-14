const earth_year_in_seconds = 31557600;

pub const Planet = enum(usize) {
    mercury = 24084670,
    venus = 61519726,
    earth = 100000000,
    mars = 188081580,
    jupiter = 1186261500,
    saturn = 2944749800,
    uranus = 8401684600,
    neptune = 16479132000,

    /// Get f64 from any integer
    fn f64FromInt(int: anytype) f64 {
        return @floatFromInt(int);
    }

    /// Get f64 number from enum's value
    fn f64FromEnum(enum_or_tagged_union: anytype) f64 {
        return @floatFromInt(@intFromEnum(enum_or_tagged_union));
    }

    pub fn age(self: Planet, seconds: usize) f64 {
        //   seconds           Planet.earth
        // ----------- * ------------------------
        // self.number     earth_year_in_seconds
        const orbital_ratio = comptime f64FromEnum(Planet.earth) / f64FromInt(earth_year_in_seconds);
        return f64FromInt(seconds) * orbital_ratio / f64FromEnum(self);
    }
};
