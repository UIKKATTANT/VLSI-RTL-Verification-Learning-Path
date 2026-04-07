# Week 1: Combinational Logic

## Learning Objectives

By the end of this section you should be able to:
- Implement MUX, decoder, and adder circuits in Verilog
- Choose between `assign` (continuous) and `always @(*)` (procedural combinational) styles
- Write a basic testbench with `$display` / `$monitor`
- Understand the risk of latches from incomplete `always @(*)` assignments

---

## Key Concepts

### 1. Continuous Assignment (`assign`)
Used for simple combinational logic. The right-hand side is re-evaluated whenever any input changes.

```verilog
assign y = (sel) ? a : b;   // 2-to-1 MUX
```

### 2. Procedural Combinational Block (`always @(*)`)
Use for more complex logic (case statements, if-else chains). The sensitivity list `*` is automatic.

```verilog
always @(*) begin
    case (sel)
        2'b00: y = a;
        2'b01: y = b;
        default: y = 'x;   // Prevents latch — always assign y
    endcase
end
```

> **Latch hazard:** If `y` is not assigned in every branch, synthesis infers a latch. Always use a `default` assignment.

### 3. 4-Bit Ripple Carry Adder
A simple full adder cell can be instantiated four times to build a multi-bit adder. See `04_Full_Adder.v` and `SOLUTIONS/Adder_4bit.v`.

---

## Files in This Folder

| File | Description | Synthesizable |
|------|-------------|---------------|
| `01_Mux_2to1.v` | 2-to-1 MUX using assign and always | Yes |
| `02_Mux_4to1.v` | Parameterized 4-to-1 MUX | Yes |
| `03_Decoder_3to8.v` | 3-to-8 decoder with enable | Yes |
| `04_Full_Adder.v` | 1-bit full adder | Yes |
| `tb_Full_Adder.v` | Testbench for full adder | No (sim only) |
| `EXERCISES.md` | Practice problems | — |
| `SOLUTIONS/` | Reference solutions | — |

---

## How to Run

```bash
# Full Adder simulation
iverilog -o sim tb_Full_Adder.v 04_Full_Adder.v && vvp sim

# 2-to-1 Mux self-test
iverilog -o sim 01_Mux_2to1.v && vvp sim

# 4-to-1 Mux self-test
iverilog -o sim 02_Mux_4to1.v && vvp sim

# Decoder self-test
iverilog -o sim 03_Decoder_3to8.v && vvp sim
```
