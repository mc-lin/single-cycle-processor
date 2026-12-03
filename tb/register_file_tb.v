`timescale 1ns/1ps

module register_file_tb;
    reg clk, RegWrite;
    reg [4:0] ReadReg1, ReadReg2, WriteReg;
    reg [31:0] WriteData;
    wire [31:0] ReadData1, ReadData2;
    register_file dut(
        .clk(clk),
        .RegWrite(RegWrite),
        .ReadReg1(ReadReg1),
        .ReadReg2(ReadReg2),
        .WriteReg(WriteReg),
        .WriteData(WriteData),
        .ReadData1(ReadData1),
        .ReadData2(ReadData2)
    );

    initial clk=0;
    always #5 clk = ~clk;
    initial begin
        $dumpfile("register_file.vcd");
        $dumpvars(0, register_file_tb);
        
        ReadReg1=0;
        ReadReg2=1;
        #10;
        RegWrite=1;
        WriteReg=5;
        WriteData=32'hAAAA;
        #10;
        ReadReg1=5;
        ReadReg2=0;      
        #10;
        RegWrite=1;
        WriteReg=0;
        WriteData=32'hFFFF;
        #10;
        ReadReg1=0;
        #10;
        RegWrite=0;
        WriteReg=5;
        WriteData=32'hBBBB;
        #10;
        ReadReg1=5;
        $finish;
    end
endmodule