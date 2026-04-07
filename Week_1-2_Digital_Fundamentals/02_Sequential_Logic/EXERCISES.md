# Sequential Logic — Exercises

## Exercise 1 (Easy): Toggle Flip-Flop (T Flip-Flop)
Implement a T flip-flop using a D flip-flop.
- Ports: `input clk, rst, t`, `output reg q`
- When `t=1`, output toggles on each clock edge.
- When `t=0`, output holds its value.
- **Hint:** `q_next = t ? ~q : q`

---

## Exercise 2 (Easy): Down Counter
Modify the 8-bit counter to count downward.
- Ports: `input clk, rst, en`, `output reg [7:0] count`
- When reset, count loads `8'hFF`.
- Count decrements by 1 when `en=1`.

---

## Exercise 3 (Medium): Up/Down Counter
Extend the 8-bit counter to support both count directions.
- Additional port: `input dir` — 1=up, 0=down
- **Hint:** `count <= dir ? count+1 : count-1`

---

## Exercise 4 (Medium): Synchronous FIFO (concept only — no storage)
Design a 4-entry register file:
- Ports: `input clk, wr_en, rd_en`, `input [7:0] data_in`, `output reg [7:0] data_out`
- Use 4 registers internally; wrap write/read pointers using modulo 4.
- **Hint:** Keep a `wr_ptr` and `rd_ptr` counter, both 2-bit.

---

## Exercise 5 (Hard): Synchronous Load Register File
Design a 4 x 8-bit register file:
- Ports: `input clk`, `input [1:0] wr_addr, rd_addr`, `input [7:0] wr_data`, `input wr_en`, `output [7:0] rd_data`
- Supports simultaneous read and write (write-first behavior on same address).
- **Hint:** Declare `reg [7:0] mem [0:3]` and use an always block with `if (wr_en)`.
