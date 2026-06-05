//===========================================================
// Simple Mode + Opcode based ALU Controller
//===========================================================
module risc_mode_test (
    input  wire clk,
    input  wire rst,
    input  wire mode,           // 1 = register addressing, 0 = immediate
    input  wire [1:0] opcode,   // 01 = ADD, 10 = SUB, 11 = MUL
    input  wire [31:0] in1,     // Operand 1
    input  wire [31:0] in2,     // Operand 2
    output reg  [31:0] result   // Output
);

    always @(*) begin
        if (mode == 1'b1) begin
            // Register Addressing Mode
            case (opcode)
                2'b01: result = in1 + in2;        // ADD
                2'b10: result = in1 - in2;        // SUB
                2'b11: result = in1 * in2;        // MUL
                default: result = 32'd0;
            endcase
        end else begin
            // Immediate Addressing Mode (optional)
            result = in1 + in2;  // You can extend later
        end
    end
endmodule
