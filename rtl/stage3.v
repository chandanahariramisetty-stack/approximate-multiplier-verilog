`timescale 1ns/1ps

module stage3 (
    input wire ha_x,

    input wire [2:0] fa_x,
    input wire [2:0] fa_y,

    output wire ha_sum,
    output wire ha_carry,

    output wire [2:0] fa_sum,
    output wire [2:0] fa_carry
);

    // Half adder with one constant input = 1
    assign ha_sum   = ~ha_x;
    assign ha_carry = ha_x;

    // Three full adders with one constant input = 1
    assign fa_sum[0]   = ~(fa_x[0] ^ fa_y[0]);
    assign fa_carry[0] = fa_x[0] | fa_y[0];

    assign fa_sum[1]   = ~(fa_x[1] ^ fa_y[1]);
    assign fa_carry[1] = fa_x[1] | fa_y[1];

    assign fa_sum[2]   = ~(fa_x[2] ^ fa_y[2]);
    assign fa_carry[2] = fa_x[2] | fa_y[2];

endmodule