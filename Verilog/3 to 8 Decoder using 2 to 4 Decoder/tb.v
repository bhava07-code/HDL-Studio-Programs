module decoder_3to8_tb;

reg [2:0] A;
reg EN;

wire [7:0] Y;

// Instantiate 3-to-8 Decoder
decoder_3to8 DUT (
    .A(A),
    .EN(EN),
    .Y(Y)
);

// Dump waveform
initial begin
    $dumpfile("decoder_3to8.vcd");
    $dumpvars(0, decoder_3to8_tb);
end

initial begin

    // Enable active
    EN = 1;

    $display("EN  A2 A1 A0 | Y7 Y6 Y5 Y4 Y3 Y2 Y1 Y0");
    $display("-----------------------------------------");

    // 000
    A = 3'b000;
    #10;
    $display("%b   %b  | %b", EN, A, Y);

    // 001
    A = 3'b001;
    #10;
    $display("%b   %b  | %b", EN, A, Y);

    // 010
    A = 3'b010;
    #10;
    $display("%b   %b  | %b", EN, A, Y);

    // 011
    A = 3'b011;
    #10;
    $display("%b   %b  | %b", EN, A, Y);

    // 100
    A = 3'b100;
    #10;
    $display("%b   %b  | %b", EN, A, Y);

    // 101
    A = 3'b101;
    #10;
    $display("%b   %b  | %b", EN, A, Y);

    // 110
    A = 3'b110;
    #10;
    $display("%b   %b  | %b", EN, A, Y);

    // 111
    A = 3'b111;
    #10;
    $display("%b   %b  | %b", EN, A, Y);

    $finish;

end

endmodule