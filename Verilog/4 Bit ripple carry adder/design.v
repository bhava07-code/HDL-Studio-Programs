// Full Adder module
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

half_adder HA1 (
    .a(a),
    .b(b),
    .sum(sum1),
    .carry(carry1)
);

half_adder HA2 (
    .a(sum1),
    .b(cin),
    .sum(sum),
    .carry(carry2)
);

or OR1 (
    cout,
    carry1,
    carry2
);

endmodule


// Half Adder module
module half_adder (
    input a,
    input b,
    output sum,
    output carry
);

assign sum = a ^ b;
assign carry = a & b;

endmodule


// 4-bit Ripple Carry Adder
module ripple_carry_adder_4bit (
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output [3:0] Sum,
    output Cout
);

wire C1;
wire C2;
wire C3;

// Full Adder 1 - Least Significant Bit
full_adder FA0 (
    .a(A[0]),
    .b(B[0]),
    .cin(Cin),
    .sum(Sum[0]),
    .cout(C1)
);

// Full Adder 2
full_adder FA1 (
    .a(A[1]),
    .b(B[1]),
    .cin(C1),
    .sum(Sum[1]),
    .cout(C2)
);

// Full Adder 3
full_adder FA2 (
    .a(A[2]),
    .b(B[2]),
    .cin(C2),
    .sum(Sum[2]),
    .cout(C3)
);

// Full Adder 4 - Most Significant Bit
full_adder FA3 (
    .a(A[3]),
    .b(B[3]),
    .cin(C3),
    .sum(Sum[3]),
    .cout(Cout)
);

endmodule