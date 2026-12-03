`timescale 1ns/1ps

module alu_tb;
    reg [31:0] a, b;
    reg [3:0] ALUControl;
    wire [31:0] result;
    wire zero;
    alu dut(
        .a(a),
        .b(b),
        .ALUControl(ALUControl),
        .result(result),
        .zero(zero)
    );
    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, alu_tb);
        a = 32'd10; b = 32'd3; ALUControl=4'b0010;
        #10;  // wait 10 time units so the waveform shows a visible step

        // test case 2
        ALUControl=4'b0110;
        #10;

        // test case 3
        b = 32'd10; ALUControl=4'b0110;

        #10;

        // case 4
        a=32'hF0F0F0F0; b=32'h0F0F0F0F; ALUControl=4'b0000;

        #10;

        // case 5
        ALUControl=4'b0001;
        #10;

        // case 6 
        a=32'd3; b=32'd10; ALUControl=4'b0111;
        #10;

        // case 7
        a=32'h80000000; b=32'h00000001; ALUControl=4'b0111;
        #10;
        $finish;
    end
endmodule