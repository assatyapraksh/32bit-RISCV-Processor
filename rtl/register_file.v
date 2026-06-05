`timescale 1ns/1ps
module register_file (
    input  wire        clk,
    input  wire        rst,          // synchronous reset (active high)
    input  wire        reg_write,    // write enable
    input  wire [4:0]  rs1, rs2, rd, // addresses
    input  wire [31:0] write_data,   // data to write
    output wire [31:0] read_data1,   // data from rs1
    output wire [31:0] read_data2    // data from rs2
);

    // 32 registers of 32 bits each
    reg [31:0] registers [0:31];
    integer i;

    // Single sequential block: synchronous reset + synchronous write
    always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 32; i = i + 1)
                registers[i] <= 32'b0;
        end else begin
            if (reg_write && (rd != 5'd0))
                registers[rd] <= write_data;
        end
    end

    // Combinational reads (read port returns zero for rs==0)
    assign read_data1 = (rs1 == 5'd0) ? 32'b0 : registers[rs1];
    assign read_data2 = (rs2 == 5'd0) ? 32'b0 : registers[rs2];

endmodule
