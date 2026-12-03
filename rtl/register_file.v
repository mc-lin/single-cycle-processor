module register_file(
    input clk,
    input RegWrite,
    input [4:0] ReadReg1,    // one 5-bit address, not an array
    input [4:0] ReadReg2,    // one 5-bit address
    input [4:0] WriteReg,    // one 5-bit address
    input [31:0] WriteData,  // one 32-bit value
    output [31:0] ReadData1, // one 32-bit value
    output [31:0] ReadData2  // one 32-bit value
);
    reg[31:0] registers [0:31];
    always @(posedge clk) begin
        if (RegWrite && WriteReg != 0) begin
            registers[WriteReg] <= WriteData;
        end
    end
    assign ReadData1 = (ReadReg1==0) ? 0 : registers[ReadReg1];
    assign ReadData2 = (ReadReg2==0) ? 0 : registers[ReadReg2];
endmodule