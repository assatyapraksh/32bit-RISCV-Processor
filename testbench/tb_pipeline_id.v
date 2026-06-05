`timescale 1ns/1ps
module tb_pipeline_id;

    // Testbench signals
    reg  clk;
    reg  rst;
    reg  [31:0] instruction;
    reg  [31:0] pc_in;

    wire [31:0] reg_data1;
    wire [31:0] reg_data2;
    wire [31:0] imm_out;
    wire [4:0]  rd;
    wire [2:0]  funct3;
    wire [6:0]  funct7;
    wire [1:0]  alu_op;
    wire        reg_write;
    wire        mem_read;
    wire        mem_write;
    wire        mem_to_reg;
    wire        alu_src;
    wire        branch;

    // Instantiate DUT
    pipeline_id uut (
        .clk(clk),
        .rst(rst),
        .instruction(instruction),
        .pc_in(pc_in),
        .reg_data1(reg_data1),
        .reg_data2(reg_data2),
        .imm_out(imm_out),
        .rd(rd),
        .funct3(funct3),
        .funct7(funct7),
        .alu_op(alu_op),
        .reg_write(reg_write),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .mem_to_reg(mem_to_reg),
        .alu_src(alu_src),
        .branch(branch)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Test sequence
    initial begin
        clk = 0; rst = 1;
        instruction = 0; pc_in = 0;

        // Reset release
        #10 rst = 0;

        // Example 1: ADD x1, x2, x3 (opcode 0110011)
        instruction = 32'b0000000_00011_00010_000_00001_0110011;
        pc_in = 32'h00000000;
        #20;

        // Example 2: LW x5, 4(x2) (opcode 0000011)
        instruction = 32'b000000000100_00010_010_00101_0000011;
        #20;

        // Example 3: SW x5, 8(x3) (opcode 0100011)
        instruction = 32'b0000000_00101_00011_010_01000_0100011;
        #20;

        // Example 4: BEQ x1, x2, 12 (opcode 1100011)
        instruction = 32'b000000_00010_00001_000_01100_1100011;
        #20;

        // End simulation
        #30 $finish;
    end
endmodule
