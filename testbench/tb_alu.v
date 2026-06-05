`timescale 1ns / 1ps
module tb_alu;

    // Inputs
    reg  [31:0] a;
    reg  [31:0] b;
    reg  [3:0]  alu_control;

    // Outputs
    wire [31:0] alu_result;
    wire zero_flag;

    // Instantiate ALU
    alu uut (
        .a(a),
        .b(b),
        .alu_control(alu_control),
        .alu_result(alu_result),
        .zero_flag(zero_flag)
    );

    initial begin
        // Display header
        $display("--------------------------------------------------------------");
        $display("Time(ns) | alu_control |     a     |     b     |  Result  | Zero");
        $display("--------------------------------------------------------------");

        // Test 1: ADD
        a = 10; b = 5; alu_control = 4'b0000;
        #10 $display("%8t |    %b   | %8d | %8d | %8d | %b", $time, alu_control, a, b, alu_result, zero_flag);

        // Test 2: SUB
        a = 10; b = 5; alu_control = 4'b0001;
        #10 $display("%8t |    %b   | %8d | %8d | %8d | %b", $time, alu_control, a, b, alu_result, zero_flag);

        // Test 3: AND
        a = 8'hF0; b = 8'h0F; alu_control = 4'b0010;
        #10 $display("%8t |    %b   | %8h | %8h | %8h | %b", $time, alu_control, a, b, alu_result, zero_flag);

        // Test 4: OR
        a = 8'hF0; b = 8'h0F; alu_control = 4'b0011;
        #10 $display("%8t |    %b   | %8h | %8h | %8h | %b", $time, alu_control, a, b, alu_result, zero_flag);

        // Test 5: XOR
        a = 8'hAA; b = 8'h55; alu_control = 4'b0100;
        #10 $display("%8t |    %b   | %8h | %8h | %8h | %b", $time, alu_control, a, b, alu_result, zero_flag);

        // Test 6: MUL
        a = 7; b = -3; alu_control = 4'b0101;
        #10 $display("%8t |    %b   | %8d | %8d | %8d | %b", $time, alu_control, a, b, alu_result, zero_flag);

        // Test 7: Zero flag test
        a = 5; b = 5; alu_control = 4'b0001;  // subtraction → 0
        #10 $display("%8t |    %b   | %8d | %8d | %8d | %b", $time, alu_control, a, b, alu_result, zero_flag);

        $display("--------------------------------------------------------------");
        $finish;
    end

endmodule
