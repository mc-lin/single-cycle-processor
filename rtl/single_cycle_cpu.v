module single_cycle_cpu(
    input clk,
    input reset
);
    wire [31:0] pc_out, pc_plus4, instr, read_data1, read_data2, sign_ext_imm, sign_ext_imm_shift_by2, alu_b, alu_result, mem_read_data, write_back_data, branch_target, next_pc;
    wire [4:0] write_reg_addr;
    wire [3:0] alu_control_sig;
    wire zero, pc_src;
    wire RegDst, ALUSrc, MemtoReg, RegWrite, MemRead, MemWrite, Branch, Jump;
    wire [1:0] ALUOp;

    pc_register pc_reg(.clk(clk), .reset(reset), .next_pc(next_pc), .pc(pc_out));
    instruction_memory imem(.pc(pc_out), .instruction(instr));
    control_unit ctrl(.opcode(instr[31:26]), .RegDst(RegDst), .ALUSrc(ALUSrc), .MemtoReg(MemtoReg), .ALUOp(ALUOp), .RegWrite(RegWrite), .MemRead(MemRead), .MemWrite(MemWrite), .Branch(Branch), .Jump(Jump));
    mux5 mux5(.in0(instr[20:16]), .in1(instr[15:11]), .sel(RegDst), .out(write_reg_addr));
    register_file register_file(.clk(clk), .RegWrite(RegWrite), .ReadReg1(instr[25:21]), .ReadReg2(instr[20:16]), .WriteReg(write_reg_addr), .WriteData(write_back_data), .ReadData1(read_data1), .ReadData2(read_data2));
    mux32 alu_src_mux(.in0(read_data2), .in1(sign_ext_imm), .sel(ALUSrc), .out(alu_b));
    alu alu(.a(read_data1), .b(alu_b), .ALUControl(alu_control_sig), .result(alu_result), .zero(zero));
    alu_control alu_control(.ALUOp(ALUOp), .funct(instr[5:0]), .ALUControl(alu_control_sig));
    data_memory data_memory(.clk(clk), .MemRead(MemRead), .MemWrite(MemWrite), .address(alu_result), .write_data(read_data2), .read_data(mem_read_data));
    mux32 mem_to_reg_mux(.in0(alu_result), .in1(mem_read_data), .sel(MemtoReg), .out(write_back_data));
    sign_extend sign_extend(.in(instr[15:0]), .out(sign_ext_imm));
    shift_left_2 shift_left_2(.in(sign_ext_imm), .out(sign_ext_imm_shift_by2));
    adder pc_adder(.a(pc_out), .b(32'd4), .sum(pc_plus4), .carry());
    adder branch_adder(.a(pc_plus4), .b(sign_ext_imm_shift_by2), .sum(branch_target), .carry());
    and_gate and_gate(.in0(Branch), .in1(zero), .out(pc_src));
    mux32 pc_src_mux(.in0(pc_plus4), .in1(branch_target), .sel(pc_src), .out(next_pc));

endmodule