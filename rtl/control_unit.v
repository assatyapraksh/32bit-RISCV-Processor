// control_unit.v - generates control signals based on opcode
module control_unit (
    input  wire [6:0] opcode,
    output reg        reg_write,
    output reg        mem_read,
    output reg        mem_write,
    output reg        branch,
    output reg        mem_to_reg,
    output reg        alu_src,
    output reg [1:0]  alu_op
);

    always @(*) begin
        // default: do nothing
        reg_write  = 0;
        mem_read   = 0;
        mem_write  = 0;
        branch     = 0;
        mem_to_reg = 0;
        alu_src    = 0;
        alu_op     = 2'b00;

        case (opcode)
            7'b0110011: begin  // R-type (ADD, SUB, MUL...)
                reg_write  = 1;
                alu_op     = 2'b10;
                alu_src    = 0;
            end

            7'b0000011: begin  // LOAD
                reg_write  = 1;
                mem_read   = 1;
                mem_to_reg = 1;
                alu_src    = 1;
                alu_op     = 2'b00;
            end

            7'b0100011: begin  // STORE
                mem_write  = 1;
                alu_src    = 1;
                alu_op     = 2'b00;
            end

            7'b1100011: begin  // BRANCH
                branch     = 1;
                alu_op     = 2'b01;
            end

            default: begin
                // keep all zeros (NOP)
            end
        endcase
    end
endmodule
