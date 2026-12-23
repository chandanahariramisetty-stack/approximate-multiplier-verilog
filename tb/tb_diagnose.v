`timescale 1ns/1ps

module tb_diagnose;

    reg [7:0] a, b;
    wire [15:0] approx_p, exact_p;

    approx_mul8 U1(a, b, approx_p);
    exact_mul8 U2(a, b, exact_p);

    initial begin
        a = 0;
        b = 0;
        #1;

        $display("A=%0d B=%0d Approx=%0d Exact=%0d",
                 a, b, approx_p, exact_p);

        $finish;
    end

endmodule