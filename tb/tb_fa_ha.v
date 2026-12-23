`timescale 1ns/1ps

module tb_fa_ha;

    reg x, y, cin;
    wire fa_sum, fa_cout;
    wire ha_sum, ha_cout;

    integer i;
    integer errors;

    fa FA (
        .x(x), .y(y), .cin(cin),
        .sum(fa_sum), .cout(fa_cout)
    );

    ha HA (
        .x(x), .y(y),
        .sum(ha_sum), .cout(ha_cout)
    );

    initial begin
        errors = 0;

        for (i = 0; i < 8; i = i + 1) begin
            {x, y, cin} = i;
            #1;

            if (fa_sum !== (x ^ y ^ cin) ||
                fa_cout !== ((x & y) | (y & cin) | (x & cin)))
                errors = errors + 1;

            if (cin == 0) begin
                if (ha_sum !== (x ^ y) ||
                    ha_cout !== (x & y))
                    errors = errors + 1;
            end
        end

        if (errors == 0)
            $display("PASS: FA and HA verified");
        else
            $display("FAIL: %0d errors", errors);

        $finish;
    end

endmodule