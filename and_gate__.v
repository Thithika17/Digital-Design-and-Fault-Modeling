module and_gate__(
    input a,b,
    input [5:0] sel,
    output reg y
);

    reg a_t,b_t;
    wire y_t;

    assign y_t = a_t & b_t;

    always @(*) begin
        a_t = (sel[0]) ? 1'b0 : ((sel[1]) ? 1'b1 : a);
        b_t = (sel[2]) ? 1'b0 : ((sel[3]) ? 1'b1 : b);
        y   = (sel[4]) ? 1'b0 : ((sel[5]) ? 1'b1 : y_t);
    end

endmodule
