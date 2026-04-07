# Getting Started

## Prerequisites

| Requirement | Notes |
|-------------|-------|
| Basic digital electronics | Logic gates, Boolean algebra, flip-flops |
| Any OS | Linux recommended; WSL2 works on Windows |
| Verilog exposure | Even minimal is fine |
| Git | For cloning and tracking your work |

---

## Recommended Daily Routine (2–3 hours/day)

| Time | Activity |
|------|----------|
| 30 min | Review notes / read concept section |
| 60 min | Work through code examples |
| 30 min | Attempt exercise(s) |
| 30 min | Read solutions and compare |

Aim for 5 days/week to complete the 12-week curriculum in ~3 months.

---

## Installing Tools

### Icarus Verilog + GTKWave (Linux / WSL2)

```bash
sudo apt-get update
sudo apt-get install -y iverilog gtkwave
iverilog -v   # should print version
```

### macOS

```bash
brew install icarus-verilog
brew install --cask gtkwave
```

### Windows (native)
Download installers from:
- Icarus: http://bleyer.org/icarus/
- GTKWave: http://gtkwave.sourceforge.net/

---

## Running a Verilog Example

### Step 1 — Compile with iverilog

```bash
iverilog -o sim_out <testbench.v> <design.v>
```

Multiple design files can be added in any order after the testbench.

### Step 2 — Simulate with vvp

```bash
vvp sim_out
```

Output will appear in the terminal (`$display` / `$monitor` messages).

### Step 3 — View waveforms with GTKWave

Add the following to your testbench:

```verilog
initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_module_name);
end
```

Then:

```bash
gtkwave dump.vcd
```

---

## Folder-by-folder Walk

1. Start at `Week_1-2_Digital_Fundamentals/01_Combinational_Logic/`.
2. Open `README.md` for that folder — it explains concepts and run commands.
3. Simulate each numbered example (`01_Mux_2to1.v`, etc.).
4. Do `EXERCISES.md`; solutions are in `SOLUTIONS/`.

---

## Self-Assessment

After each week, open `Assessment_and_Progress/` for:
- Quiz questions
- A progress checklist
- Links to additional resources

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| `iverilog: command not found` | Run install command above |
| `error: Unknown module type` | Check all design files are included in iverilog command |
| Waveform file not created | Add `$dumpfile` / `$dumpvars` to testbench |
| Simulation hangs | Check for missing `$finish` in testbench |
