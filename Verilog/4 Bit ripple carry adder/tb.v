module ripple_carry_adder_4bit_tb;

reg [3:0] A;
reg [3:0] B;
reg Cin;

wire [3:0] Sum;
wire Cout;

// Instantiate 4-bit Ripple Carry Adder
ripple_carry_adder_4bit DUT (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

// Dump waveform
initial begin
    $dumpfile("ripple_carry_adder.vcd");
    $dumpvars(0, ripple_carry_adder_4bit_tb);
end

initial begin

    $display(" A     B    Cin | Cout  Sum");
    $display("-----------------------------");

    // Test 1: Addition without carry propagation
    A = 4'b0011;
    B = 4'b0100;
    Cin = 0;
    #10;
    $display("%b  %b   %b  |  %b   %b", A, B, Cin, Cout, Sum);

    // Test 2: Carry propagation
    A = 4'b0011;
    B = 4'b0001;
    Cin = 0;
    #10;
    $display("%b  %b   %b  |  %b   %b", A, B, Cin, Cout, Sum);

    // Test 3: Carry propagates through multiple stages
    A = 4'b0111;
    B = 4'b0001;
    Cin = 0;
    #10;
    $display("%b  %b   %b  |  %b   %b", A, B, Cin, Cout, Sum);

    // Test 4: Carry propagates through all four stages
    A = 4'b1111;
    B = 4'b0001;
    Cin = 0;
    #10;
    $display("%b  %b   %b  |  %b   %b", A, B, Cin, Cout, Sum);

    // Test 5: Addition with input carry
    A = 4'b0101;
    B = 4'b0010;
    Cin = 1;
    #10;
    $display("%b  %b   %b  |  %b   %b", A, B, Cin, Cout, Sum);

    // Test 6: Maximum value + maximum value
    A = 4'b1111;
    B = 4'b1111;
    Cin = 0;
    #10;
    $display("%b  %b   %b  |  %b   %b", A, B, Cin, Cout, Sum);

    $finish;

end

endmodule