`timescale 1ns / 1ps

module tb_top_risc_core;

    // Clock and reset
    reg clk;
    reg rst;

    // Instantiate the top module
    top_risc_core uut (
        .clk(clk),
        .rst(rst)
    );

    // Clock generation (10 MHz → 100 ns period)
    initial begin
        clk = 0;
        forever #50 clk = ~clk;
    end

    // Reset pulse
    initial begin
        rst = 1;
        #100;
        rst = 0;
    end

    // Simulation run time
    initial begin
        // Run simulation for 2000 ns total
        #2000;
        $finish;
    end

    // Optional: waveform dump for ModelSim / Vivado
    initial begin
        $dumpfile("tb_top_risc_core.vcd");
        $dumpvars(0, tb_top_risc_core);
    end

endmodule

