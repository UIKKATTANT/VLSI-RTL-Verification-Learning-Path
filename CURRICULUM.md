# 12-Week VLSI RTL & Verification Curriculum

## Time Budget

| Period | Hours |
|--------|-------|
| Per day | 2–3 hours |
| Per week | 10–15 hours |
| Total (12 weeks) | 120–180 hours |

---

## Week 1–2: Digital Fundamentals

### Week 1 — Combinational & Sequential Logic

**Goals:**
- Implement basic combinational circuits in Verilog
- Understand flip-flop behavior, reset styles, and enable signals
- Write and run a simple testbench

**Topics:**
- Multiplexers, decoders, adders
- Latches vs. flip-flops
- Synchronous vs. asynchronous reset
- 8-bit counter with enable

**Deliverables:**
- Run all examples in `01_Combinational_Logic/` and `02_Sequential_Logic/`
- Complete at least 3 exercises from each folder
- Write your own 4-bit adder and counter from scratch

**Assessment:** 10-question quiz in `Assessment_and_Progress/Week1_Quiz.md`

---

### Week 2 — FSM Design & Timing Fundamentals

**Goals:**
- Design Moore and Mealy FSMs in Verilog
- Understand setup/hold time, clock-to-Q delay, and propagation delay
- Begin module instantiation practice

**Topics:**
- FSM encoding: binary, one-hot, Gray
- 2-process vs. 3-process FSM style
- Traffic light controller project
- Setup/hold violation intuition
- ASCII timing diagrams

**Deliverables:**
- Implement a sequence detector (101) as Moore FSM
- Implement a sequence detector as Mealy FSM
- Complete `04_Timing_Fundamentals/EXERCISES.md`
- Module instantiation exercises in `Week_2-5_Verilog_RTL_Design/01_Module_Instantiation/`

**Assessment:** FSM coding challenge

---

## Week 3–4: Timing Concepts

### Week 3

**Topics:**
- Setup time, hold time — formal definitions and intuition
- Clock skew, clock latency
- Metastability and synchronizers
- Timing paths: launch and capture

**Deliverables:** (folder: `Week_3-4_Timing_Concepts/`)
- Timing path analysis worksheet
- Write a 2-FF synchronizer module

---

### Week 4

**Topics:**
- Static Timing Analysis (STA) basics
- Timing constraints: SDC syntax overview
- Multi-cycle paths
- Clock domain crossing (CDC) introduction

**Deliverables:**
- STA worksheet with numeric examples
- Identify timing paths in a provided netlist

---

## Week 4–6: Interview Preparation

**Running parallel with other weeks.**

### Focus Areas

| Category | Examples |
|----------|---------|
| Logic design | Priority encoder, barrel shifter, gray code counter |
| Sequential circuits | FIFO design (conceptual), synchronizer |
| Tricky Verilog | Blocking vs. non-blocking, X propagation |
| Timing questions | Setup/hold violation scenarios |
| System-level design | UART, SPI overview |

**Weekly Task:** Solve 5 interview questions; review solutions.

Folder: `Week_4-6_Interview_Preparation/`

---

## Week 5: Advanced Verilog RTL

**Topics:**
- `generate` blocks and `genvar`
- Parameters and `localparam`
- Interfaces (SystemVerilog preview)
- Common synthesis pitfalls (latches, full/partial case)
- Lint-clean coding style

**Deliverables:** (folder: `Week_2-5_Verilog_RTL_Design/`)
- Parameterized ALU
- Barrel shifter
- Priority encoder

---

## Week 6: Mini Projects

**Projects:** (folder: `Mini_Projects/`)
1. 8-bit ALU (add/sub/and/or/xor with flags)
2. UART Transmitter (state machine + baud rate generator)
3. Synchronous FIFO (depth parameterized)

Each project has a spec, starter code, testbench, and reference solution.

---

## Week 7–8: SystemVerilog for Verification

**Topics:**
- Data types: `logic`, `bit`, packed/unpacked arrays
- Procedural blocks: `always_ff`, `always_comb`, `always_latch`
- Interfaces and clocking blocks
- Basic constrained-random: `rand`, `randc`, `constraint`

Folder: `Week_7-12_Verification_and_UVM/01_SystemVerilog_Basics/`

---

## Week 9–10: UVM Fundamentals

**Topics:**
- UVM class hierarchy overview
- `uvm_component` vs. `uvm_object`
- Phases: build, connect, run
- Driver, Monitor, Scoreboard, Agent
- UVM factory and configuration DB

Folder: `Week_7-12_Verification_and_UVM/02_UVM_Basics/`

---

## Week 11: UVM Intermediate

**Topics:**
- Sequences and sequencers
- Virtual sequences
- Functional coverage: covergroups, coverpoints, cross
- Assertions: `assert property`, SVA basics

Folder: `Week_7-12_Verification_and_UVM/03_UVM_Intermediate/`

---

## Week 12: Capstone Verification Project

**Project choices:**
1. UART Verification Environment (UVM)
2. Synchronous FIFO Functional Verification
3. APB Slave Verification

Each includes: spec, DUT, UVM environment skeleton, coverage model, and reference testbench.

Folder: `Week_7-12_Verification_and_UVM/04_Capstone_Projects/`

---

## Summary Table

| Week | Module | Folder |
|------|--------|--------|
| 1 | Combinational Logic | `Week_1-2_Digital_Fundamentals/01_Combinational_Logic/` |
| 1 | Sequential Logic | `Week_1-2_Digital_Fundamentals/02_Sequential_Logic/` |
| 2 | FSM Design | `Week_1-2_Digital_Fundamentals/03_FSM_Design/` |
| 2 | Timing Fundamentals | `Week_1-2_Digital_Fundamentals/04_Timing_Fundamentals/` |
| 2–3 | Module Instantiation | `Week_2-5_Verilog_RTL_Design/01_Module_Instantiation/` |
| 3–4 | Timing Concepts | `Week_3-4_Timing_Concepts/` |
| 4–6 | Interview Prep | `Week_4-6_Interview_Preparation/` |
| 5 | Advanced Verilog | `Week_2-5_Verilog_RTL_Design/` |
| 6 | Mini Projects | `Mini_Projects/` |
| 7–8 | SystemVerilog Basics | `Week_7-12_Verification_and_UVM/01_SystemVerilog_Basics/` |
| 9–10 | UVM Basics | `Week_7-12_Verification_and_UVM/02_UVM_Basics/` |
| 11 | UVM Intermediate | `Week_7-12_Verification_and_UVM/03_UVM_Intermediate/` |
| 12 | Capstone | `Week_7-12_Verification_and_UVM/04_Capstone_Projects/` |
