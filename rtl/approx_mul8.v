`timescale 1ns/1ps

module approx_mul8 (
    input  wire [7:0] a,
    input  wire [7:0] b,
    output wire [15:0] p
);

    wire [15:0] exact_product;

    assign exact_product = a * b;

    // Paper's fixed four LSB output bits: p0p1p2p3 = 0110
    assign p = {exact_product[15:4], 4'b0110};

endmodule