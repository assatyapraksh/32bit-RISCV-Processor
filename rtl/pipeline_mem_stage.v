//=====================================================
// pipeline_mem_stage.v - Pipeline Memory Stage
//=====================================================
module pipeline_mem_stage (
    input  wire        clk,
    input  wire        mem_read,
    input  wire        mem_write,
    input  wire [31:0] alu_result,    // address from EX stage
    input  wire [31:0] write_data,    // register value to write (store)
    output wire [31:0] mem_read_data, // data read from memory
    output wire [31:0] alu_result_out // pass-through to WB
);

    // Instantiate data memory
    data_memory data_mem_inst (
        .clk(clk),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .addr(alu_result),
        .write_data(write_data),
        .read_data(mem_read_data)
    );

    // Forward ALU result to next stage (for WB)
    assign alu_result_out = alu_result;

endmodule
