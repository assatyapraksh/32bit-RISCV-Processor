module top_risc_core_base (
    input  wire clk,
    input  wire rst,
    output wire [7:0] led
);
    (* dont_touch = "true" *) top_risc_core u (
        .clk(clk),
        .rst(rst)
    );

    // Connect ALU result + PC to LED (forces chain preservation)
    assign led = u.ex_alu_result[7:0] ^ u.if_instr_addr[7:0];  // XOR to use both
endmodule