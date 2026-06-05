module pipeline_id (
    input wire clk,
    input wire rst,
    input wire [31:0] instruction,
    input wire [31:0] pc_in,
    // === ADD THESE 3 INPUTS FOR WB FEEDBACK ===
    input wire [31:0] wb_data,
    input wire [4:0]  wb_rd,
    input wire        wb_reg_write,
    // =========================================
    output wire [31:0] reg_data1,
    output wire [31:0] reg_data2,
    output wire [31:0] imm_out,
    output wire [4:0] rd,
    output wire [2:0] funct3,
    output wire [6:0] funct7,
    output wire [1:0] alu_op,
    output wire reg_write,
    output wire mem_read,
    output wire mem_write,
    output wire mem_to_reg,
    output wire alu_src,
    output wire branch
);
    // Internal wires
    wire [4:0] rs1, rs2;
    wire [6:0] opcode;

    // Instruction Decoder
    instruction_decoder u_decoder (
        .instruction(instruction),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .funct3(funct3),
        .funct7(funct7),
        .imm_out(imm_out),
        .opcode(opcode)
    );

    // Control Unit
    control_unit u_control (
        .opcode(opcode),
        .alu_op(alu_op),
        .reg_write(reg_write),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .mem_to_reg(mem_to_reg),
        .alu_src(alu_src),
        .branch(branch)
    );

    // Register File - NOW CONNECTS TO WB
    register_file u_regfile (
        .clk(clk),
        .rst(rst),
        .reg_write(wb_reg_write),  // ← FROM WB
        .rs1(rs1),
        .rs2(rs2),
        .rd(wb_rd),                // ← FROM WB
        .write_data(wb_data),      // ← FROM WB
        .read_data1(reg_data1),
        .read_data2(reg_data2)
    );
endmodule