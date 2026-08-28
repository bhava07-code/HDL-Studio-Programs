module bcd_to_7segment_tb;

    reg  [3:0] BCD;
    wire [6:0] SEG;

    // Instantiate DUT
    bcd_to_7segment dut (
        .BCD(BCD),
        .SEG(SEG)
    );

    integer i;

    initial begin

        $dumpfile("bcd_to_7segment.vcd");
        $dumpvars(0, bcd_to_7segment_tb);

        $display("BCD  | abcdefg");
        $display("-------------");

        // Verify all 10 valid BCD inputs
        for (i = 0; i < 10; i = i + 1) begin
            BCD = i;
            #10;
            $display("%04b | %07b", BCD, SEG);
        end

        $finish;
    end

endmodule