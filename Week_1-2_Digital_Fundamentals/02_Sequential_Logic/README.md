# Week 1: Sequential Logic

## Learning Objectives

- Understand the difference between latches and flip-flops
- Implement D flip-flop with synchronous and asynchronous reset
- Build an 8-bit counter with enable and reset
- Implement a parameterized shift register

---

## Key Concepts

### Latch vs. Flip-Flop

| | Latch | Flip-Flop |
|--|-------|-----------|
| Trigger | Level sensitive | Edge sensitive |
| Clock | Not required | Required |
| Use in RTL | Avoid (accidental inference) | Standard element |

> **Synthesis rule:** Never use SR latches in production RTL. Use D flip-flops.

### Synchronous vs. Asynchronous Reset

```verilog
// Synchronous reset — reset checked only at clock edge
always @(posedge clk) begin
    if (rst) q <= 0;
    else     q <= d;
end

// Asynchronous reset — reset takes effect immediately
always @(posedge clk or posedge rst) begin
    if (rst) q <= 0;
    else     q <= d;
end
```

**Best practice:** For FPGA, use synchronous reset. For ASIC, asynchronous reset with synchronous de-assertion is common.

### Non-Blocking Assignment (`<=`)

Always use `<=` in `always @(posedge clk)` blocks to model registered behaviour correctly and avoid race conditions.

---

## Files in This Folder

| File | Description | Synthesizable |
|------|-------------|---------------|
| `01_SR_Latch.v` | SR latch (behavioral) with usage note | Yes (but avoid) |
| `02_D_Flipflop.v` | D flip-flop with sync and async reset variants | Yes |
| `03_Counter_8bit.v` | 8-bit up counter with enable and reset | Yes |
| `04_Shift_Register.v` | Parameterized SISO/SIPO/PISO shift register | Yes |
| `tb_Counter.v` | Testbench for 8-bit counter | No (sim only) |
| `EXERCISES.md` | Practice problems | — |
| `SOLUTIONS/` | Reference solutions | — |

---

## How to Run

```bash
# Counter testbench
iverilog -o sim tb_Counter.v 03_Counter_8bit.v && vvp sim

# D Flip-Flop self-test
iverilog -o sim 02_D_Flipflop.v && vvp sim

# SR Latch self-test
iverilog -o sim 01_SR_Latch.v && vvp sim
```
