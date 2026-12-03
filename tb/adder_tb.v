`timescale 1ns/1ps

module adder_tb;
    reg [31:0] a, b;
    wire [31:0] sum;
    wire carry;
    adder dut(
        .a(a),
        .b(b),
        .sum(sum),
        .carry(carry)
    );
    initial begin
        $dumpfile("adder.vcd");
        $dumpvars(0, adder_tb);
        a = 32'd10; b = 32'd20;
        #10;  // wait 10 time units so the waveform shows a visible step

        // test case 2
        a = 32'h80000000; b = 32'h80000000;
        #10;

        // test case 3
        a = 32'hFFFFFFFF; b = 32'hFFFFFFFF;
        #10;

        $finish;
    end
endmodule