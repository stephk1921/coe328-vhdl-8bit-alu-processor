# COE328 — 8-bit ALU Processor in VHDL (DE2 / Cyclone II)

Labs from the COE328 Digital Systems course. The main project is **Lab 6**: a simple 8-bit processor (ALU + control unit) written in VHDL and wired together in a Quartus II block diagram. **Lab 3** is included because Lab 6 reuses its seven-segment display drivers. It targets the Altera DE2 board (Cyclone II **EP2C35F672C6**) and shows its results on the seven-segment displays.

## Architecture

```
 A[7:0] ──► latchA ──┐
                     ├──► ALU core ──► R1 (low nibble)  ──► seg7 ──► HEX
 B[7:0] ──► latchB ──┘       ▲    └──► R2 (high nibble) ──► seg7 ──► HEX
                             │    └──► Neg              ──► negativeSeg7
  clk/data_in ──► FSM ───────┤ student_id[3:0]
                   └─ state ─► 4:16 decoder ──► OP[0:15] (one-hot opcode)
```

| Component | File | Purpose |
|---|---|---|
| `latchA`, `latchB` | `COE328-Lab6/GPU dev/latchA.vhd`, `latchB.vhd` | 8-bit registers for operands A and B, async active-low reset |
| `FSM` | `GPU dev/FSM.vhd` | 9-state Moore machine (s0–s8). Advances on the clock while `data_in = 1`; outputs the current state and one student-ID digit per state |
| `FourxSixteen` | `GPU dev/FourxSixteen.vhd` | 4-to-16 decoder with enable; turns the FSM state into a one-hot opcode |
| `ALUcore` / `ALUcoreB` / `ALUcoreC` | `GPU dev/ALUcore*.vhd` | The three ALU variants (see below). Compute on the falling clock edge |
| `seg7`, `R2seg7` | Lab 3 `seg7.vhd`, `GPU/R2seg7.vhd` | Hex (0–F) seven-segment decoders for the result nibbles |
| `negativeSeg7` | Lab 3 `negativeSeg7.vhd` | Lights the minus sign when the result is negative |
| `Y_Nseg7` / `ssegYN` | `GPU/Y_Nseg7.vhd`, `GPU dev/ssegYN.vhd` | Shows `y` / `n` for Part C |
| `twoToFour` | `GPU dev/twoToFour.vhd` | 2-to-4 decoder (helper) |

## ALU operations

The opcode is one-hot: state *k* of the FSM selects operation *k*.

| State | Part A (`ALUcore`) | Part B (`ALUcoreB`) | Part C (`ALUcoreC`) |
|---|---|---|---|
| s0 | A + B | A + B | |
| s1 | A − B (sets `Neg`) | A − B (sets `Neg`) | |
| s2 | NOT A | high nibble of A + low nibble of B | Every state: `y` if either digit of B is less than the current student-ID digit, otherwise `n` |
| s3 | A NAND B | A NAND B | |
| s4 | A NOR B | A NOR B | |
| s5 | A AND B | reverse the bit order of A | |
| s6 | A XOR B | A XOR B | |
| s7 | A OR B | A OR B | |
| s8 | A XNOR B | NOT B | |

## Repository layout

- `COE328-Lab6/GPU/` — top-level Quartus project (`GPU.qpf`, top entity `GPU` in `GPU.bdf`) plus its waveform files.
- `COE328-Lab6/GPU dev/` — development project (`COE328-Lab6.qpf`) holding the VHDL source for every component and the per-component waveform testbenches (`*.vwf`).
- `COE328-Lab3/` — Lab 3: K-map logic function (`lab3_vhdl_c.vhd`) and, in `Lab3_Martin_send/Lab3/`, the add/subtract unit (`ASU.vhd`) and the `seg7` / `negativeSeg7` display drivers that Lab 6 uses.

## Building

1. Open `COE328-Lab6/GPU/GPU.qpf` in **Quartus II 13.0 SP1** (the last version that supports Cyclone II).
2. Run **Processing → Start Compilation**.
3. Program the DE2 board with `output_files/GPU.sof` using the Programmer (JTAG).

Simulate any component by opening its `.vwf` file in the Quartus University Program waveform simulator.

> **Note:** both Lab 6 projects read `seg7.vhd` and `negativeSeg7.vhd` from `COE328-Lab3/Lab3_Martin_send/Lab3/` by relative path, so keep the folder structure as it is.

Build outputs (`db/`, `incremental_db/`, `output_files/`, `simulation/`, reports, `.sof`/`.pof`) are not committed; see `.gitignore`.
