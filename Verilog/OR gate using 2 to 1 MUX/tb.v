module or_using_mux_tb;

    reg A;
    reg B;
    wire Y;

    // Instantiate OR gate using MUX
    or_using_mux dut (
        .A(A),
        .B(B),
        .Y(Y)
    );

    initial begin

        $dumpfile("or_using_mux.vcd");
        $dumpvars(0, or_using_mux_tb);

        $display("A B | Y");
        $display("--------");

        // 00
        A = 1'b0;
        B = 1'b0;
        #10;
        $display("%b %b | %b", A, B, Y);

        // 01
        A = 1'b0;
        B = 1'b1;
        #10;
        $display("%b %b | %b", A, B, Y);

        // 10
        A = 1'b1;
        B = 1'b0;
        #10;
        $display("%b %b | %b", A, B, Y);

        // 11
        A = 1'b1;
        B = 1'b1;
        #10;
        $display("%b %b | %b", A, B, Y);

        $finish;
    end

endmodule