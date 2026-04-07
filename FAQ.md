# Frequently Asked Questions

## General

**Q: How long will this take?**  
A: The core curriculum is 12 weeks at 10–15 hours/week. If you can only do 5–6 hours/week, plan for 20–24 weeks.

**Q: Do I need prior Verilog knowledge?**  
A: Basic exposure helps but isn't required. Week 1 starts from fundamentals and every concept is explained before the code examples.

**Q: Can I use a different simulator?**  
A: Yes. Examples are tested with Icarus Verilog (free, open-source). ModelSim/Questa and Verilator also work. Syntax is standard Verilog-2001.

---

## Verilog / Simulation

**Q: My simulation hangs. What do I do?**  
A: Check that your testbench has a `$finish` call. Add a timeout: `initial #100000 $finish;`

**Q: I get "Unknown module" errors.**  
A: You must include all design files in the iverilog command:  
`iverilog -o sim tb.v design1.v design2.v`

**Q: What's the difference between blocking (`=`) and non-blocking (`<=`) assignment?**  
A: Use `<=` (non-blocking) inside `always @(posedge clk)` sequential blocks. Use `=` (blocking) inside `always @(*)` combinational blocks. Mixing them incorrectly is a common source of race conditions.

**Q: What is a latch and why should I avoid it?**  
A: A latch infers when a combinational `always` block doesn't assign to an output in all branches. Latches are sensitive to glitches and hard to time. Use `default` assignments or `case` with `default` to avoid them.

---

## Digital Design

**Q: What is the difference between Moore and Mealy FSMs?**  
A: In a **Moore** FSM, outputs depend only on the current state. In a **Mealy** FSM, outputs depend on the current state AND the current inputs. Moore outputs are registered (stable); Mealy outputs can respond one cycle faster.

**Q: When should I use one-hot encoding vs. binary encoding?**  
A: **One-hot** is preferred in FPGAs (one flip-flop per state, fast decode). **Binary** saves flip-flops (log2(N) FFs) and is better for ASICs with many states. Use the encoding that your synthesis tool recommends.

---

## Timing

**Q: What is setup time violation?**  
A: The data must be stable *before* the clock edge by at least the setup time. If data changes too close to (or after) the clock edge, the flip-flop may capture the wrong value.

**Q: What is hold time violation?**  
A: The data must remain stable *after* the clock edge for at least the hold time. Hold violations are especially dangerous because they cannot be fixed by slowing the clock.

**Q: What is clock skew?**  
A: The difference in arrival time of the clock signal at two different flip-flops. Positive skew can help setup time but worsen hold time, and vice versa.

---

## Verification / UVM

**Q: I am a beginner to UVM. Where should I start?**  
A: Start with `Week_7-12_Verification_and_UVM/01_SystemVerilog_Basics/`. Understand `interface`, `clocking block`, and constrained-random before touching UVM classes.

**Q: What simulator supports UVM?**  
A: Questa, VCS, and Xcelium support UVM natively. Icarus Verilog does NOT support SystemVerilog classes / UVM. For UVM labs, use EDA Playground (free online: edaplayground.com) with Questa or VCS.

**Q: What is the UVM factory?**  
A: A mechanism to override components/objects at runtime without changing source code. Enables reuse across different test scenarios. Covered in Week 9.
