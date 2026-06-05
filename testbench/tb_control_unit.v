`timescale 1ns/1ps
module tb_control_unit;

    reg [6:0] opcode;
    wire reg_write, mem_read, mem_write, branch, mem_to_reg, alu_src;
    wire [1:0] alu_op;

    control_unit uut (
        .opcode(opcode),
        .reg_write(reg_write),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .branch(branch),
        .mem_to_reg(mem_to_reg),
        .alu_src(alu_src),
        .alu_op(alu_op)
    );

    initial begin
        opcode = 7'b0110011; #10; // R-type
        opcode = 7'b0000011; #10; // LOAD
        opcode = 7'b0100011; #10; // STORE
        opcode = 7'b1100011; #10; // BRANCH
        opcode = 7'b1111111; #10; // Unknown
        $stop;
    end
endmodule
