# FSM Design — Exercises

## Exercise 1 (Easy): Parking Gate Controller
Design an FSM for a parking gate:
- States: CLOSED, OPENING, OPEN, CLOSING
- Transitions: trigger sensor opens gate; after 5 seconds, gate closes.
- Outputs: `gate_open`, `gate_closed` signals.
- **Hint:** Use a 3-bit counter as a simple timer.

---

## Exercise 2 (Medium): Vending Machine
Design a vending machine FSM:
- Accepts coins of 5 and 10 cents.
- Item costs 15 cents.
- States: IDLE, GOT5, GOT10, GOT15, DISPENSE
- Output: `dispense` signal when total >= 15 cents.
- **Extension:** Add change output.

---

## Exercise 3 (Medium): String Detector "1001"
Design a Moore FSM to detect the sequence "1001" (overlapping).
- Inputs: `clk, rst, in`
- Output: `det` — goes high for one cycle after detection.
- Draw the state diagram first, then code it.

---

## Exercise 4 (Hard): Traffic Light Dual Direction
Extend the traffic light controller to handle two directions:
- Direction A: Red/Green/Yellow
- Direction B: Red/Green/Yellow (opposite phase — B is Green when A is Red)
- Add pedestrian walk signal.

---

## Exercise 5 (Hard): UART Transmitter State Machine
Design the state machine portion of a UART transmitter:
- States: IDLE, START, DATA (8 states), STOP
- Inputs: `tx_start`, `data[7:0]`, baud tick
- Output: `tx` (serial line), `busy`
- **Hint:** Use a bit counter `bit_cnt[2:0]` to track which data bit is being sent.
