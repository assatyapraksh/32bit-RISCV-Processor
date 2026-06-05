//=====================================================
// tb_data_memory.v - Testbench for data_memory
//=====================================================
`timescale 1ns / 1ps

module tb_data_memory;

    // Testbench signals
    reg clk;
    reg mem_read;
    reg mem_write;
    reg [31:0] addr;
    reg [31:0] write_data;
    wire [31:0] read_data;

    // Instantiate the DUT (Device Under Test)
    data_memory uut (
        .clk(clk),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .addr(addr),
        .write_data(write_data),
        .read_data(read_data)
    );

    // Clock generation - 10ns period
    always #5 clk = ~clk;

    // Test procedure
    initial begin
        // Initialize signals
        clk = 0;
        mem_read = 0;
        mem_write = 0;
        addr = 0;
        write_data = 0;

        // Write operation 1
        #10 addr = 8'h10; write_data = 32'hAABBCCDD; mem_write = 1;
        #10 mem_write = 0;

        // Write operation 2
        #10 addr = 8'h20; write_data = 32'h12345678; mem_write = 1;
        #10 mem_write = 0;

        // Read operation 1
        #10 addr = 8'h10; mem_read = 1;
        #10 mem_read = 0;

        // Read operation 2
        #10 addr = 8'h20; mem_read = 1;
        #10 mem_read = 0;

        // End simulation
        #20 $stop;
    end

endmodule
