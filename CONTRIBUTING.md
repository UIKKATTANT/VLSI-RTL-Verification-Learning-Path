# Contributing

Thank you for considering contributing to this learning path! Contributions from the community make this resource better for everyone.

## What You Can Contribute

- New Verilog/SystemVerilog examples
- Additional exercises with hints and solutions
- Improved explanations or README updates
- Bug fixes in existing Verilog code
- New mini-projects or capstone project templates
- Interview questions with detailed explanations
- UVM environment templates or examples

## How to Contribute

1. **Fork** the repository on GitHub.
2. **Create a branch** for your change:
   ```bash
   git checkout -b add-uart-example
   ```
3. **Make your changes.** Follow the style guidelines below.
4. **Test your Verilog** with iverilog before submitting:
   ```bash
   iverilog -o sim your_tb.v your_design.v && vvp sim
   ```
5. **Open a Pull Request** against `main` with a clear description.

## Style Guidelines

### Verilog / SystemVerilog

- Use `module_name` (lowercase with underscores) for module names.
- Ports should be listed one per line with type annotations.
- Use non-blocking assignments (`<=`) in sequential (`always @(posedge clk)`) blocks.
- Use blocking assignments (`=`) in combinational (`always @(*)`) blocks.
- Every module file should have a brief comment header:
  ```verilog
  // Module: module_name
  // Description: What this module does
  // Synthesizable: Yes/No
  ```
- Testbench files are prefixed with `tb_`.
- Testbench modules should end with `$display("PASS")` or `$display("FAIL")` for easy verification.

### Documentation

- Use Markdown for all documentation files.
- Keep READMEs practical: include run commands for each folder.
- New exercise sets must have at least 3 exercises, each labeled Easy/Medium/Hard.

### File Naming

```
01_Module_Name.v          # Numbered examples
tb_Module_Name.v          # Testbenches
EXERCISES.md              # Exercise sheet
SOLUTIONS/Module_Name.v   # Solution files
```

## Code of Conduct

- Be respectful and constructive in reviews.
- Focus feedback on code and learning value, not the contributor.
- This is a learning-focused repository — encourage beginners.
