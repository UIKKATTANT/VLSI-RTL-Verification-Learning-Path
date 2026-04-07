# Module Instantiation — Deep Guide

Module instantiation is one of the most important skills in Verilog/SystemVerilog. It enables **hierarchical design** — building complex systems from simpler, reusable blocks.

---

## Why Module Instantiation Matters

- Enables code reuse (write once, use many times)
- Enables hierarchy (test modules independently)
- Required for any real design with more than one module
- Prerequisite for generate blocks and parameterized designs

---

## Basic Syntax

```verilog
module_name [#(parameter_list)] instance_name (port_connections);
```

### Port Connection Styles

#### 1. Positional Mapping
Ports are connected in the same order they appear in the module declaration.

```verilog
// Module definition order: a, b, cin, sum, cout
full_adder fa0 (a[0], b[0], cin, sum[0], carry);
```

**Risk:** Easy to make mistakes if port order changes.

#### 2. Named Mapping (Recommended)
Ports are connected by name — order does not matter.

```verilog
full_adder fa0 (
    .a   (a[0]),
    .b   (b[0]),
    .cin (cin),
    .sum (sum[0]),
    .cout(carry)
);
```

**Best practice:** Always use named mapping.

---

## Parameter Passing

### `#( )` at instantiation (override defaults)

```verilog
// Module definition
module mux_4to1 #(parameter WIDTH = 1) ( ... );

// Instantiation with parameter override
mux_4to1 #(.WIDTH(8)) u_mux (.a(a), .b(b), .c(c), .d(d), .sel(sel), .y(y));
```

### `defparam` (old style — avoid in new code)

```verilog
defparam u_mux.WIDTH = 8;  // Deprecated in SV
```

---

## Hierarchical Design Example

A 4-bit adder built from four 1-bit full adder instances:

```verilog
module adder_4bit (
    input  [3:0] a, b,
    input        cin,
    output [3:0] sum,
    output       cout
);
    wire c0, c1, c2;
    full_adder fa0 (.a(a[0]), .b(b[0]), .cin(cin), .sum(sum[0]), .cout(c0));
    full_adder fa1 (.a(a[1]), .b(b[1]), .cin(c0),  .sum(sum[1]), .cout(c1));
    full_adder fa2 (.a(a[2]), .b(b[2]), .cin(c1),  .sum(sum[2]), .cout(c2));
    full_adder fa3 (.a(a[3]), .b(b[3]), .cin(c2),  .sum(sum[3]), .cout(cout));
endmodule
```

---

## Generate Blocks

Used to instantiate arrays of modules without manual repetition:

```verilog
genvar i;
generate
    for (i = 0; i < 4; i = i + 1) begin : adder_chain
        full_adder fa (
            .a   (a[i]),
            .b   (b[i]),
            .cin (carry[i]),
            .sum (sum[i]),
            .cout(carry[i+1])
        );
    end
endgenerate
```

---

## Files in This Folder

| File | Description | Synthesizable |
|------|-------------|---------------|
| `01_Basic_Mux.v` | Basic MUX module to instantiate | Yes |
| `02_Positional_Mapping.v` | Positional port connection | Yes |
| `03_Named_Mapping.v` | Named port connection (recommended) | Yes |
| `04_Parameter_Passing.v` | Parameter override at instantiation | Yes |
| `05_Hierarchical_Design.v` | 4-bit adder from 1-bit FA instances | Yes |
| `06_Generate_Blocks.v` | Array instantiation with generate-for | Yes |
| `07_Common_Mistakes.v` | Anti-patterns with comments | Educational |
| `COMMON_MISTAKES.md` | Top 10 mistakes explained | — |
| `EXERCISES.md` | Practice problems | — |
| `SOLUTIONS/` | Reference solutions | — |

---

## How to Run

```bash
# Run hierarchical design example
iverilog -o sim 05_Hierarchical_Design.v && vvp sim

# Run generate blocks example
iverilog -o sim 06_Generate_Blocks.v && vvp sim

# Run common mistakes examples (just to see the concepts)
iverilog -o sim 07_Common_Mistakes.v && vvp sim
```
