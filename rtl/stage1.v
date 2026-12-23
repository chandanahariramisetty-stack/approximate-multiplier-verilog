`timescale 1ns/1ps

module stage1 (
    input wire [7:0] a,
    input wire [7:0] b,

    input wire [14:0] ac_in,
    input wire [3:0] cac_in,
    input wire [3:0] ha_in,
    input wire [2:0] fa_in,

    output wire [63:0] pp,
    output wire [3:0] fixed_lsb,

    output wire [4:0] ac_sum,
    output wire [4:0] ac_carry,

    output wire cac_sum,
    output wire cac_carry,

    output wire [1:0] ha_sum,
    output wire [1:0] ha_carry,

    output wire fa_sum,
    output wire fa_carry
);

    // Partial product generation
    pp_gen49 pp_unit (
        .a(a),
        .b(b),
        .pp(pp)
    );

    // Fixed least significant product bits
    assign fixed_lsb = 4'b0110;

    // Five ACMLC compressors
    genvar k;

    generate
        for (k = 0; k < 5; k = k + 1) begin : AC_BANK

            acmlc U (
                .x1(ac_in[k*3]),
                .x2(ac_in[k*3+1]),
                .x3(ac_in[k*3+2]),
                .x4(1'b0),
                .sum(ac_sum[k]),
                .carry(ac_carry[k])
            );

        end
    endgenerate

    // One CAC compressor
    cac U1 (
        .x1(cac_in[0]),
        .x2(cac_in[1]),
        .x3(cac_in[2]),
        .x4(cac_in[3]),
        .sum(cac_sum),
        .carry(cac_carry)
    );

    // Two exact half adders
    ha H0 (
        .x(ha_in[0]),
        .y(ha_in[1]),
        .sum(ha_sum[0]),
        .cout(ha_carry[0])
    );

    ha H1 (
        .x(ha_in[2]),
        .y(ha_in[3]),
        .sum(ha_sum[1]),
        .cout(ha_carry[1])
    );

    // One exact full adder
    fa F0 (
        .x(fa_in[0]),
        .y(fa_in[1]),
        .cin(fa_in[2]),
        .sum(fa_sum),
        .cout(fa_carry)
    );

endmodule