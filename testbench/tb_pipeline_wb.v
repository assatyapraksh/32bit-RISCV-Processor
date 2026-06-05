`timescale 1ns/1ps
module tb_pipeline_wb;

    // Testbench signals
    reg  [31:0] alu_result_in;
    reg  [31:0] mem_data_in;
    reg         mem_to_reg;
    wire [31:0] wb_data_out;

    // Instantiate the Write-Back stage
    pipeline_wb uut (
        .alu_result_in(alu_result_in),
        .mem_data_in(mem_data_in),
        .mem_to_reg(mem_to_reg),
        .wb_data_out(wb_data_out)
    );

    // Test procedure
    initial begin
        // Display header
        $display("Time\tmem_to_reg\tALU_result\tMem_data\tWB_output");
        $monitor("%0dns\t%b\t\t%h\t%h\t%h",
                 $time, mem_to_reg, alu_result_in, mem_data_in, wb_data_out);

        // Case 1: Select ALU result (mem_to_reg = 0)
        alu_result_in = 32'hAAAA_BBBB;
        mem_data_in   = 32'h1234_5678;
        mem_to_reg    = 0;
        #10;

        // Case 2: Select Memory data (mem_to_reg = 1)
        mem_to_reg    = 1;
        #10;

        // Case 3: Try new values
        alu_result_in = 32'hDEAD_BEEF;
        mem_data_in   = 32'hCAFEBABE;
        mem_to_reg    = 0;
        #10;

        mem_to_reg    = 1;
        #10;

        // Finish simulation
        $finish;
    end

endmodule
