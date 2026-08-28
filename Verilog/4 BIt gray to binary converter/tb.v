module gray_to_binary_4bit_tb;

    reg  [3:0] G;
    wire [3:0] B;

    // Instantiate DUT
    gray_to_binary_4bit dut (
        .G(G),
        .B(B)
    );

    integer i;

    initial begin

        $dumpfile("gray_to_binary_4bit.vcd");
        $dumpvars(0, gray_to_binary_4bit_tb);

        $display("Gray | Binary");
        $display("------------");

        // Verify all 16 combinations
        for (i = 0; i < 16; i = i + 1) begin
            G = i;
            #10;
            $display(" %04b |  %04b", G, B);
        end

        $finish;
    end

endmodule