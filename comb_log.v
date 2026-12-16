module comb_log(
    input a, b, c,
    input [7:0] sel,
    output reg y
);	

    reg a_t, b_t, c_t;
    wire y_t;

    assign y_t = (a_t & b_t) | c_t;

    always @(*) begin
        a_t = sel[0] ? 1'b0 : (sel[1] ? 1'b1 : a);
        b_t = sel[2] ? 1'b0 : (sel[3] ? 1'b1 : b);
        c_t = sel[4] ? 1'b0 : (sel[5] ? 1'b1 : c);
        y = sel[6] ? 1'b0 : (sel[7] ? 1'b1 : y_t);
    end

endmodule

