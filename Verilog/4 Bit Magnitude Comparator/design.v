module magnitude_comparator_4bit (
    input  [3:0] A,
    input  [3:0] B,
    output       A_greater_B,
    output       A_equal_B,
    output       A_less_B
);

    // Equality of individual bits
    wire e3, e2, e1, e0;

    assign e3 = ~(A[3] ^ B[3]);
    assign e2 = ~(A[2] ^ B[2]);
    assign e1 = ~(A[1] ^ B[1]);
    assign e0 = ~(A[0] ^ B[0]);

    // A = B
    assign A_equal_B = e3 & e2 & e1 & e0;

    // A > B
    assign A_greater_B =
          ( A[3] & ~B[3] )
        | ( e3 & A[2] & ~B[2] )
        | ( e3 & e2 & A[1] & ~B[1] )
        | ( e3 & e2 & e1 & A[0] & ~B[0] );

    // A < B
    assign A_less_B =
          ( ~A[3] & B[3] )
        | ( e3 & ~A[2] & B[2] )
        | ( e3 & e2 & ~A[1] & B[1] )
        | ( e3 & e2 & e1 & ~A[0] & B[0] );

endmodule