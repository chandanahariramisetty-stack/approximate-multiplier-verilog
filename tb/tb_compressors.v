`timescale 1ns/1ps
module tb_compressors;
    reg  x1, x2, x3, x4;
    wire s_a, c_a, s_c, c_c;
    integer i, ex_s, ex_c, ex_v, ex_count, ap_v, ed;
    integer a_err, a_neg, c_err, c_neg, fail;

    acmlc u_acmlc (.x1(x1), .x2(x2), .x3(x3), .x4(x4), .sum(s_a), .carry(c_a));
    cac   u_cac   (.x1(x1), .x2(x2), .x3(x3), .x4(x4), .sum(s_c), .carry(c_c));

    initial begin
        a_err = 0; a_neg = 0; c_err = 0; c_neg = 0; fail = 0;
        $display(" X4X3X2X1 | exact(s,c) | ACMLC(s,c) ED | CAC(s,c) ED");
        for (i = 0; i < 16; i = i + 1) begin
            {x4, x3, x2, x1} = i[3:0];
            #1;
           ex_count = (x1 ? 1 : 0) +
           (x2 ? 1 : 0) +
           (x3 ? 1 : 0) +
           (x4 ? 1 : 0);

ex_s = ex_count % 2;
ex_c = ex_count / 2;

ex_v = ex_s + 2*ex_c;
            ap_v = s_a + 2*c_a; ed = ap_v - ex_v;
            if (ed != 0) a_err = a_err + 1;
            if (ed <  0) a_neg = a_neg + 1;
            $display("    %b   |    %0d,%0d     |    %0d,%0d   %+0d   |    %0d,%0d   %+0d",
                     i[3:0], ex_s, ex_c, s_a, c_a, ed, s_c, c_c, (s_c + 2*c_c) - ex_v);

            ap_v = s_c + 2*c_c; ed = ap_v - ex_v;
            if (ed != 0) c_err = c_err + 1;
            if (ed <  0) c_neg = c_neg + 1;
        end
        $display("----------------------------------------------------------");
        $display("ACMLC: %0d errors, %0d negative (paper: 9 errors, 3 negative)", a_err, a_neg);
        $display("CAC  : %0d errors, %0d negative (paper: 7 errors, 1 negative)", c_err, c_neg);
        if ((a_err == 9 && a_neg == 3 && c_err == 7 && c_neg == 1))
            $display("RESULT: PASS - compressors match Table I of the paper");
        else begin
            $display("RESULT: FAIL"); fail = 1;
        end
        $finish;
    end
endmodule