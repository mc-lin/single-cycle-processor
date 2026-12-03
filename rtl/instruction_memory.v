module instruction_memory(
    input [31:0] pc,
    output [31:0] instruction
);
    reg [31:0] memory [0:63];
    initial $readmemh("program.hex", memory);
    assign instruction = memory[pc>>2];
endmodule