`timescale 1ns/1ps
module tb_carry_skip_adder;

    reg  [31:0] a, b;
    reg         sub;
    wire [31:0] sum;
    wire        cout;

    carry_skip_adder uut (
        .a(a),
        .b(b),
        .sub(sub),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        // Addition tests
        sub = 0;
        a = 32'd10; b = 32'd5; #10;   // 10 + 5 = 15
        a = 32'd255; b = 32'd1; #10;  // carry to next block
        a = 32'd1000; b = 32'd2345; #10;

        // Subtraction tests
        sub = 1;
        a = 32'd50; b = 32'd20; #10;  // 30
        a = 32'd20; b = 32'd50; #10;  // negative (two's complement)
        a = 32'hFFFFFFFF; b = 32'd1; #10; // -1 - 1 = -2

        $stop;
    end
endmodule
