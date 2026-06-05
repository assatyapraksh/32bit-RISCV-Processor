`timescale 1ns/1ps
module tb_alu_dual;

  reg  [31:0] op_a, op_b;
  reg   [3:0] alu_ctrl;
  wire [31:0] result;
  wire        zero;

  // ONLY OPTIMIZED ALU (Carry-Skip + Booth)
  alu #(.BASELINE(0)) dut (
      .op_a(op_a),
      .op_b(op_b),
      .alu_ctrl(alu_ctrl),
      .result(result),
      .zero(zero)
  );

  // Clock
  reg clk = 0;
  always #5 clk = ~clk;

  initial begin
    $display("\n=== 10 ALU OPERATIONS - OPTIMIZED ALU (Carry-Skip + Booth) ===\n");
    $display("Time   | Op# | A     | B     | Ctrl | Operation   | Result   | Zero");
    $display("-------+-----+-------+-------+------+------+-------------+----------+------");

    // ========= 10 TEST CASES =========
    op_a = 32'd45; op_b = 32'd27;
    alu_ctrl = 4'b0000; #20; $display("%0t | 1  | %0d | %0d | %b | ADD      | %0d     | %b", $time, op_a, op_b, alu_ctrl, result, zero); // 72
    alu_ctrl = 4'b0001; #20; $display("%0t | 2  | %0d | %0d | %b | SUB      | %0d     | %b", $time, op_a, op_b, alu_ctrl, result, zero); // 18
    alu_ctrl = 4'b0010; #20; $display("%0t | 3  | %0d | %0d | %b | AND      | %0d     | %b", $time, op_a, op_b, alu_ctrl, result, zero); // 9
    alu_ctrl = 4'b0011; #20; $display("%0t | 4  | %0d | %0d | %b | OR       | %0d     | %b", $time, op_a, op_b, alu_ctrl, result, zero); // 63
    alu_ctrl = 4'b0100; #20; $display("%0t | 5  | %0d | %0d | %b | XOR      | %0d     | %b", $time, op_a, op_b, alu_ctrl, result, zero); // 54
    alu_ctrl = 4'b0101; #20; $display("%0t | 6  | %0d | %0d | %b | MUL      | %0d    | %b", $time, op_a, op_b, alu_ctrl, result, zero); // 1215

    op_a = 32'd100; op_b = 32'd35;
    alu_ctrl = 4'b0000; #20; $display("%0t | 7  | %0d | %0d | %b | ADD      | %0d    | %b", $time, op_a, op_b, alu_ctrl, result, zero); // 135alu_ctrl =  = 4'b0000; #20; $display("%0t | 7  | %0d | %0d | %b | ADD      | %0d    | %b", $time, op_a, op_b, alu_ctrl, result, zero); // 135
    alu_ctrl  = 4'b1000; #20; $display("%0t | 8  | %0d | %0d | %b | SLT      | %0d      | %b", $time, op_a, op_b, alu_ctrl, result, zero); // 0
    alu_ctrl  = 4'b0110; #20; $display("%0t | 9  | %0d | %0d | %b | SLL(3)   | %0d | %b", $time, op_a, op_b[4:0], alu_ctrl, result, zero);
    alu_ctrl  = 4'b0101; #20; $display("%0t | 10 | %0d | %0d | %b | MUL      | %0d   | %b", $time, op_a, op_b, alu_ctrl, result, zero); // 3500

    #50 $display("\n=== ALL 10 OPERATIONS COMPLETED SUCCESSFULLY ===\n");
    $finish;
  end

  initial begin
    $dumpfile("alu_10_ops.vcd");
    $dumpvars(0, tb_alu_dual);
  end

endmodule