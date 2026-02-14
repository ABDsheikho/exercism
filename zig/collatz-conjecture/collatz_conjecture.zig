pub const ComputationError = error{
    IllegalArgument,
};

pub fn steps(number: usize) ComputationError!usize {
    var step: usize = 0;

    // this switch statement is looping on itself.
    return label: switch (number) {
        0 => ComputationError.IllegalArgument,
        1 => step,
        else => |res| {
            step += 1;
            if (res % 2 == 0) {
                continue :label res / 2;
            } else {
                continue :label res * 3 + 1;
            }
        },
    };
}
