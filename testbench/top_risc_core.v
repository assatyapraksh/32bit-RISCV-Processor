`timescale 1ns/1ps

(* keep_hierarchy = "yes" *)
module top_risc_core (
    input  wire clk,
    input  wire rst
);

    // ========================================
    // IF STAGE SIGNALS
    // ========================================
    (* dont_touch = "true" *) wire [31:0] if_instr_addr;
    (* dont_touch = "true" *) wire [31:0] if_instr_data;

    // ========================================
    // ID STAGE SIGNALS
    // ========================================
    (* dont_touch = "true" *) wire [31:0] id_reg_data1;
    (* dont_touch = "true" *) wire [31:0] id_reg_data2;
    (* dont_touch = "true" *) wire [31:0] id_imm_out;
    (* dont_touch = "true" *) wire [4:0]  id_rd;
    (* dont_touch = "true" *) wire [2:0]  id_funct3;
    (* dont_touch = "true" *) wire [6:0]  id_funct7;
    (* dont_touch = "true" *) wire [1:0]  id_alu_op;
    (* dont_touch = "true" *) wire        id_reg_write;
    (* dont_touch = "true" *) wire        id_mem_read;
    (* dont_touch = "true" *) wire        id_mem_write;
    (* dont_touch = "true" *) wire        id_mem_to_reg;
    (* dont_touch = "true" *) wire        id_alu_src;
    (* dont_touch = "true" *) wire        id_branch;

    // ========================================
    // EX STAGE SIGNALS
    // ========================================
    (* dont_touch = "true" *) wire [31:0] ex_alu_result;
    (* dont_touch = "true" *) wire [31:0] ex_branch_target;
    (* dont_touch = "true" *) wire        ex_zero_flag;
    (* dont_touch = "true" *) wire [31:0] ex_reg_data2_out;

    // ========================================
    // MEM STAGE SIGNALS
    // ========================================
    (* dont_touch = "true" *) wire [31:0] mem_read_data;
    (* dont_touch = "true" *) wire [31:0] mem_alu_result_out;

    // ========================================
    // WB STAGE SIGNALS
    // ========================================
    (* dont_touch = "true" *) wire [31:0] wb_data_out;

    // ========================================
    // 1. IF STAGE
    // ========================================
    (* dont_touch = "true" *) 
   pipeline_if_stage if_stage (
    .clk(clk),
    .rst(rst),
    .branch_target(ex_branch_target),
    .branch_taken(id_branch & ex_zero_flag)
    // Remove .instr_addr and .instr_data
);

    // ========================================
    // 2. ID STAGE (WITH WB FEEDBACK)
    // ========================================
    (* dont_touch = "true" *) 
    pipeline_id id_stage (
        .clk(clk),
        .rst(rst),
        .instruction(if_instr_data),
        .pc_in(if_instr_addr),
        .wb_data(wb_data_out),           // ← FROM WB
        .wb_rd(id_rd),                   // ← FROM ID (forwarded)
        .wb_reg_write(id_reg_write),     // ← FROM ID (forwarded)
        .reg_data1(id_reg_data1),
        .reg_data2(id_reg_data2),
        .imm_out(id_imm_out),
        .rd(id_rd),
        .funct3(id_funct3),
        .funct7(id_funct7),
        .alu_op(id_alu_op),
        .reg_write(id_reg_write),
        .mem_read(id_mem_read),
        .mem_write(id_mem_write),
        .mem_to_reg(id_mem_to_reg),
        .alu_src(id_alu_src),
        .branch(id_branch)
    );

    // ========================================
    // 3. EX STAGE
    // ========================================
    (* dont_touch = "true" *) 
    pipeline_ex ex_stage (
        .reg_data1(id_reg_data1),
        .reg_data2(id_reg_data2),
        .imm_out(id_imm_out),
        .pc_in(if_instr_addr),
        .alu_op(id_alu_op),
        .alu_src(id_alu_src),
        .branch(id_branch),
        .funct3(id_funct3),
        .funct7(id_funct7),
        .alu_result(ex_alu_result),
        .branch_target(ex_branch_target),
        .zero_flag(ex_zero_flag),
        .reg_data2_out(ex_reg_data2_out)
    );

    // ========================================
    // 4. MEM STAGE
    // ========================================
    (* dont_touch = "true" *) 
    pipeline_mem_stage mem_stage (
        .clk(clk),
        .mem_read(id_mem_read),
        .mem_write(id_mem_write),
        .alu_result(ex_alu_result),
        .write_data(ex_reg_data2_out),
        .mem_read_data(mem_read_data),
        .alu_result_out(mem_alu_result_out)
    );

    // ========================================
    // 5. WB STAGE
    // ========================================
    (* dont_touch = "true" *) 
    pipeline_wb wb_stage (
        .alu_result_in(mem_alu_result_out),
        .mem_data_in(mem_read_data),
        .mem_to_reg(id_mem_to_reg),
        .wb_data_out(wb_data_out)
    );

endmodule