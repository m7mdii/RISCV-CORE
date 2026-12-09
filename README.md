# RISC-V Core (RV32I RTL Modules)

![RTL Simulation](https://github.com/m7mdii/RISCV-CORE/actions/workflows/sim.yml/badge.svg)

Hardware design modules and automated testbenches for a 32-bit RISC-V processor core written in Verilog, with continuous simulation via GitHub Actions and Icarus Verilog (`iverilog`).

## Modules
- `src/alu.v`: 32-bit Arithmetic Logic Unit (`ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLT`, and `zero` flag).
- `src/regfile.v`: 32x32-bit register file with hardwired zero register (`x0 = 0`).

## Testbenches & CI
- `tb/tb_alu.v`: Directed tests verifying ALU arithmetic, logic, comparison, and zero output.
- `tb/tb_regfile.v`: Clocked write/read verification and `x0` immutability check.
- `.github/workflows/sim.yml`: Automated compilation and simulation pipeline on every push and pull request.
