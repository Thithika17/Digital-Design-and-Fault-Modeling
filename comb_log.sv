module comb_log (
    input  logic a, b, c,
    input  logic [7:0] sel,
    output logic y
);	

    logic a_t, b_t, c_t;
    logic y_t;

    // Boolean function: Y = AB + C
    assign y_t = (a_t & b_t) | c_t;

    always_comb begin

        // Fault injection at input A
        a_t = sel[0] ? 1'b0 :
              (sel[1] ? 1'b1 : a);

        // Fault injection at input B
        b_t = sel[2] ? 1'b0 :
              (sel[3] ? 1'b1 : b);

        // Fault injection at input C
        c_t = sel[4] ? 1'b0 :
              (sel[5] ? 1'b1 : c);

        // Fault injection at output Y
        y = sel[6] ? 1'b0 :
            (sel[7] ? 1'b1 : y_t);

    end

endmodule

