module alu_control(
    input[1:0] ALUOp,
    input[5:0] funct,
    output reg [3:0] ALUControl
    
);
    always@(*) begin
        casez ({ALUOp, funct})
            
            8'b00_??????: ALUControl = 4'b0010; // add
            8'b01_??????: ALUControl = 4'b0110; // sub
            8'b10_100000: ALUControl = 4'b0010; // add
            8'b10_100010: ALUControl = 4'b0110; // sub
            8'b10_100100: ALUControl = 4'b0000; // and
            8'b10_100101: ALUControl = 4'b0001; // or
            8'b10_101010: ALUControl = 4'b0111; // slt
            default: ALUControl = 4'bxxxx;
            
        endcase
    end
endmodule