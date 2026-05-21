pub const Coordinate = struct {
    // This struct, as well as its fields and methods, needs to be implemented.
    radious: f32,

    pub fn init(x_coord: f32, y_coord: f32) Coordinate {
        return Coordinate{
            .radious = @sqrt((x_coord * x_coord) + (y_coord * y_coord)),
        };
    }

    pub fn score(self: Coordinate) usize {
        if (self.radious > 10) return 0;
        if (self.radious > 5) return 1;
        if (self.radious > 1) return 5;
        return 10;
    }
};
