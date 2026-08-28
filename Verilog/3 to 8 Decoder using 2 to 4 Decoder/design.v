// 2-to-4 Decoder
module decoder_2to4 (
    input [1:0] A,
    input EN,
    output [3:0] Y
);

assign Y[0] = EN & ~A[1] & ~A[0];
assign Y[1] = EN & ~A[1] &  A[0];
assign Y[2] = EN &  A[1] & ~A[0];
assign Y[3] = EN &  A[1] &  A[0];

endmodule


// 3-to-8 Decoder using two 2-to-4 Decoders
module decoder_3to8 (
    input [2:0] A,
    input EN,
    output [7:0] Y
);

wire EN0;
wire EN1;

// MSB controls which decoder is enabled
assign EN0 = EN & ~A[2];
assign EN1 = EN & A[2];

// First 2-to-4 Decoder
// Produces Y0 to Y3
decoder_2to4 DEC0 (
    .A(A[1:0]),
    .EN(EN0),
    .Y(Y[3:0])
);

// Second 2-to-4 Decoder
// Produces Y4 to Y7
decoder_2to4 DEC1 (
    .A(A[1:0]),
    .EN(EN1),
    .Y(Y[7:4])
);

endmodule