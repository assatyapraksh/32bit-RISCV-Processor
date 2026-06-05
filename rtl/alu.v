// File: alu.v   ← Replace your current alu.v with this one
module alu #(
    parameter BASELINE = 1  
    // BASELINE = 1 → Ripple Carry + Array Multiplier
    // BASELINE = 0 Carry-Skip + Radix-8 Booth (Optimized)
)(
    input  [31:0] op_a,
    input  [31:0] op_b,
    input  [3:0]  alu_ctrl,
    output reg [31:0] result,
    output            zero
);

    wire is_sub = (alu_ctrl == 4'b0001);
    wire [31:0] b_eff = is_sub ? ~op_b : op_b;
    wire        cin_eff = is_sub;

    wire [31:0] sum_baseline, sum_opt;
    wire [63:0] mul_baseline, mul_opt;
    wire cout_dummy;

    // ================================================================
    // 1. ADDER PATH - Toggle between Ripple and Carry-Skip
    // ================================================================
    generate
        if (BASELINE) begin : BASE_ADD
            ripple_adder32 u_ripple (
                .a   (op_a),
                .b   (b_eff),
                .cin (cin_eff),
                .sum (sum_baseline),
                .cout(cout_dummy)
            );
        end else begin : OPT_ADD
            carry_skip_adder u_csa (
                .a   (op_a),
                .b   (b_eff),
                .cin (cin_eff),
                .sum (sum_opt),
                .cout(cout_dummy)
            );
        end
    endgenerate

    wire [31:0] add_result = BASELINE ? sum_baseline : sum_opt;

    // ================================================================
    // 2. MULTIPLIER PATH - Toggle between Array and Booth Radix-8
    // ================================================================
    generate
        if (BASELINE) begin : BASE_MUL
            binary_multiplier32 u_array_mul (
                .a    (op_a),
                .b    (op_b),
                .prod (mul_baseline)
            );
        end else begin : OPT_MUL
            booth_multiplier u_booth_mul (
                .a       (op_a),
                .b       (op_b),
                .product (mul_opt)
            );
        end
    endgenerate

    wire [63:0] mul_result = BASELINE ? mul_baseline : mul_opt;

    // ================================================================
    // 3. FINAL RESULT MUX (All 10 RV32I operations)
    // ================================================================
    always @(*) begin
        case (alu_ctrl)
            4'b0000: result = add_result;                    // ADD
            4'b0001: result = add_result;                    // SUB
            4'b0010: result = op_a & op_b;                   // AND
            4'b0011: result = op_a | op_b;                   // OR
            4'b0100: result = op_a ^ op_b;                  // XOR
            4'b0101: result = mul_result[31:0];              // MUL (lower 32 bits)
            4'b0110: result = op_a << op_b[4:0];             // SLL
            4'b0111: result = op_a >> op_b[4:0];             // SRL
            4'b1000: result = $signed(op_a) >>> op_b[4:0];   // SRA
            4'b1001: result = {31'd0, $signed(op_a) < $signed(op_b)}; // SLT
            default: result = 32'd0;
        endcase
    end

    assign zero = (result == 32'd0);

endmodule