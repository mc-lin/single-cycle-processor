module alu(
    input [31:0] a,
    input [31:0] b,
    input [3:0] ALUControl,
    output reg [31:0] result,
    output zero
);
    always @(*) begin
        case (ALUControl)
            4'b0010: result = a+b; // add
            4'b0110: result = a-b; // sub
            4'b0000: result = a&b; // and
            4'b0001: result = a|b; // or
            4'b0111: result = ( $signed(a) < $signed(b) ) ? 1 : 0; // slt
            default: result = 32'bx;
        endcase
    end
    assign zero = (result==32'b0);
endmodule