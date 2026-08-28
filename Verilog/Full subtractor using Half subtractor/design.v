// Half Subtractor
module half_subtractor (
    input a,
    input b,
    output diff,
    output borrow
);

assign diff = a ^ b;
assign borrow = (~a) & b;

endmodule


// Full Subtractor using two Half Subtractors
module full_subtractor (
    input a,
    input b,
    input bin,
    output diff,
    output bout
);

wire diff1;
wire borrow1;
wire borrow2;

// First Half Subtractor
half_subtractor HS1 (
    .a(a),
    .b(b),
    .diff(diff1),
    .borrow(borrow1)
);

// Second Half Subtractor
half_subtractor HS2 (
    .a(diff1),
    .b(bin),
    .diff(diff),
    .borrow(borrow2)
);

// OR gate combines the two borrow outputs
or OR1 (
    bout,
    borrow1,
    borrow2
);

endmodule