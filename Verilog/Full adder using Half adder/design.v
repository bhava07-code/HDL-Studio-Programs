// Half Adder
module half_adder (
    input a,
    input b,
    output sum,
    output carry
);

assign sum = a ^ b;
assign carry = a & b;

endmodule


// Full Adder using two Half Adders
module full_adder (
    input a,
    input b,
    input cin,
    output sum,
    output cout
);

wire sum1;
wire carry1;
wire carry2;

// First Half Adder
half_adder HA1 (
    .a(a),
    .b(b),
    .sum(sum1),
    .carry(carry1)
);

// Second Half Adder
half_adder HA2 (
    .a(sum1),
    .b(cin),
    .sum(sum),
    .carry(carry2)
);

// OR gate to combine carry outputs
or OR1 (
    cout,
    carry1,
    carry2
);

endmodule