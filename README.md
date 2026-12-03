# FPGA-Based-8-Bit-Mini-CPU
# FPGA-Based 8-Bit Mini CPU

FPGA-based 8-bit CPU in VHDL with ALU, register file, and FSM control, built for a digital design lab.

## Overview
This project is an 8-bit CPU built in VHDL and implemented in Quartus. It includes an ALU, registers, and a state machine that controls the operations, and I tested each part with waveform simulations.


## Tools & Hardware
- Language: VHDL
- Software: Quartus Prime (design entry, compilation, waveform simulation)
- Target device: Cyclone II EP2C35 

## Design
| Module | File | What it does |
|---|---|---|
| ALU (general) | `src/ALU.vhd` | 8-bit ALU selected by a one-hot opcode: add, absolute difference, NOT, NAND, NOR, AND, XOR, OR, XNOR. Result is split into two 4-bit outputs (R1, R2) |
| ALU (custom operations) | `src/ALU2.vhd` | A+2, shift/rotate operations, minimum of A and B, XOR, bit reversal of B, (A+B)-4, and others |
| ALU (odd/even check) | `src/ALU3.vhd` | Outputs `1111` ("y") if the student ID value is odd, `0000` ("n") if even |
| FSM | `src/FSM.vhd` | 9-state finite state machine (S0-S8) advanced by `data_in`, with reset |
| Registers | `src/Latch.vhd`, `src/Latch1.vhd` | 8-bit registers with active-low reset |
| Decoder | `src/decod_4_to_16.vhd` | 4-to-16 decoder with enable (one-hot output) |
| Display | `src/sseg.vhd` | Seven-segment display driver with sign indicator |

The modules are connected in the top-level schematic `quartus/LAB6Block_Diagram.bdf`.

![Top-level block diagram](docs/block-diagrams/top-level-block-diagram.png)

## Simulation Results
Inputs for the ALU tests: A = `01000100`, B = `01110100`.

**ALU addition** (opcode 1): A + B = `10111000`, shown as R2 = `1011`, R1 = `1000`.
![ALU addition](docs/waveforms/alu-addition.png)

**ALU NOR** (opcode 16): NOT(A OR B) = `10001011`, shown as R2 = `1000`, R1 = `1011`.
![ALU NOR](docs/waveforms/alu-nor.png)

**ALU2 bit reversal** (opcode 32): the bits of B reversed, `00101110`.
![ALU2 bit reversal](docs/waveforms/alu2-reverse-bits.png)

**ALU2 minimum** (opcode 8): the smaller of A and B.
![ALU2 minimum](docs/waveforms/alu2-minimum.png)

**FSM state transitions**: the state machine stepping through S0-S8 on each clock edge.
![FSM state transitions](docs/waveforms/fsm-state-transitions.png)

**4-to-16 decoder**: one output line active for each 4-bit input.
![4-to-16 decoder](docs/waveforms/decoder-4to16.png)

**8-bit register**: output stays `00000000` until reset releases, then loads the input on the clock edge.
![Register with reset](docs/waveforms/latch-reset-and-load.png)

**ALU3 odd/even check**: result output goes to `1111` ("y").
![ALU3 odd/even check](docs/waveforms/alu3-odd-even-check.png)

## Block Diagrams of Individual Modules
Latch: `docs/block-diagrams/latch-block-diagram.png` | FSM: `docs/block-diagrams/fsm-block-diagram.png` | Decoder: `docs/block-diagrams/decoder-block-diagram.png`

## Repository Structure
- `src/` VHDL source files
- `quartus/` project settings (`.qsf`), top-level schematic (`.bdf`), module symbols (`.bsf`)
- `sim/` Quartus waveform input files (`.vwf`)
- `docs/` block diagrams and simulation screenshots

## What I Learned / My Role
I designed and wrote the VHDL for the CPU’s ALU, FSM controller, registers, 4-to-16 decoder, and seven-segment display driver, then connected them in a top-level block diagram in Quartus. I verified each module with waveform simulations before combining them. This project taught me how to break a digital system into modules, control it with a state machine, and debug timing and logic problems using simulation.

