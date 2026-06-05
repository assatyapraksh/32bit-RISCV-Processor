`timescale 1ns / 1ps
module tb_pipeline_ex;

    // Inputs
    reg  [31:0] reg_data1;
    reg  [31:0] reg_data2;
    reg  [31:0] imm_out;
    reg  [31:0] pc_in;
    reg  [1:0]  alu_op;
    reg         alu_src;
    reg         branch;
    reg  [2:0]  funct3;
    reg  [6:0]  funct7;

    // Outputs
    wire [31:0] alu_result;
    wire [31:0] branch_target;
    wire        zero_flag;
    wire [31:0] reg_data2_out;

    // Instantiate the EX stage
    pipeline_ex uut (
        .reg_data1(reg_data1),
        .reg_data2(reg_data2),
        .imm_out(imm_out),
        .pc_in(pc_in),
        .alu_op(alu_op),
        .alu_src(alu_src),
        .branch(branch),
        .funct3(funct3),
        .funct7(funct7),
        .alu_result(alu_result),
        .branch_target(branch_target),
        .zero_flag(zero_flag),
        .reg_data2_out(reg_data2_out)
    );

    initial begin
        $display("--------------------------------------------------------------------------");
        $display("Time | alu_op | alu_src | funct3 | funct7 |  A  |  B/Imm  | ALU Result | Zero | Branch Target");
        $display("--------------------------------------------------------------------------");

        // Test 1: ADD (R-type)
        reg_data1 = 10; reg_data2 = 5; imm_out = 8; pc_in = 100;
        alu_op = 2'b10; alu_src = 0; branch = 0; funct3 = 3'b000; funct7 = 7'b0000000; #10;
        $display("%4t |   %b   |   %b    |  %b  |  %b  | %3d | %3d | %3d | %b | %3d", 
                 $time, alu_op, alu_src, funct3, funct7, reg_data1, reg_data2, alu_result, zero_flag, branch_target);

        // Test 2: SUB (R-type)
        reg_data1 = 15; reg_data2 = 20; alu_op = 2'b10; funct3 = 3'b000; funct7 = 7'b0100000; #10;
        $display("%4t |   %b   |   %b    |  %b  |  %b  | %3d | %3d | %3d | %b | %3d",
                 $time, alu_op, alu_src, funct3, funct7, reg_data1, reg_data2, alu_result, zero_flag, branch_target);

        // Test 3: AND
        reg_data1 = 8'hF0; reg_data2 = 8'h0F; funct3 = 3'b111; funct7 = 7'b0000000; #10;
        $display("%4t |   %b   |   %b    |  %b  |  %b  | %3h | %3h | %3h | %b | %3d",
                 $time, alu_op, alu_src, funct3, funct7, reg_data1, reg_data2, alu_result, zero_flag, branch_target);

        // Test 4: Shift Left Logical (SLL)
        reg_data1 = 32'h00000001; reg_data2 = 3; funct3 = 3'b001; funct7 = 7'b0000000; #10;
        $display("%4t |   %b   |   %b    |  %b  |  %b  | %3h | %3h | %3h | %b | %3d",
                 $time, alu_op, alu_src, funct3, funct7, reg_data1, reg_data2, alu_result, zero_flag, branch_target);

        // Test 5: ADDI (I-type: alu_src = 1)
        reg_data1 = 10; imm_out = 5; alu_op = 2'b00; alu_src = 1; funct3 = 3'b000; #10;
        $display("%4t |   %b   |   %b    |  %b  |  %b  | %3d | %3d | %3d | %b | %3d",
                 $time, alu_op, alu_src, funct3, funct7, reg_data1, imm_out, alu_result, zero_flag, branch_target);

        // Test 6: Branch Target Calculation
        pc_in = 32'd100; imm_out = 32'd4; branch = 1; alu_op = 2'b01; alu_src = 0; #10;
        $display("%4t |   %b   |   %b    |  %b  |  %b  | %3d | %3d | %3d | %b | %3d",
                 $time, alu_op, alu_src, funct3, funct7, reg_data1, reg_data2, alu_result, zero_flag, branch_target);

        $display("--------------------------------------------------------------------------");
        $finish;
    end

endmodule

