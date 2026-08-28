
module encoder_8to3_tb;

reg d0;
reg d1;
reg d2;
reg d3;
reg d4;
reg d5;
reg d6;
reg d7;

wire y2;
wire y1;
wire y0;

// Instantiate Encoder
encoder_8to3 DUT (
    .d0(d0),
    .d1(d1),
    .d2(d2),
    .d3(d3),
    .d4(d4),
    .d5(d5),
    .d6(d6),
    .d7(d7),
    .y2(y2),
    .y1(y1),
    .y0(y0)
);

// Dump waveform
initial begin
    $dumpfile("encoder_8to3.vcd");
    $dumpvars(0, encoder_8to3_tb);
end

initial begin

    $display("D7 D6 D5 D4 D3 D2 D1 D0 | Y2 Y1 Y0");
    $display("-------------------------------------");

    // D0 = 1
    d7=0; d6=0; d5=0; d4=0;
    d3=0; d2=0; d1=0; d0=1;
    #10;
    $display("%b  %b  %b  %b  %b  %b  %b  %b  |  %b  %b  %b",
             d7,d6,d5,d4,d3,d2,d1,d0,y2,y1,y0);

    // D1 = 1
    d7=0; d6=0; d5=0; d4=0;
    d3=0; d2=0; d1=1; d0=0;
    #10;
    $display("%b  %b  %b  %b  %b  %b  %b  %b  |  %b  %b  %b",
             d7,d6,d5,d4,d3,d2,d1,d0,y2,y1,y0);

    // D2 = 1
    d7=0; d6=0; d5=0; d4=0;
    d3=0; d2=1; d1=0; d0=0;
    #10;
    $display("%b  %b  %b  %b  %b  %b  %b  %b  |  %b  %b  %b",
             d7,d6,d5,d4,d3,d2,d1,d0,y2,y1,y0);

    // D3 = 1
    d7=0; d6=0; d5=0; d4=0;
    d3=1; d2=0; d1=0; d0=0;
    #10;
    $display("%b  %b  %b  %b  %b  %b  %b  %b  |  %b  %b  %b",
             d7,d6,d5,d4,d3,d2,d1,d0,y2,y1,y0);

    // D4 = 1
    d7=0; d6=0; d5=0; d4=1;
    d3=0; d2=0; d1=0; d0=0;
    #10;
    $display("%b  %b  %b  %b  %b  %b  %b  %b  |  %b  %b  %b",
             d7,d6,d5,d4,d3,d2,d1,d0,y2,y1,y0);

    // D5 = 1
    d7=0; d6=0; d5=1; d4=0;
    d3=0; d2=0; d1=0; d0=0;
    #10;
    $display("%b  %b  %b  %b  %b  %b  %b  %b  |  %b  %b  %b",
             d7,d6,d5,d4,d3,d2,d1,d0,y2,y1,y0);

    // D6 = 1
    d7=0; d6=1; d5=0; d4=0;
    d3=0; d2=0; d1=0; d0=0;
    #10;
    $display("%b  %b  %b  %b  %b  %b  %b  %b  |  %b  %b  %b",
             d7,d6,d5,d4,d3,d2,d1,d0,y2,y1,y0);

    // D7 = 1
    d7=1; d6=0; d5=0; d4=0;
    d3=0; d2=0; d1=0; d0=0;
    #10;
    $display("%b  %b  %b  %b  %b  %b  %b  %b  |  %b  %b  %b",
             d7,d6,d5,d4,d3,d2,d1,d0,y2,y1,y0);

    $finish;

end

endmodule