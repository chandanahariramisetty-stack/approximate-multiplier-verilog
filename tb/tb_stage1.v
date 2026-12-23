`timescale 1ns/1ps

module tb_stage1;

    reg [7:0] a, b;
    wire [63:0] pp;
    wire [3:0] fixed_lsb;

    integer i, count;

    stage1 dut (
        .a(a),
        .b(b),
        .pp(pp),
        .fixed_lsb(fixed_lsb)
    );

    initial begin
        a = 8'hFF;
        b = 8'hFF;

        #10;

        count = 0;

        for (i = 0; i < 64; i = i + 1)
            if (pp[i] === 1'b1)
                count = count + 1;

        $display("STAGE 1 TEST");
        $display("------------------------");
        $display("Input A          = %h", a);
        $display("Input B          = %h", b);
        $display("Active PPs       = %0d", count);
        $display("Fixed LSB        = %b", fixed_lsb);

        if (count == 49 && fixed_lsb == 4'b0110)
            $display("TEST PASSED");
        else
            $display("TEST FAILED");

        $finish;
    end

endmodule