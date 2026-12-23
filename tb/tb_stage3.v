`timescale 1ns/1ps

module tb_stage3;

    reg ha_x;
    reg [2:0] fa_x, fa_y;

    wire ha_sum, ha_carry;
    wire [2:0] fa_sum, fa_carry;

    integer i, errors;
    reg [6:0] test;

    stage3 dut (
        .ha_x(ha_x),
        .fa_x(fa_x),
        .fa_y(fa_y),
        .ha_sum(ha_sum),
        .ha_carry(ha_carry),
        .fa_sum(fa_sum),
        .fa_carry(fa_carry)
    );

    initial begin
        errors = 0;

        for (i = 0; i < 128; i = i + 1) begin
            test = i;
            ha_x = test[0];
            fa_x = test[3:1];
            fa_y = test[6:4];

            #1;

            if (ha_sum !== ~ha_x ||
                ha_carry !== ha_x ||
                fa_sum !== ~(fa_x ^ fa_y) ||
                fa_carry !== (fa_x | fa_y))
                errors = errors + 1;
        end

        $display("STAGE 3 TEST");
        $display("Cases tested: 128");
        $display("Errors: %0d", errors);

        if (errors == 0)
            $display("PASS");
        else
            $display("FAIL");

        $finish;
    end

endmodule