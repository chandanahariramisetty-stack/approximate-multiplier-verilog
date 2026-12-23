`timescale 1ns/1ps

module tb_approx_mul8;

    reg [7:0] a, b;
    wire [15:0] y_app, y_ex;

    integer i;
    integer seed;

    approx_mul8 dut (.a(a), .b(b), .p(y_app));
    exact_mul8 u_exact (.a(a), .b(b), .p(y_ex));

    initial begin
        seed = 32'hC0FFEE;

        $display("Starting approximate multiplier test...");

        for (i = 0; i < 10; i = i + 1) begin
            $display("Testing vector %0d", i);

            a = $random(seed);
            b = $random(seed);

            #1;

            $display("A=%d B=%d Approx=%d Exact=%d",
                     a, b, y_app, y_ex);
        end

        $display("TEST COMPLETED");
        $finish;
    end

endmodule