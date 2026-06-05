module top_alu_opt (
    input  [31:0] op_a,
    input  [31:0] op_b,
    input   [3:0] alu_ctrl,
    output [31:0] result
);
    alu #(.BASELINE(0)) u_alu (
        .op_a     (op_a),
        .op_b     (op_b),
        .alu_ctrl (alu_ctrl),
        .result   (result)
    );
endmodule
