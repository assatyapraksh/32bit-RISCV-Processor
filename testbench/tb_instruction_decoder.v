`timescale 1ns / 1ps

module tb_instruction_decoder;

    reg [31:0] instruction;
    wire [4:0] rs1, rs2, rd;
    wire [2:0] funct3;
    wire [6:0] funct7;
    wire [6:0] opcode;
    wire [31:0] imm_out;  // <-- new output

    // Instantiate the DUT
    instruction_decoder uut (
        .instruction(instruction),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .funct3(funct3),
        .funct7(funct7),
        .imm_out(imm_out),   // <-- connect new output
        .opcode(opcode)
    );

    initial begin
        $display("Time\tInstruction\tOpcode\tRS1\tRS2\tRD\tFunct3\tFunct7\tImm");
        $monitor("%0dns\t%h\t%h\t%0d\t%0d\t%0d\t%0h\t%0h\t%0h",
                 $time, instruction, opcode, rs1, rs2, rd, funct3, funct7, imm_out);

        // Example 1: ADD x1, x2, x3
        instruction = 32'b0000000_00011_00010_000_00001_0110011;
        #10;

        // Example 2: LW x5, 4(x2)
        instruction = 32'b000000000100_00010_010_00101_0000011;
        #10;

        // Example 3: SW x5, 8(x3)
        instruction = 32'b0000000_00101_00011_010_01000_0100011;
        #10;

        // Example 4: BEQ x1, x2, 12
        instruction = 32'b000000_00010_00001_000_01100_1100011;
        #10;

        $finish;
    end
endmodule
