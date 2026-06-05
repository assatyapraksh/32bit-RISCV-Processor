`timescale 1ns/1ps
module tb_pipeline_if_stage();

    reg clk;
    reg rst;
    reg [31:0] branch_target;
    reg branch_taken;
    wire [31:0] instr_addr;
    wire [31:0] instr_data;

    pipeline_if_stage uut (
        .clk(clk),
        .rst(rst),
        .branch_target(branch_target),
        .branch_taken(branch_taken),
        .instr_addr(instr_addr),
        .instr_data(instr_data)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        branch_target = 32'd16;
        branch_taken = 0;

        #10 rst = 0;
        #30 branch_taken = 1; // Take branch
        #10 branch_taken = 0; // Stop branching
        #40 $finish;
    end

endmodule
