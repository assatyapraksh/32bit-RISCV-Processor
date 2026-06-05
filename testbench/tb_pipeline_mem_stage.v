//=====================================================
// tb_pipeline_mem_stage.v - Testbench for MEM Stage
//=====================================================
`timescale 1ns / 1ps

module tb_pipeline_mem_stage;

    // Testbench signals
    reg clk;
    reg mem_read;
    reg mem_write;
    reg [31:0] alu_result;
    reg [31:0] write_data;
    wire [31:0] mem_read_data;
    wire [31:0] alu_result_out;

    // Instantiate the DUT (Device Under Test)
    pipeline_mem_stage uut (
        .clk(clk),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .alu_result(alu_result),
        .write_data(write_data),
        .mem_read_data(mem_read_data),
        .alu_result_out(alu_result_out)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Test sequence
    initial begin
        // Initialize
        clk = 0;
        mem_read = 0;
        mem_write = 0;
        alu_result = 0;
        write_data = 0;

        // 1️⃣ Write operation: store 0xABCDE123 at address 0x10
        #10 alu_result = 32'h10; write_data = 32'hABCDE123; mem_write = 1;
        #10 mem_write = 0;

        // 2️⃣ Write another value: store 0x12345678 at address 0x20
        #10 alu_result = 32'h20; write_data = 32'h12345678; mem_write = 1;
        #10 mem_write = 0;

        // 3️⃣ Read operation 1 (load from 0x10)
        #10 alu_result = 32'h10; mem_read = 1;
        #10 mem_read = 0;

        // 4️⃣ Read operation 2 (load from 0x20)
        #10 alu_result = 32'h20; mem_read = 1;
        #10 mem_read = 0;

        // End simulation
        #20 $stop;
    end
endmodule
