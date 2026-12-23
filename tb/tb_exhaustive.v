`timescale 1ns/1ps

module tb_exhaustive;

    reg [7:0] a, b;

    wire [15:0] approx_product;
    wire [15:0] exact_product;

    integer i, j;
    integer errors;
    integer exact_matches;
    integer absolute_error;
    integer max_error;
    integer total_error;
    integer exact_value;
    integer approx_value;

    real mae;
    real error_rate;

    approx_mul8 DUT1 (
        .a(a),
        .b(b),
        .p(approx_product)
    );

    exact_mul8 DUT2 (
        .a(a),
        .b(b),
        .p(exact_product)
    );

    initial begin

        errors = 0;
        exact_matches = 0;
        max_error = 0;
        total_error = 0;

        $display("EXHAUSTIVE MULTIPLIER TEST");
        $display("Testing all 65536 input combinations...");

        for (i = 0; i < 256; i = i + 1) begin
            for (j = 0; j < 256; j = j + 1) begin

                a = i;
                b = j;

                #1;

                exact_value = exact_product;
                approx_value = approx_product;

                if (approx_value != exact_value) begin
                    errors = errors + 1;

                    if (approx_value > exact_value)
                        absolute_error = approx_value - exact_value;
                    else
                        absolute_error = exact_value - approx_value;

                    total_error = total_error + absolute_error;

                    if (absolute_error > max_error)
                        max_error = absolute_error;
                end
                else begin
                    exact_matches = exact_matches + 1;
                end

            end
        end

        mae = total_error / 65536.0;
        error_rate = (errors / 65536.0) * 100.0;

        $display("--------------------------------");
        $display("Total test cases  : 65536");
        $display("Exact matches     : %0d", exact_matches);
        $display("Erroneous outputs : %0d", errors);
        $display("Error rate        : %0.4f%%", error_rate);
        $display("Maximum error     : %0d", max_error);
        $display("Mean absolute error: %0.4f", mae);
        $display("--------------------------------");

        $finish;

    end

endmodule