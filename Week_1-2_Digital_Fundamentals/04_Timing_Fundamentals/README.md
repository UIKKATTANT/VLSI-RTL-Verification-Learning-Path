# Week 2: Timing Fundamentals

## Learning Objectives

- Understand setup time, hold time, and clock-to-Q delay
- Read and draw timing diagrams
- Develop intuition for timing slack
- Identify setup and hold violations from a waveform

---

## Key Concepts

### 1. Flip-Flop Timing Parameters

| Parameter | Symbol | Definition |
|-----------|--------|------------|
| Setup time | T_su | Data must be stable BEFORE clock edge by this amount |
| Hold time | T_h | Data must stay stable AFTER clock edge by this amount |
| Clock-to-Q delay | T_cq | Time from clock edge to when Q is valid |
| Combinational delay | T_comb | Delay through combinational logic between flip-flops |

### 2. Setup Time Check

For data to be captured correctly:
```
T_clk > T_cq + T_comb + T_su
```

Slack (setup) = `T_clk - (T_cq + T_comb + T_su)`

- **Positive slack** = timing met
- **Negative slack** = timing violated (increase T_clk, reduce T_comb, or pipeline)

### 3. Hold Time Check

```
T_cq + T_comb_min > T_h
```

Hold violations cannot be fixed by slowing the clock. Fix by:
- Adding buffer delay to the data path
- Checking for zero-delay combinational paths

### 4. Clock Skew

Clock skew = arrival time of clock at FF2 - arrival time at FF1.

**Positive skew** (FF2 clock arrives later):
- Helps setup (more time for data to propagate)
- Hurts hold (less overlap of old data)

**Negative skew** (FF2 clock arrives earlier):
- Hurts setup
- Helps hold

---

## Files in This Folder

| File | Description |
|------|-------------|
| `README.md` | This file |
| `Timing_Diagrams.txt` | ASCII timing diagrams for setup/hold |
| `Setup_Hold_Analysis.md` | Numeric examples with calculations |
| `EXERCISES.md` | Practice problems |

---

## Key Takeaways

1. **Setup** is a MAX path constraint — the longest path must fit in one clock cycle.
2. **Hold** is a MIN path constraint — the shortest path must be long enough.
3. **Pipelining** breaks long combinational paths into stages to meet setup time.
4. **Hold violations** are more dangerous — they cannot be fixed by changing clock frequency.
