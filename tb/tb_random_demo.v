
`timescale 1ns/1ps

module tb_random_demo;

    reg [7:0] a, b;
    wire [15:0] approx_result;
    wire [15:0] exact_result;

    integer error;
    integer status;

    initial begin

        $display("==============================");
        $display("  INTERACTIVE 8-BIT MULTIPLIER");
        $display("==============================");

        while (1) begin

            $write("\nEnter A (0-255): ");
            status = $fscanf(32'h80000000, "%d", a);
            if (status != 1) $finish;

            $write("Enter B (0-255): ");
            status = $fscanf(32'h80000000, "%d", b);
            if (status != 1) $finish;

            #1;

            if (exact_result >= approx_result)
                error = exact_result - approx_result;
            else
                error = approx_result - exact_result;

            $display("\n--------- RESULTS ---------");
            $display("A                = %0d", a);
            $display("B                = %0d", b);
            $display("Exact Product    = %0d", exact_result);
            $display("Approx Product   = %0d", approx_result);
            $display("Exact Binary     = %016b", exact_result);
            $display("Approx Binary    = %016b", approx_result);
            $display("Absolute Error   = %0d", error);
            $display("---------------------------");

        end
    end

    approx_mul8 U1 (
        .a(a),
        .b(b),
        .p(approx_result)
    );

    exact_mul8 U2 (
        .a(a),
        .b(b),
        .p(exact_result)
    );

endmodule
