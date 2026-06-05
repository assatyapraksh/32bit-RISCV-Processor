`timescale 1ns / 1ps

module carry_skip_adder #(
    parameter WIDTH = 32
) (
    input  [WIDTH-1:0] a,
    input  [WIDTH-1:0] b,
    input              cin,
    input              is_sub,
    output [WIDTH-1:0] sum,
    output             cout
);

    wire [WIDTH-1:0] b_adj = b ^ {WIDTH{is_sub}};
    wire [7:0] block_p;
    wire [8:0] c;
    assign c[0] = cin ^ is_sub;

    genvar i;
    generate
        for (i = 0; i < WIDTH/4; i = i + 1) begin : blk
            wire [3:0] p = a[4*i+:4] ^ b_adj[4*i+:4];
            wire [3:0] g = a[4*i+:4] & b_adj[4*i+:4];

            wire c1 = g[0] | (p[0] & c[i]);
            wire c2 = g[1] | (p[1] & c1);
            wire c3 = g[2] | (p[2] & c2);
            wire c4 = g[3] | (p[3] & c3);

            assign sum[4*i+:4] = p ^ {c3,c2,c1,c[i]};
            assign block_p[i] = &p;
            assign c[i+1] = block_p[i] ? c[i] : c4;
        end
    endgenerate

    assign cout = c[WIDTH/4];

endmodule