module bcd_to_7segment (
    input  [3:0] BCD,
    output [6:0] SEG
);

    // SEG = {a, b, c, d, e, f, g}
    // Common Cathode: 1 = ON

    assign SEG[6] = (~BCD[3] & ~BCD[2] & ~BCD[1] &  BCD[0]) |
                    (~BCD[3] &  BCD[2] & ~BCD[1] & ~BCD[0]) |
                    ( BCD[3] &  BCD[2] & ~BCD[1] &  BCD[0]) |
                    ( BCD[3] & ~BCD[2] &  BCD[1] &  BCD[0]);

    assign SEG[5] = (~BCD[3] &  BCD[2] & ~BCD[1] &  BCD[0]) |
                    (~BCD[3] &  BCD[2] &  BCD[1] & ~BCD[0]) |
                    ( BCD[3] &  BCD[2] & ~BCD[1] &  BCD[0]) |
                    ( BCD[3] &  BCD[2] &  BCD[1] & ~BCD[0]);

    assign SEG[4] = (~BCD[3] & ~BCD[2] &  BCD[1] & ~BCD[0]) |
                    ( BCD[3] &  BCD[2] & ~BCD[1] &  BCD[0]) |
                    ( BCD[3] &  BCD[2] &  BCD[1] & ~BCD[0]);

    assign SEG[3] = (~BCD[3] & ~BCD[2] & ~BCD[1] &  BCD[0]) |
                    (~BCD[3] &  BCD[2] & ~BCD[1] & ~BCD[0]) |
                    (~BCD[3] &  BCD[2] &  BCD[1] &  BCD[0]) |
                    ( BCD[3] & ~BCD[2] &  BCD[1] & ~BCD[0]) |
                    ( BCD[3] &  BCD[2] &  BCD[1] &  BCD[0]);

    assign SEG[2] = (~BCD[3] &  BCD[2] & ~BCD[1] & ~BCD[0]) |
                    ( BCD[3] &  BCD[2] &  BCD[1] & ~BCD[0]) |
                    ( BCD[3] &  BCD[2] &  BCD[1] &  BCD[0]);

    assign SEG[1] = (~BCD[3] & ~BCD[2] &  BCD[0]) |
                    (~BCD[3] & ~BCD[2] &  BCD[1]) |
                    (~BCD[3] &  BCD[1] &  BCD[0]) |
                    ( BCD[3] &  BCD[2] & ~BCD[1] &  BCD[0]);

    assign SEG[0] = (~BCD[3] & ~BCD[2] & ~BCD[1]) |
                    (~BCD[3] &  BCD[2] &  BCD[1] &  BCD[0]) |
                    ( BCD[3] &  BCD[2] & ~BCD[1] & ~BCD[0]);

endmodule