`timescale 1ns/1ps
module top_risc_core_opt (
    input wire clk,
    input wire rst,
    output wire [7:0] led,
    // === EXPOSE PC AND INSTRUCTION ===
    output wire [31:0] pc_out,
    output wire [31:0] instr_data
);
    (* dont_touch = "true" *)
    top_risc_core u (
        .clk(clk),
        .rst(rst)
    );

    // === CONNECT INTERNAL SIGNALS TO OUTPUTS ===
    assign pc_out     = u.if_instr_addr;   // PC
    assign instr_data = u.if_instr_data;   // Fetched instruction

    // LED: ALU result XOR PC
    assign led = u.ex_alu_result[7:0] ^ u.if_instr_addr[7:0];
endmodule