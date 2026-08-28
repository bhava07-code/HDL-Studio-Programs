module mux8to1 (
    input  d0,
    input  d1,
    input  d2,
    input  d3,
    input  d4,
    input  d5,
    input  d6,
    input  d7,
    input  s2,
    input  s1,
    input  s0,
    output y
);

assign y = (s2 == 1'b0) ?
           ((s1 == 1'b0) ?
              ((s0 == 1'b0) ? d0 : d1) :
              ((s0 == 1'b0) ? d2 : d3)) :
           ((s1 == 1'b0) ?
              ((s0 == 1'b0) ? d4 : d5) :
              ((s0 == 1'b0) ? d6 : d7));

endmodule