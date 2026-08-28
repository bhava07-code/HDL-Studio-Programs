module mux8to1_tb;

reg d0, d1, d2, d3;
reg d4, d5, d6, d7;

reg s2, s1, s0;

wire y;

// Instantiate 8:1 MUX
mux8to1 DUT (
    .d0(d0),
    .d1(d1),
    .d2(d2),
    .d3(d3),
    .d4(d4),
    .d5(d5),
    .d6(d6),
    .d7(d7),
    .s2(s2),
    .s1(s1),
    .s0(s0),
    .y(y)
);

// Dump waveform
initial begin
    $dumpfile("mux8to1.vcd");
    $dumpvars(0, mux8to1_tb);
end

initial begin

    // Data inputs
    d0 = 0;
    d1 = 1;
    d2 = 0;
    d3 = 1;
    d4 = 0;
    d5 = 1;
    d6 = 0;
    d7 = 1;

    $display("S2 S1 S0 | Y");
    $display("-----------");

    // Select D0
    s2 = 0; s1 = 0; s0 = 0;
    #10;
    $display(" %b  %b  %b  | %b", s2, s1, s0, y);

    // Select D1
    s2 = 0; s1 = 0; s0 = 1;
    #10;
    $display(" %b  %b  %b  | %b", s2, s1, s0, y);

    // Select D2
    s2 = 0; s1 = 1; s0 = 0;
    #10;
    $display(" %b  %b  %b  | %b", s2, s1, s0, y);

    // Select D3
    s2 = 0; s1 = 1; s0 = 1;
    #10;
    $display(" %b  %b  %b  | %b", s2, s1, s0, y);

    // Select D4
    s2 = 1; s1 = 0; s0 = 0;
    #10;
    $display(" %b  %b  %b  | %b", s2, s1, s0, y);

    // Select D5
    s2 = 1; s1 = 0; s0 = 1;
    #10;
    $display(" %b  %b  %b  | %b", s2, s1, s0, y);

    // Select D6
    s2 = 1; s1 = 1; s0 = 0;
    #10;
    $display(" %b  %b  %b  | %b", s2, s1, s0, y);

    // Select D7
    s2 = 1; s1 = 1; s0 = 1;
    #10;
    $display(" %b  %b  %b  | %b", s2, s1, s0, y);

    $finish;

end

endmodule