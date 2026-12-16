module tb_comb_log;
	
    reg a, b, c;
    reg [7:0] sel;
    wire y;

    integer i, j;

    // DUT instantiation
    comb_log DUT (
        .a(a),
        .b(b),
        .c(c),
        .sel(sel),
        .y(y)
    );

    initial begin

        $monitor("Time=%0t | a=%b b=%b c=%b sel=%b | y=%b",
                  $time, a, b, c, sel, y);

        // Outer loop: Fault conditions
        for (i = 0; i < 9; i = i + 1) begin

            sel = 8'b00000001 << (i-1);

            // Normal operation
            if (i == 0)
                sel = 8'b00000000;

            // Inner loop: All input combinations
            for (j = 0; j < 8; j = j + 1) begin

                {a, b, c} = j;
                #10;

            end

        end

        $finish;

    end

endmodule

