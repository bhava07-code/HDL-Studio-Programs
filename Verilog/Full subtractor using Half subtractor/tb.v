module full_subtractor_tb;

reg a;
reg b;
reg bin;

wire diff;
wire bout;

// Instantiate Full Subtractor
full_subtractor DUT (
    .a(a),
    .b(b),
    .bin(bin),
    .diff(diff),
    .bout(bout)
);

// Dump waveform
initial begin
    $dumpfile("full_subtractor.vcd");
    $dumpvars(0, full_subtractor_tb);
end

initial begin

    $display("A B Bin | Diff Bout");
    $display("-------------------");

    // 000
    a = 0; b = 0; bin = 0;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, bin, diff, bout);

    // 001
    a = 0; b = 0; bin = 1;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, bin, diff, bout);

    // 010
    a = 0; b = 1; bin = 0;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, bin, diff, bout);

    // 011
    a = 0; b = 1; bin = 1;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, bin, diff, bout);

    // 100
    a = 1; b = 0; bin = 0;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, bin, diff, bout);

    // 101
    a = 1; b = 0; bin = 1;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, bin, diff, bout);

    // 110
    a = 1; b = 1; bin = 0;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, bin, diff, bout);

    // 111
    a = 1; b = 1; bin = 1;
    #10;
    $display("%b %b  %b  |  %b    %b", a, b, bin, diff, bout);

    $finish;

end

endmodule