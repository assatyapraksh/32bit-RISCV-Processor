//===========================================================
// Testbench for risc_mode_test
//===========================================================
module tb_risc_mode_test;
    reg clk, rst, mode;
    reg [1:0] opcode;
    reg [31:0] in1, in2;
    wire [31:0] result;

    // Instantiate DUT
    risc_mode_test uut (
        .clk(clk),
        .rst(rst),
        .mode(mode),
        .opcode(opcode),
        .in1(in1),
        .in2(in2),
        .result(result)
    );

    // Clock generation (10 MHz → 100 ns period)
    always #50 clk = ~clk;

    initial begin
        // Initial setup
        clk = 0;
        rst = 1;
        mode = 0;
        opcode = 2'b00;
        in1 = 0;
        in2 = 0;

        #100 rst = 0;

        // ADD: 5 + 1 = 6
        mode = 1; opcode = 2'b01; in1 = 5; in2 = 1; #200;

        // SUB: 5 - 10 = -5
        opcode = 2'b10; in1 = 5; in2 = 10; #200;

        // MUL: 11 * 10 = 110
        opcode = 2'b11; in1 = 11; in2 = 10; #200;

        #100 $finish;
    end
endmodule
