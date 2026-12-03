# Single-Cycle MIPS Processor (Verilog)

A practice implementation of the classic single-cycle MIPS datapath (Patterson & Hennessy style), written in Verilog and simulated with Icarus Verilog.

## Supported instructions

| Type   | Instructions                  |
|--------|-------------------------------|
| R-type | `add`, `sub`, `and`, `or`, `slt` |
| I-type | `lw`, `sw`, `beq`             |

## Project layout

```
.
├── rtl/                      # Design (synthesizable modules)
│   ├── single_cycle_cpu.v    # Top-level datapath, wires everything together
│   ├── control_unit.v        # Main control (opcode -> control signals)
│   ├── alu_control.v         # ALUOp + funct -> ALU operation
│   ├── alu.v                 # add / sub / and / or / slt, zero flag
│   ├── register_file.v       # 32 x 32-bit registers, $zero hardwired to 0
│   ├── pc_register.v         # Program counter with synchronous reset
│   ├── instruction_memory.v  # 64-word ROM, loaded from program.hex
│   ├── data_memory.v         # 64-word RAM, loaded from data.hex
│   ├── adder.v               # 32-bit adder (PC+4, branch target)
│   ├── sign_extend.v         # 16 -> 32-bit sign extension
│   ├── shift_left_2.v        # Branch offset << 2
│   ├── mux32.v / mux5.v      # 2:1 multiplexers (32-bit / 5-bit)
│   └── and_gate.v            # Branch & Zero -> PCSrc
├── tb/                       # Testbenches
│   ├── single_cycle_cpu_tb.v
│   ├── alu_tb.v
│   ├── adder_tb.v
│   └── register_file_tb.v
├── program.hex               # Instruction memory image
├── data.hex                  # Initial data memory image
└── Makefile
```

## Running

Requires [Icarus Verilog](https://steveicarus.github.io/iverilog/) (`brew install icarus-verilog`). Optionally use GTKWave to view waveforms.

```sh
make            # build & run the full CPU simulation -> cpu.vcd
make alu        # unit test the ALU               -> alu.vcd
make adder      # unit test the adder             -> adder.vcd
make register_file
make all        # run everything
make clean
```

Open a waveform with `gtkwave cpu.vcd`.

## Test program (`program.hex`)

`data.hex` initializes `mem[0] = 5`, `mem[4] = 3`.

| PC   | Hex        | Assembly                 | Result            |
|------|------------|--------------------------|-------------------|
| 0x00 | `8C080000` | `lw  $t0, 0($zero)`      | `$t0 = 5`         |
| 0x04 | `8C090004` | `lw  $t1, 4($zero)`      | `$t1 = 3`         |
| 0x08 | `01095020` | `add $t2, $t0, $t1`      | `$t2 = 8`         |
| 0x0C | `01095822` | `sub $t3, $t0, $t1`      | `$t3 = 2`         |
| 0x10 | `AC0A0008` | `sw  $t2, 8($zero)`      | `mem[8] = 8`      |
| 0x14 | `11080001` | `beq $t0, $t0, +1`       | taken, skip next  |
| 0x18 | `00006020` | `add $t4, $zero, $zero`  | **skipped**       |
| 0x1C | `01096824` | `and $t5, $t0, $t1`      | `$t5 = 1`         |

All of the above results were verified in simulation.

## Possible next steps

- Implement `j` (the `Jump` control signal exists but is not yet wired into the PC logic)
- Add `addi`, `bne`, `nor`, etc.
- Add self-checking assertions to the testbenches
