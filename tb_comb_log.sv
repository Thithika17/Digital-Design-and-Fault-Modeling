`timescale 1ns / 1ps
	
module tb_comb_log;

    logic a, b, c;
    logic [7:0] sel;
    wire y;

    int i, j;

    // DUT instantiation
    comb_log DUT (
        .a(a),
        .b(b),
        .c(c),
        .sel(sel),
        .y(y)
    );

    initial begin

        $dumpfile("dump.vcd");
        $dumpvars(0, tb_comb_log);

        $monitor("Time=%0t | a=%b b=%b c=%b sel=%b | y=%b",
                  $time, a, b, c, sel, y);

        for (i = 0; i < 9; i++) begin

            sel = 8'b00000000;

            if (i > 0)
                sel[i-1] = 1'b1;

            for (j = 0; j < 8; j++) begin

                {a, b, c} = j;

                #10;

            end
        end

        $finish;

    end

endmodule


