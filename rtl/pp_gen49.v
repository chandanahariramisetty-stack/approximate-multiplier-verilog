`timescale 1ns/1ps

module pp_gen49 (
    input wire [7:0] a,
    input wire [7:0] b,
    output wire [63:0] pp
);

    genvar i, j;

    generate
        for (i = 0; i < 8; i = i + 1) begin : ROW
            for (j = 0; j < 8; j = j + 1) begin : COL

                if ((i + j >= 4) &&
                    !((i == 0 && j >= 4) ||
                      (i == 1 && j == 7))) begin

                    assign pp[i*8+j] = a[i] & b[j];

                end
                else begin
                    assign pp[i*8+j] = 1'b0;
                end

            end
        end
    endgenerate

endmodule