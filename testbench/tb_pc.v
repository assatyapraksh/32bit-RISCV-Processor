// tb_pc.v - testbench for pc module
`timescale 1ns/1ps

module tb_pc;
    reg clk;
    reg rst;
    reg branch_taken;
    reg [31:0] branch_target;
    wire [31:0] pc_out;

    // Instantiate the PC module
    pc uut (
        .clk(clk),
        .rst(rst),
        .branch_taken(branch_taken),
        .branch_target(branch_target),
        .pc_out(pc_out)
    );

    // Clock generator: toggle every 10 ns
    always #10 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 0;
        rst = 1;
        branch_taken = 0;
        branch_target = 32'd0;

        // Step 1: Reset PC
        #20 rst = 0;

        // Step 2: Let PC increment normally
        #100;

        // Step 3: Branch to a new address
        branch_target = 32'd40;
        branch_taken = 1;
        #20 branch_taken = 0;

        // Step 4: Continue normal increments
        #100;

        $stop;
    end
endmodule

