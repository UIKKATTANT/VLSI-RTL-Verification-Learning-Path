# Setup and Hold Time — Numeric Analysis

## Example 1: Basic Timing Check

**Given:**
- Clock period: T_clk = 10 ns
- Clock-to-Q delay: T_cq = 1 ns
- Combinational delay: T_comb = 6 ns
- Setup time: T_su = 2 ns
- Hold time: T_h = 0.5 ns

**Setup Check:**
```
Required: T_cq + T_comb + T_su <= T_clk
Actual:   1 + 6 + 2 = 9 ns
Slack:    10 - 9 = +1 ns  --> PASS (positive slack)
```

**Hold Check:**
```
Required: T_cq + T_comb_min >= T_h
Assume T_comb_min = 0 ns (direct wire):
Actual:   1 + 0 = 1 ns
Slack:    1 - 0.5 = +0.5 ns  --> PASS
```

---

## Example 2: Setup Violation

**Given:**
- T_clk = 8 ns
- T_cq = 1.5 ns
- T_comb = 6 ns
- T_su = 1.5 ns

**Setup Check:**
```
T_cq + T_comb + T_su = 1.5 + 6 + 1.5 = 9 ns
Slack: 8 - 9 = -1 ns  --> FAIL (negative slack = violation!)
```

**Fix options:**
1. Reduce T_comb (optimize logic, reduce fanout)
2. Increase T_clk (run at 9+ ns period = ~111 MHz max)
3. Add pipeline register (split T_comb into two shorter paths)

---

## Example 3: Hold Violation

**Given:**
- T_cq = 0.5 ns
- T_comb_min = 0.1 ns (near-zero delay path)
- T_h = 1 ns

**Hold Check:**
```
T_cq + T_comb_min = 0.5 + 0.1 = 0.6 ns
Slack: 0.6 - 1 = -0.4 ns  --> FAIL (hold violation!)
```

**Fix:**
Add a buffer with delay >= 0.4 ns on the data path.
Never slow the clock — hold violations are clock-frequency independent.

---

## Example 4: Clock Skew Effect

**Given:**
- T_clk = 10 ns
- T_cq = 1 ns, T_comb = 7 ns, T_su = 2 ns, T_h = 0.5 ns
- Positive skew at capture FF: skew = +1.5 ns

**Setup Check with skew:**
```
T_cq + T_comb + T_su <= T_clk + skew
1 + 7 + 2 = 10 <= 10 + 1.5 = 11.5 ns  --> PASS (skew helps)
```

**Hold Check with skew:**
```
T_cq + T_comb_min >= T_h + skew
1 + 0 = 1 vs 0.5 + 1.5 = 2 ns  --> FAIL (skew hurts hold!)
```

---

## Summary Table

| Parameter | Setup Check | Hold Check |
|-----------|------------|------------|
| Fix if violated | Slow clock, reduce logic delay | Add buffer to data path |
| Clock frequency effect | Increasing period helps | No effect |
| Clock skew (positive) | Helps | Hurts |
| Pipelining | Helps | No direct effect |
