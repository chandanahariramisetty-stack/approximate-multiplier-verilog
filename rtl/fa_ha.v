module fa (
    input wire x, y, cin,
    output wire sum, cout
);
    assign sum  = x ^ y ^ cin;
    assign cout = (x & y) | (cin & (x ^ y));
endmodule

module ha (
    input wire x, y,
    output wire sum, cout
);
    assign sum  = x ^ y;
    assign cout = x & y;
endmodule
