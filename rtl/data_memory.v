//=====================================================
// data_memory.v - Data Memory for MEM Stage
//=====================================================
module data_memory (
    input wire clk,
    input wire mem_read,
    input wire mem_write,
    input wire [31:0] addr,        // memory address
    input wire [31:0] write_data,  // data to be written
    output reg [31:0] read_data    // data read from memory
);

    // Simulated memory - 256 words (32-bit each)
    reg [31:0] memory [0:255];

    // Memory write (on clock edge)
    always @(posedge clk) begin
        if (mem_write)
            memory[addr[7:0]] <= write_data;
    end

    // Memory read (combinational)
    always @(*) begin
        if (mem_read)
            read_data = memory[addr[7:0]];
        else
            read_data = 32'b0;
    end
endmodule

