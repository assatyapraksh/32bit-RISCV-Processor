
module binary_multiplier32 (
  input  [31:0] a,     // multiplicand
  input  [31:0] b,     // multiplier
  output [63:0] prod
);
  integer i;
  reg [63:0] acc;
  always @* begin
    acc = 64'd0;
    for (i=0;i<32;i=i+1) begin
      if (b[i]) acc = acc + ({32'd0,a} << i);
    end
  end
  assign prod = acc;
endmodule
