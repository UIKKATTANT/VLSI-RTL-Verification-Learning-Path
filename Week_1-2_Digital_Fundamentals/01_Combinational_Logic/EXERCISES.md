# Combinational Logic — Exercises

## Exercise 1 (Easy): 8-to-1 Multiplexer
Implement an 8-to-1 MUX using a `case` statement.
- Ports: `input [7:0] in`, `input [2:0] sel`, `output reg out`
- **Hint:** Use `case (sel)` with 8 branches.
- **Extension:** Make the data width parameterized (WIDTH parameter).

---

## Exercise 2 (Easy): Priority Encoder
Design a 4-to-2 priority encoder.
- Inputs: `in[3:0]` — active high, highest index has highest priority
- Outputs: `out[1:0]` (encoded position), `valid` (1 if any input is high)
- **Hint:** Use `if-else if` from MSB to LSB in an `always @(*)` block.

---

## Exercise 3 (Medium): 4-Bit Ripple Carry Adder
Build a 4-bit ripple carry adder by instantiating four `full_adder` modules.
- Ports: `input [3:0] a, b`, `input cin`, `output [3:0] sum`, `output cout`
- **Hint:** Wire carry out of stage N to carry in of stage N+1.
- See `SOLUTIONS/Adder_4bit.v` after attempting.

---

## Exercise 4 (Medium): 4-Bit Subtractor
Implement a 4-bit subtractor using the `full_adder` module.
- Recall: `A - B = A + (~B) + 1` (two's complement)
- **Hint:** Invert `b` bits and set `cin = 1`.
- See `SOLUTIONS/Subtractor_4bit.v` after attempting.

---

## Exercise 5 (Hard): 8-Bit ALU
Design an 8-bit ALU with the following operations selected by a 3-bit `op` input:

| op | Operation |
|----|-----------|
| 000 | ADD |
| 001 | SUB |
| 010 | AND |
| 011 | OR |
| 100 | XOR |
| 101 | NOT A |
| 110 | Shift left A by 1 |
| 111 | Shift right A by 1 |

- Ports: `input [7:0] a, b`, `input [2:0] op`, `output reg [7:0] result`, `output zero`
- `zero` should be high when `result == 0`.
- **Hint:** Use a `case (op)` statement inside `always @(*)`.
- See `SOLUTIONS/ALU_8bit.v` after attempting.

---

## Bonus Challenge
Modify your ALU to add a `carry_out` output for ADD and SUB operations.
