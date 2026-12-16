`timescale 1ns / 1ps

module tb_and_gate__;

    reg a, b;
    reg [5:0] sel;
    wire y;

    integer i, j;

    // DUT instantiation
    and_gate__ DUT (
        .a(a),
        .b(b),
        .sel(sel),
        .y(y)
    );

    initial begin

        $monitor("Time=%0t | a=%b b=%b | sel=%b | y=%b",
                  $time, a, b, sel, y);

        // Test normal operation and all six fault conditions
        for (i = 0; i < 7; i = i + 1) begin

            sel = 6'b00000000;

            if (i > 0)
                sel[i-1] = 1'b1;

            // Test all four input combinations
            for (j = 0; j < 4; j = j + 1) begin
                {a,b} = j;
                #10;
            end

        end

        $finish;
    end

endmodule
