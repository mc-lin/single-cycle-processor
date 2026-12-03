module data_memory(
    input clk,
    input MemRead,
    input MemWrite,
    input [31:0] address,
    input [31:0] write_data,
    output [31:0] read_data
);
    reg [31:0] memory [0:63];
    initial $readmemh("data.hex", memory);
    always@(posedge clk) begin
        if(MemWrite) begin
            memory[address>>2]<=write_data;
        end
    end
    assign read_data=memory[address>>2];
endmodule