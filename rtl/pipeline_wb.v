//=====================================================
// pipeline_wb.v - Write-Back Stage
//=====================================================
module pipeline_wb (
    input  wire [31:0] alu_result_in,
    input  wire [31:0] mem_data_in,
    input  wire        mem_to_reg,
    output wire [31:0] wb_data_out
);

    // If mem_to_reg = 1 → take data from memory
    // Else → take ALU result
    assign wb_data_out = (mem_to_reg) ? mem_data_in : alu_result_in;

endmodule
