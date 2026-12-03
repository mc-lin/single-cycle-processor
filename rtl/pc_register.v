module pc_register(
    input clk,
    input [31:0] next_pc,
    input reset,
    output reg [31:0] pc
);

    always@(posedge clk) begin
        if (reset)
            pc<=0;
        else
            pc <=next_pc;
    end
endmodule