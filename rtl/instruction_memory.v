module instruction_memory (
    input  wire [31:0] addr,
    output reg  [31:0] instruction
);

    reg [31:0] memory [0:15];  // 16 instruction locations

    initial begin
        // Example RISC-V machine codes for testing
        // (Replace with your own program later)
        memory[0] = 32'b0000000_00010_00001_000_00011_0110011; // ADD x3, x1, x2
        memory[1] = 32'b0100000_00010_00001_000_00100_0110011; // SUB x4, x1, x2
        memory[2] = 32'b0000001_00010_00001_000_00101_0110011; // MUL x5, x1, x2 (Booth Multiplier)
        memory[3] = 32'b0000000_00011_00010_010_00110_0110011; // SLT x6, x2, x3 (logic)
        memory[4] = 32'b0000000_00100_00011_110_00111_0110011; // OR x7, x3, x4
        memory[5] = 32'b0000000_00101_00100_111_01000_0110011; // AND x8, x4, x5
        memory[6] = 32'b0000000_00110_00000_001_01001_0010011; // SLLI x9, x0, 6
        memory[7] = 32'h00000013; // NOP
        memory[8] = 32'h00000013; // NOP
        memory[9] = 32'h00000013; // NOP
    end

    always @(*) begin
        instruction = memory[addr[5:2]];  // word-aligned access
    end

endmodule
