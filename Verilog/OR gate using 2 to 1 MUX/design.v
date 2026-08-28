module mux2to1 (
    input  I0,
    input  I1,
    input S,
    output Y
);

    assign Y = S ? I1 : I0;

endmodule


// OR gate using exactly one 2:1 MUX
module or_using_mux (
    input A,
    input B,
    output Y
);

    // S = A
    // I0 = B
    // I1 = 1
    mux2to1 M1 (
        .I0(B),
        .I1(1'b1),
        .S(A),
        .Y(Y)
    );

endmodule