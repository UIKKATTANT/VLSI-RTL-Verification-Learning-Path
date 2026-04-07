# VLSI RTL Verification Learning Path

A structured 12-week self-study curriculum for ECE graduates aiming to enter the VLSI domain as **RTL Design** or **Verification** engineers. Each week combines theory, hands-on Verilog/SystemVerilog coding, exercises, and interview-focused problem solving.

---

## Who Is This For?

- ECE graduates with basic electronics knowledge
- Anyone preparing for VLSI RTL / Verification job interviews
- Self-learners who want a practical, code-first approach over pure theory

---

## Repository Structure

```
VLSI-RTL-Verification-Learning-Path/
├── README.md
├── GETTING_STARTED.md
├── CURRICULUM.md
├── FAQ.md
├── CONTRIBUTING.md
├── LICENSE
├── .gitignore
│
├── Week_1-2_Digital_Fundamentals/
│   ├── 01_Combinational_Logic/
│   ├── 02_Sequential_Logic/
│   ├── 03_FSM_Design/
│   └── 04_Timing_Fundamentals/
│
├── Week_2-5_Verilog_RTL_Design/
│   └── 01_Module_Instantiation/
│
├── Week_3-4_Timing_Concepts/
├── Week_4-6_Interview_Preparation/
├── Week_7-12_Verification_and_UVM/
│
├── Mini_Projects/
├── Resources/
└── Assessment_and_Progress/
```

---

## 12-Week Curriculum Overview

| Week | Topic | Status |
|------|-------|--------|
| 1-2  | Digital Fundamentals (Combinational, Sequential, FSM, Timing) | ✅ Complete |
| 2-5  | Verilog RTL Design (Module Instantiation, FSM coding, Testbenches) | 🔨 In Progress |
| 3-4  | Timing Concepts (STA, setup/hold, skew, CDC) | 📋 Skeleton |
| 4-6  | Interview Preparation (Logic Q&A, design problems) | 📋 Skeleton |
| 7-12 | Verification & UVM (SV, UVM architecture, projects) | 📋 Skeleton |

See [CURRICULUM.md](CURRICULUM.md) for the full weekly breakdown.

---

## Tooling

### Icarus Verilog (iverilog) — recommended for all examples

```bash
# Install on Ubuntu/Debian
sudo apt-get install iverilog gtkwave

# Compile and simulate
iverilog -o sim_out design.v testbench.v
vvp sim_out

# View waveforms (if $dumpfile is used in testbench)
gtkwave dump.vcd
```

### Verilator (for lint-clean RTL)

```bash
sudo apt-get install verilator
verilator --lint-only design.v
```

### ModelSim / Questa (commercial)
Available in most university labs. Import `.v` files, compile, and run via GUI or `vsim -do run.do`.

---

## How to Use Week by Week

1. Read the `README.md` inside each week/topic folder.
2. Study the example Verilog files — run them and observe outputs.
3. Attempt the `EXERCISES.md` problems before looking at `SOLUTIONS/`.
4. Compare your solution with the provided one; understand differences.
5. Track your progress in `Assessment_and_Progress/`.

---

## Quick Start

```bash
git clone https://github.com/UIKKATTANT/VLSI-RTL-Verification-Learning-Path.git
cd VLSI-RTL-Verification-Learning-Path
# Start with Week 1 Combinational Logic
cd Week_1-2_Digital_Fundamentals/01_Combinational_Logic
iverilog -o sim tb_Full_Adder.v 04_Full_Adder.v && vvp sim
```

See [GETTING_STARTED.md](GETTING_STARTED.md) for detailed setup instructions.

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) to add examples, fix bugs, or extend the curriculum.

---

## License

[MIT](LICENSE)