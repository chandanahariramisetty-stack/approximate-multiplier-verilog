`timescale 1ns/1ps

module tb_pp_gen49;

    reg [7:0] a, b;
    wire [63:0] pp;
    integer i, j;

    pp_gen49 dut (
        .a(a),
        .b(b),
        .pp(pp)
    );

    initial begin
        a = 8'hFF;
        b = 8'hFF;
        #10;

        $display("PARTIAL PRODUCT MAP");
        $display("1 = Active, 0 = Eliminated");

        for (i = 7; i >= 0; i = i - 1) begin
            for (j = 7; j >= 0; j = j - 1)
                $write("%b ", pp[i*8+j]);
            $display("");
        end

        $finish;
    end

endmodule