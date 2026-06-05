`timescale 1ns/1ps
module register_file_tb;

    // DUT signals
    reg clk;
    reg rst;
    reg reg_write;
    reg [4:0] rs1, rs2, rd;
    reg [31:0] write_data;
    wire [31:0] read_data1, read_data2;

    // Instantiate DUT
    register_file uut (
        .clk(clk),
        .rst(rst),
        .reg_write(reg_write),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .write_data(write_data),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    // Clock generation: 10 ns period => 100 MHz
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        // waveform (for GTKWave / XSim)
        $dumpfile("register_file_tb.vcd");
        $dumpvars(0, register_file_tb);

        // Initialize inputs
        rst = 1;
        reg_write = 0;
        rs1 = 5'd0;
        rs2 = 5'd0;
        rd  = 5'd0;
        write_data = 32'hDEADBEEF;

        #20; // allow some cycles
        rst = 0; // release reset

        // Check that register 0 reads 0 after reset.
        rs1 = 5'd0; rs2 = 5'd1; // rs2 points to R1 (should be 0 now)
        #10;
        $display("[%0t] After reset: R0=%h R1=%h", $time, read_data1, read_data2);

        // Write 0x11111111 to R1
        rd = 5'd1; write_data = 32'h11111111; reg_write = 1;
        #10; // one clock edge - write occurs on rising edge
        reg_write = 0;

        // Read back R1 and R0
        rs1 = 5'd1; rs2 = 5'd0;
        #10;
        $display("[%0t] Read back: R1=%h R0=%h", $time, read_data1, read_data2);

        // Write to R0 (should be ignored)
        rd = 5'd0; write_data = 32'hFFFFFFFF; reg_write = 1;
        #10;
        reg_write = 0;

        // Read R0 to confirm still zero
        rs1 = 5'd0; rs2 = 5'd1;
        #10;
        $display("[%0t] After attempted write to R0: R0=%h R1=%h", $time, read_data1, read_data2);

        // Multiple writes: Write R2 and R3 in separate cycles
        rd = 5'd2; write_data = 32'h22222222; reg_write = 1;
        #10; reg_write = 0;
        rd = 5'd3; write_data = 32'h33333333; reg_write = 1;
        #10; reg_write = 0;

        // Read R2 and R3
        rs1 = 5'd2; rs2 = 5'd3;
        #10;
        $display("[%0t] R2=%h R3=%h", $time, read_data1, read_data2);

        // Finish simulation
        #20;
        $display("Testbench finished.");
        $finish;
    end

endmodule

