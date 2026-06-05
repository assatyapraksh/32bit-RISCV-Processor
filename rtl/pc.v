// pc.v - Program Counter module
module pc (
    input wire clk,             // Clock signal
    input wire rst,             // Reset signal
    input wire branch_taken,    // When high, jump to branch_target
    input wire [31:0] branch_target, // Target address for branch
    output reg [31:0] pc_out    // Current instruction address
);

    always @(posedge clk or posedge rst) begin
        if (rst)
            pc_out <= 32'b0; // Reset PC to 0
        else if (branch_taken)
            pc_out <= branch_target; // Jump to target
        else
            pc_out <= pc_out + 4; // Move to next instruction
    end

endmodule
