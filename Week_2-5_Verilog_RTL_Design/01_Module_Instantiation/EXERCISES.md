# Module Instantiation — Exercises

## Exercise 1 (Easy): Instantiate a 4-bit Adder
Using the `full_adder` module from `Week_1-2_Digital_Fundamentals/01_Combinational_Logic/04_Full_Adder.v`:
- Create a 4-bit ripple carry adder by instantiating four `full_adder` instances.
- Use **named port mapping**.
- Write a small testbench to verify 3 + 5 = 8, and 15 + 1 = 16 (overflow).

---

## Exercise 2 (Easy): Parameter Override
Create a parameterized counter module with a WIDTH parameter.
- Instantiate it twice: once as a 4-bit counter, once as 8-bit.
- Verify they count independently.

---

## Exercise 3 (Medium): 8-bit ALU from Blocks
Build an 8-bit ALU by instantiating:
- An 8-bit adder (from `06_Generate_Blocks.v` or write your own)
- An AND block, OR block, XOR block (use `assign`)
- A MUX to select the output based on `op[1:0]`

---

## Exercise 4 (Medium): Generate-based MUX Tree
Use `generate-for` to build a log2(N) MUX tree:
- Instantiate `N/2` 2-to-1 MUXes at level 1, `N/4` at level 2, etc.
- Start with N = 8.
- **Hint:** Use a 2D wire array `wire [W-1:0] level[N-1:0]`.

---

## Exercise 5 (Hard): Hierarchical UART Transmitter
Build a UART transmitter module by composing:
- A baud rate generator (counter that produces a tick every N cycles)
- A shift register (from `02_Sequential_Logic/04_Shift_Register.v`)
- A state machine (IDLE -> START -> DATA -> STOP)

All three as separate modules, instantiated in a top-level `uart_tx` module.
