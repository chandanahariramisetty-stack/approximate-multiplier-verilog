`timescale 1ns/1ps

module tb_stage2;

    reg [7:0] cac_in;
    reg [11:0] acmlc_in;
    reg [3:0] ha_in;
    reg [8:0] fa_in;

    wire [1:0] cac_sum, cac_carry;
    wire [3:0] acmlc_sum, acmlc_carry;
    wire [1:0] ha_sum, ha_carry;
    wire [2:0] fa_sum, fa_carry;

    integer i, errors;

    stage2 dut (
        .cac_in(cac_in),
        .acmlc_in(acmlc_in),
        .ha_in(ha_in),
        .fa_in(fa_in),
        .cac_sum(cac_sum),
        .cac_carry(cac_carry),
        .acmlc_sum(acmlc_sum),
        .acmlc_carry(acmlc_carry),
        .ha_sum(ha_sum),
        .ha_carry(ha_carry),
        .fa_sum(fa_sum),
        .fa_carry(fa_carry)
    );

    initial begin
        errors = 0;

        for (i = 0; i < 1000; i = i + 1) begin
            cac_in = $random;
            acmlc_in = $random;
            ha_in = $random;
            fa_in = $random;

            #1;

            if (cac_sum[0] !==
                (((cac_in[0] & cac_in[1]) &
                (cac_in[2] | cac_in[3])) |
                (cac_in[2] & cac_in[3])))
                errors = errors + 1;

            if (cac_sum[1] !==
                (((cac_in[4] & cac_in[5]) &
                (cac_in[6] | cac_in[7])) |
                (cac_in[6] & cac_in[7])))
                errors = errors + 1;

            if (cac_carry !== 2'b11)
                errors = errors + 1;

            if (acmlc_sum !== 4'b1111)
                errors = errors + 1;

            if (acmlc_carry !== {
                ((acmlc_in[9] & acmlc_in[11]) | acmlc_in[10]),
                ((acmlc_in[6] & acmlc_in[8]) | acmlc_in[7]),
                ((acmlc_in[3] & acmlc_in[5]) | acmlc_in[4]),
                ((acmlc_in[0] & acmlc_in[2]) | acmlc_in[1])
            })
                errors = errors + 1;

            if (ha_sum !== {ha_in[2]^ha_in[3],
                            ha_in[0]^ha_in[1]})
                errors = errors + 1;

            if (ha_carry !== {ha_in[2]&ha_in[3],
                              ha_in[0]&ha_in[1]})
                errors = errors + 1;

            if (fa_sum !== {
                fa_in[6]^fa_in[7]^fa_in[8],
                fa_in[3]^fa_in[4]^fa_in[5],
                fa_in[0]^fa_in[1]^fa_in[2]
            })
                errors = errors + 1;

            if (fa_carry !== {
                ((fa_in[6]&fa_in[7]) |
                 (fa_in[8]&(fa_in[6]^fa_in[7]))),
                ((fa_in[3]&fa_in[4]) |
                 (fa_in[5]&(fa_in[3]^fa_in[4]))),
                ((fa_in[0]&fa_in[1]) |
                 (fa_in[2]&(fa_in[0]^fa_in[1])))
            })
                errors = errors + 1;
        end

        $display("STAGE 2 TEST");
        $display("Test cases: 1000");
        $display("Errors: %0d", errors);

        if (errors == 0)
            $display("PASS");
        else
            $display("FAIL");

        $finish;
    end

endmodule