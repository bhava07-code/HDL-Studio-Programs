module tb_comparator1bit;
    reg A, B;
    wire A_gt_B, A_eq_B, A_lt_B;
    comparator1bit dut( 
        .A(A),
        .B(B),
        .A_gt_B(A_gt_B),
        .A_eq_B(A_eq_B),
        .A_lt_B(A_lt_B) 
        );
        initial begin 
            $dumpfile("dump.vcd");
            $dumpvars(0,tb_comparator1bit);
            $monitor("Time=%0t | A=%bB=%b | A>B=%bA=B=%bA<B=%b", $time, A, B, A_gt_B, A_eq_B, A_lt_B);
            A=0;B=0;
            #10
            A=0;B=1;
            #10
            A=1;B=0;
            #10
            A=1;B=1; 
            #10
            $finish;
    end 
endmodule