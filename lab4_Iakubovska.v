module logic_formulas (
    input wire x1,
    input wire x2,
    input wire x3,
    output wire y1, 
    output wire y2  
);
    wire m0 = ~x3 & ~x2 & ~x1;
    wire m3 = ~x3 &  x2 &  x1;
    wire m5 =  x3 & ~x2 &  x1;
    wire m7 =  x3 &  x2 &  x1;
    assign y1 = ~(~m0 & ~m3 & ~m5 & ~m7);

    wire d1 =  x3 |  x2 | ~x1;
    wire d2 =  x3 | ~x2 |  x1;
    wire d4 = ~x3 |  x2 |  x1;
    wire d6 = ~x3 | ~x2 |  x1;
    assign y2 = d1 & d2 & d4 & d6;

endmodule