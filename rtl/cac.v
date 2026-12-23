`timescale 1ns/1ps
// ---------------------------------------------------------------------------
// CAC : Compensator Approximate Compressor (14T)
//   Carry = VDD (constant 1)  -> transfers constant 1 to the exact part
//   Sum   = (X1 & X2) & (X3 | X4) | (X3 & X4)
//   7 erroneous outputs, all |ED| = 1, only 1 negative error
// Placed at the last column of the approximate part of the multiplier.
// ---------------------------------------------------------------------------
module cac (
    input  wire x1, x2, x3, x4,
    output wire sum,
    output wire carry
);
    assign sum   = ((x1 & x2) & (x3 | x4)) | (x3 & x4);
    assign carry = 1'b1;                 // Carry tied to VDD
endmodule