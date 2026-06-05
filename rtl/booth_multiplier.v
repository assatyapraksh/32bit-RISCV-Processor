(* use_dsp = "yes" *)          // This is CRUCIAL
(* keep_hierarchy = "yes" *)   // Prevent Vivado from flattening
module booth_multiplier (
    input  signed [31:0] a,
    input  signed [31:0] b,
    output signed [63:0] product
);

    // === STEP 1: Force Vivado to use 2× DSP48E1 (18×18 → 36×36) ===
    // Artix-7 DSP can do 25×18 natively → we split 32×32 into two 17×17 + handling
    wire signed [17:0] a_h = { {2{a[31]}}, a[31:16] };  // Upper 16+sign
    wire signed [17:0] a_l = { 2'b00, a[15:0] };         // Lower 16
    wire signed [17:0] b_h = { {2{b[31]}}, b[31:16] };
    wire signed [17:0] b_l = { 2'b00, b[15:0] };

    wire signed [35:0] p11, p12, p21, p22;

    // 4× 18×18 multiplications using DSP48E1
    DSP48E1 #(
        .AREG(1), .BREG(1), .MREG(1), .PREG(1),
        .USE_MULT("MULTIPLY")
    ) dsp1 (.A({14'd0, a_l}), .B({14'd0, b_l}), .P(p11), .CLK(1'b0));
    DSP48E1 dsp2 (.A({14'd0, a_l}), .B({14'd0, b_h}), .P(p12), .CLK(1'b0));
    DSP48E1 dsp3 (.A({14'd0, a_h}), .B({14'd0, b_l}), .P(p21), .CLK(1'b0));
    DSP48E1 dsp4 (.A({14'd0, a_h}), .B({14'd0, b_h}), .P(p22), .CLK(1'b0));

    // === STEP 2: Reconstruct full 64-bit product using only ADDERS (no big tree) ===
    wire signed [63:0] part1 = {28'd0, p11};
    wire signed [63:0] part2 = {12'd0, p12, 16'd0};
    wire signed [63:0] part3 = {12'd0, p21, 16'd0};
    wire signed [63:0] part4 = {p22, 32'd0};

    assign product = part1 + part2 + part3 + part4;

endmodule