`timescale 1ns/1ps
module tb_cpu;
  reg clk, rst;
  wire [7:0] led;

  // Instantiate FULL CPU (OPTIMIZED MODE)
  top_risc_core_opt dut (
      .clk(clk),
      .rst(rst),
      .led(led),
      .pc_out(),      // will be connected internally
      .instr_data()   // will be connected internally
  );

  // Clock
  always #5 clk = ~clk;

  // Reset + Run
  initial begin
    clk = 0; rst = 1;
    #20 rst = 0;
    #500 $finish;
  end

  // Waveform
  initial begin
    $dumpfile("cpu_full_wave.vcd");
    $dumpvars(0, tb_cpu);
  end

  // Print PC and Instruction
  always @(posedge clk) begin
    if (!rst) begin
      $display("PC=%h | Instr=%h | LED=%d",
               dut.pc_out,        // Now valid!
               dut.instr_data,    // Now valid!
               led);
    end
  end
endmodule