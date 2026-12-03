`timescale 1ns/1ps
module cpu_tb;
    reg clk, reset;
    single_cycle_cpu dut(.clk(clk), .reset(reset));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("cpu.vcd");
        $dumpvars(0, cpu_tb);
        reset = 1;
        #10;
        reset = 0;
        #200;
        $finish;
    end
endmodule