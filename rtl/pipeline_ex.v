// =============================================================
// Execute (EX) Stage for 32-bit RISC Processor
// Integrates ALU, branch logic, and operand selection
// =============================================================
module pipeline_ex (
    input  wire [31:0] reg_data1,     // operand 1 from ID
    input  wire [31:0] reg_data2,     // operand 2 from ID
    input  wire [31:0] imm_out,       // immediate value
    input  wire [31:0] pc_in,         // PC from ID stage
    input  wire [1:0]  alu_op,        // ALU operation control
    input  wire        alu_src,       // select between reg_data2 or imm_out
    input  wire        branch,        // branch control
    input  wire [2:0]  funct3,        // function code (for ALU)
    input  wire [6:0]  funct7,        // extra ALU info

    output wire [31:0] alu_result,    // result of ALU
    output wire [31:0] branch_target, // target PC for branch
    output wire        zero_flag,     // zero output for branch check
    output wire [31:0] reg_data2_out  // passed to MEM stage
);

    // Internal signals
    wire [31:0] alu_input2;
    reg  [3:0]  alu_control;  // derived ALU control signal

    // Operand select: either register or immediate
    assign alu_input2 = (alu_src) ? imm_out : reg_data2;

    // Pass reg_data2 to MEM stage
    assign reg_data2_out = reg_data2;

    // Compute branch target
    assign branch_target = pc_in + (imm_out << 1);

    // =============================================================
    // ALU Control Logic (simplified example)
    // =============================================================
    always @(*) begin
        case (alu_op)
            2'b00: alu_control = 4'b0000;   // Load/store = ADD
            2'b01: alu_control = 4'b0001;   // Branch = SUB
            2'b10: begin
                // R-type (based on funct3/funct7)
                case (funct3)
                    3'b000: alu_control = (funct7[5]) ? 4'b0001 : 4'b0000; // SUB / ADD
                    3'b111: alu_control = 4'b0010; // AND
                    3'b110: alu_control = 4'b0011; // OR
                    3'b100: alu_control = 4'b0100; // XOR
                    3'b001: alu_control = 4'b1000; // SLL
                    3'b101: alu_control = (funct7[5]) ? 4'b1010 : 4'b1001; // SRA / SRL
                    3'b010: alu_control = 4'b1011; // SLT
                    default: alu_control = 4'b0000;
                endcase
            end
            default: alu_control = 4'b0000;
        endcase
    end

    // =============================================================
    // ALU Instantiation
    // =============================================================
alu #(.BASELINE(0)) alu_unit (
    .op_a(reg_data1),
    .op_b(alu_input2),
    .alu_ctrl(ex_alu_control),
    .result(alu_result),
    .zero(zero_flag)
);


endmodule
