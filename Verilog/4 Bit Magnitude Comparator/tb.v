module magnitude_comparator_4bit_tb;

    reg  [3:0] A;
    reg  [3:0] B;
    wire       A_greater_B;
    wire       A_equal_B;
    wire       A_less_B;

    // Instantiate DUT
    magnitude_comparator_4bit dut (
        .A(A),
        .B(B),
        .A_greater_B(A_greater_B),
        .A_equal_B(A_equal_B),
        .A_less_B(A_less_B)
    );

    initial begin

        $display(" A     B    | A>B  A=B  A<B");
        $display("---------------------------");

        // Equal case
        A = 4'b0101;
        B = 4'b0101;
        #10;
        $display("%b   %b   |  %b    %b    %b",
                 A, B, A_greater_B, A_equal_B, A_less_B);

        // Greater-than case
        A = 4'b1010;
        B = 4'b0110;
        #10;
        $display("%b   %b   |  %b    %b    %b",
                 A, B, A_greater_B, A_equal_B, A_less_B);

        // Less-than case
        A = 4'b0011;
        B = 4'b1001;
        #10;
        $display("%b   %b   |  %b    %b    %b",
                 A, B, A_greater_B, A_equal_B, A_less_B);

        // Additional equal case
        A = 4'b1111;
        B = 4'b1111;
        #10;
        $display("%b   %b   |  %b    %b    %b",
                 A, B, A_greater_B, A_equal_B, A_less_B);

        // Additional greater case
        A = 4'b1100;
        B = 4'b1011;
        #10;
        $display("%b   %b   |  %b    %b    %b",
                 A, B, A_greater_B, A_equal_B, A_less_B);

        // Additional less case
        A = 4'b0100;
        B = 4'b0111;
        #10;
        $display("%b   %b   |  %b    %b    %b",
                 A, B, A_greater_B, A_equal_B, A_less_B);

        $finish;
    end
    initial begin
    $dumpfile("magnitude_comparator.vcd");
    $dumpvars(0, magnitude_comparator_4bit_tb);
    end

endmodule