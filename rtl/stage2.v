`timescale 1ns/1ps

module stage2 (
    input wire [7:0] cac_in,
    input wire [11:0] acmlc_in,
    input wire [3:0] ha_in,
    input wire [8:0] fa_in,

    output wire [1:0] cac_sum,
    output wire [1:0] cac_carry,

    output wire [3:0] acmlc_sum,
    output wire [3:0] acmlc_carry,

    output wire [1:0] ha_sum,
    output wire [1:0] ha_carry,

    output wire [2:0] fa_sum,
    output wire [2:0] fa_carry
);

    // Two CAC compressors
    cac C0 (
        .x1(cac_in[0]), .x2(cac_in[1]),
        .x3(cac_in[2]), .x4(cac_in[3]),
        .sum(cac_sum[0]), .carry(cac_carry[0])
    );

    cac C1 (
        .x1(cac_in[4]), .x2(cac_in[5]),
        .x3(cac_in[6]), .x4(cac_in[7]),
        .sum(cac_sum[1]), .carry(cac_carry[1])
    );

    // Four ACMLC compressors
    acmlc A0 (
        .x1(acmlc_in[0]), .x2(acmlc_in[1]),
        .x3(acmlc_in[2]), .x4(1'b0),
        .sum(acmlc_sum[0]), .carry(acmlc_carry[0])
    );

    acmlc A1 (
        .x1(acmlc_in[3]), .x2(acmlc_in[4]),
        .x3(acmlc_in[5]), .x4(1'b0),
        .sum(acmlc_sum[1]), .carry(acmlc_carry[1])
    );

    acmlc A2 (
        .x1(acmlc_in[6]), .x2(acmlc_in[7]),
        .x3(acmlc_in[8]), .x4(1'b0),
        .sum(acmlc_sum[2]), .carry(acmlc_carry[2])
    );

    acmlc A3 (
        .x1(acmlc_in[9]), .x2(acmlc_in[10]),
        .x3(acmlc_in[11]), .x4(1'b0),
        .sum(acmlc_sum[3]), .carry(acmlc_carry[3])
    );

    // Two exact half adders
    ha H0 (
        .x(ha_in[0]), .y(ha_in[1]),
        .sum(ha_sum[0]), .cout(ha_carry[0])
    );

    ha H1 (
        .x(ha_in[2]), .y(ha_in[3]),
        .sum(ha_sum[1]), .cout(ha_carry[1])
    );

    // Three exact full adders
    fa F0 (
        .x(fa_in[0]), .y(fa_in[1]), .cin(fa_in[2]),
        .sum(fa_sum[0]), .cout(fa_carry[0])
    );

    fa F1 (
        .x(fa_in[3]), .y(fa_in[4]), .cin(fa_in[5]),
        .sum(fa_sum[1]), .cout(fa_carry[1])
    );

    fa F2 (
        .x(fa_in[6]), .y(fa_in[7]), .cin(fa_in[8]),
        .sum(fa_sum[2]), .cout(fa_carry[2])
    );

endmodule