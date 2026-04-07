# Week 2: FSM Design

## Learning Objectives

- Design Moore and Mealy FSMs in Verilog
- Choose appropriate state encoding (binary, one-hot)
- Use 2-process FSM coding style
- Implement a practical FSM: Traffic Light Controller

---

## Key Concepts

### Moore vs. Mealy

| | Moore | Mealy |
|--|-------|-------|
| Output depends on | State only | State + Input |
| Output registered? | Yes (stable) | Can be glitchy |
| Response latency | One cycle later | Same cycle as input |

### State Encoding

| Encoding | Flip-Flops | Speed | Best For |
|----------|-----------|-------|----------|
| Binary | log2(N) | Moderate | ASIC, many states |
| One-Hot | N | Fastest decode | FPGA |
| Gray | log2(N) | Low power | ADC/DAC interfaces |

### 2-Process FSM Style (Recommended)

```verilog
// Process 1: State register (sequential)
always @(posedge clk or posedge rst) begin
    if (rst) state <= IDLE;
    else     state <= next_state;
end

// Process 2: Next-state + output logic (combinational)
always @(*) begin
    next_state = state;  // default: stay in current state
    output_sig = 0;       // default output
    case (state)
        IDLE: begin
            if (start) next_state = RUN;
        end
        RUN: begin
            output_sig = 1;
            if (done) next_state = IDLE;
        end
    endcase
end
```

---

## Files in This Folder

| File | Description | Synthesizable |
|------|-------------|---------------|
| `01_FSM_Moore_Example.v` | Sequence detector "101" (Moore) | Yes |
| `02_FSM_Mealy_Example.v` | Sequence detector "101" (Mealy) | Yes |
| `03_FSM_OneHot.v` | One-hot encoded FSM example | Yes |
| `04_Traffic_Light_FSM.v` | 4-state traffic light controller | Yes |
| `tb_Traffic_Light_FSM.v` | Testbench for traffic light | No (sim only) |
| `EXERCISES.md` | Practice problems | — |
| `SOLUTIONS/` | Reference solutions | — |

---

## How to Run

```bash
# Traffic light testbench
iverilog -o sim tb_Traffic_Light_FSM.v 04_Traffic_Light_FSM.v && vvp sim

# Moore sequence detector (self-test embedded)
iverilog -o sim 01_FSM_Moore_Example.v && vvp sim

# Mealy sequence detector (self-test embedded)
iverilog -o sim 02_FSM_Mealy_Example.v && vvp sim
```
