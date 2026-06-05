`timescale 1ns / 1ps
module tb_booth_multiplier;

    // Signed inputs
    reg signed [31:0] a;
    reg signed [31:0] b;

    // Signed output
    wire signed [63:0] product;

    // Instantiate the Booth multiplier
    booth_multiplier uut (
        .a(a),
        .b(b),
        .product(product)
    );

    initial begin
        // Display header in console
        $display("---------------------------------------------------");
        $display("Time(ns) |        a        |        b        |   product");
        $display("---------------------------------------------------");

        // Test 1: Both positive
        a = 5;  b = 3;
        #10 $display("%8t | %12d | %12d | %12d", $time, a, b, product);

        // Test 2: One negative
        a = -7; b = 4;
        #10 $display("%8t | %12d | %12d | %12d", $time, a, b, product);

        // Test 3: Both negative
        a = -6; b = -2;
        #10 $display("%8t | %12d | %12d | %12d", $time, a, b, product);

        // Test 4: Zero case
        a = 15; b = 0;
        #10 $display("%8t | %12d | %12d | %12d", $time, a, b, product);

        // Test 5: Larger signed numbers
        a = 1234; b = -567;
        #10 $display("%8t | %12d | %12d | %12d", $time, a, b, product);

        // End of simulation
        $display("---------------------------------------------------");
        $finish;
    end

endmodule
