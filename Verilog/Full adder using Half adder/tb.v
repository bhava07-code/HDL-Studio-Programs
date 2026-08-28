module full_adder_tb;

reg a;
reg b;
reg cin;

wire sum;
wire cout;

// Instantiate Full Adder
full_adder DUT (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin

    $display("A B Cin | Sum Cout");
    $display("-------------------");

    // 000
    a = 0; b = 0; cin = 0;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

    // 001
    a = 0; b = 0; cin = 1;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

    // 010
    a = 0; b = 1; cin = 0;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

    // 011
    a = 0; b = 1; cin = 1;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

    // 100
    a = 1; b = 0; cin = 0;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

    // 101
    a = 1; b = 0; cin = 1;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

    // 110
    a = 1; b = 1; cin = 0;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

    // 111
    a = 1; b = 1; cin = 1;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, cin, sum, cout);

    $finish;

end
initial begin
    $dumpfile("half_adder.vcd");
    $dumpvars(0,and_gate_tb);
end
endmodule