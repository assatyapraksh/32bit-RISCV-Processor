module pipeline_if_stage (
    input  wire clk,
    input  wire rst,
    input  wire [31:0] branch_target,
    input  wire branch_taken,
    output wire [31:0] instr_addr,
    output wire [31:0] instr_data
);

    wire [31:0] pc_out;

    // Program Counter
    pc program_counter (
        .clk(clk),
        .rst(rst),
        .branch_target(branch_target),
        .branch_taken(branch_taken),
        .pc_out(pc_out)
    );

    assign instr_addr = pc_out;

    // Instruction Memory
    instruction_memory imem (
        .addr(pc_out),
        .instruction(instr_data)
    );

endmodule
