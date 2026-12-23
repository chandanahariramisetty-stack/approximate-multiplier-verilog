`timescale 1ns/1ps
// ---------------------------------------------------------------------------
// ACMLC : 4:2 Approximate Condition-based Majority-Logic Compressor (8T)
//   Sum   = VDD (constant 1)
//   Carry = (X1 & X3) | X2          (X4 is ignored)
// Error profile vs exact 4:2 (value = Sum + 2*Carry):
//   9 erroneous outputs, only one with ED = 2, only 3 negative errors
//   (matches Table I of the paper exactly)
// ---------------------------------------------------------------------------
module acmlc (
    input  wire x1, x2, x3, x4,
    output wire sum,
    output wire carry
);
    assign sum   = 1'b1;                 // Sum tied to VDD
    assign carry = (x1 & x3) | x2;       // conditional approximation
endmodule