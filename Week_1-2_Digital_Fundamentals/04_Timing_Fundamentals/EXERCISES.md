# Timing Fundamentals — Exercises

## Exercise 1 (Easy): Slack Calculation
Given:
- T_clk = 12 ns, T_cq = 1 ns, T_comb = 8 ns, T_su = 1.5 ns

Calculate:
1. Setup slack
2. Maximum operating frequency
3. Maximum allowed T_comb for this constraint

---

## Exercise 2 (Easy): Identify Violation Type
From the waveform description below, identify the violation:

*Scenario A:* Data changes 0.3 ns before the clock edge; T_su = 1 ns.  
*Scenario B:* Data changes 0.2 ns after the clock edge; T_h = 0.5 ns.  
*Scenario C:* Data changes 5 ns before and remains stable 3 ns after; T_su = 2 ns, T_h = 1 ns.

---

## Exercise 3 (Medium): Multi-Stage Pipeline
A 3-stage combinational path has delays: 4 ns, 3 ns, 5 ns.
- Total combinational delay = 12 ns
- T_su = 1 ns, T_cq = 1 ns

1. What is the minimum T_clk without pipelining?
2. If you add 2 pipeline registers, what is the minimum T_clk?
3. What is the throughput improvement?

---

## Exercise 4 (Medium): Hold Fix
Given: T_cq = 0.8 ns, T_comb_min = 0.2 ns, T_h = 1.5 ns
1. Is there a hold violation?
2. How much additional delay must be added to fix it?

---

## Exercise 5 (Hard): Skew Analysis
Given:
- T_clk = 10 ns, T_cq = 1 ns, T_comb = 6 ns, T_su = 1.5 ns
- T_h = 0.5 ns, T_comb_min = 0 ns

For each skew value (+2 ns, -1 ns, 0 ns):
1. Calculate setup slack
2. Calculate hold slack
3. Determine if timing passes
