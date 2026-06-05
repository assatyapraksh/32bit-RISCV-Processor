module ripple_adder32 (
  input  [31:0] a,
  input  [31:0] b,
  input         cin,
  output [31:0] sum,
  output        cout
);
  wire [31:0] g,p;    // generate/propagate (optional)
  wire [31:0] c;
  assign c[0] = cin;

  genvar i;
  generate
    for (i=0;i<32;i=i+1) begin : fa
      // 1-bit full adder
      assign {c[i+1], sum[i]} = a[i] + b[i] + c[i];
    end
  endgenerate

  assign cout = c[32];
endmodule
