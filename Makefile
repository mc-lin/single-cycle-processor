RTL   = $(wildcard rtl/*.v)
BUILD = build

# Full CPU simulation (default). Run from the repo root so $readmemh finds program.hex / data.hex.
cpu: | $(BUILD)
	iverilog -o $(BUILD)/cpu_sim $(RTL) tb/single_cycle_cpu_tb.v
	vvp $(BUILD)/cpu_sim

# Unit tests for individual modules
adder: | $(BUILD)
	iverilog -o $(BUILD)/adder_sim rtl/adder.v tb/adder_tb.v
	vvp $(BUILD)/adder_sim

alu: | $(BUILD)
	iverilog -o $(BUILD)/alu_sim rtl/alu.v tb/alu_tb.v
	vvp $(BUILD)/alu_sim

register_file: | $(BUILD)
	iverilog -o $(BUILD)/register_file_sim rtl/register_file.v tb/register_file_tb.v
	vvp $(BUILD)/register_file_sim

all: adder alu register_file cpu

$(BUILD):
	mkdir -p $(BUILD)

.PHONY: cpu adder alu register_file all clean
clean:
	rm -rf $(BUILD) *.vcd
