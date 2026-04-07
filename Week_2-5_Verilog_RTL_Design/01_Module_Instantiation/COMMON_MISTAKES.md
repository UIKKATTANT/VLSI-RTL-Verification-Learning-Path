# Top 10 Module Instantiation Mistakes

## 1. Using Positional Port Mapping in Complex Modules

**Wrong:**
```verilog
my_module u1 (clk, rst, data_in, data_out, valid);
```

**Right:**
```verilog
my_module u1 (
    .clk     (clk),
    .rst     (rst),
    .data_in (data_in),
    .data_out(data_out),
    .valid   (valid)
);
```

**Why:** If the module's port order changes, positional mapping breaks silently. Named mapping is self-documenting and order-independent.

---

## 2. Forgetting the Instance Name

**Wrong:**
```verilog
full_adder (.a(a[0]), .b(b[0]), .cin(cin), .sum(sum[0]), .cout(c0));  // ERROR
```

**Right:**
```verilog
full_adder fa0 (.a(a[0]), .b(b[0]), .cin(cin), .sum(sum[0]), .cout(c0));
```

---

## 3. Leaving Output Ports Unconnected

**Wrong:**
```verilog
full_adder fa0 (.a(a), .b(b), .cin(cin), .sum(s));  // .cout left unconnected
```

**Right:**
```verilog
wire carry_unused;
full_adder fa0 (.a(a), .b(b), .cin(cin), .sum(s), .cout(carry_unused));
```

**Why:** Unconnected outputs cause lint warnings and may indicate logic errors.

---

## 4. Width Mismatch Between Port and Connected Signal

**Wrong:**
```verilog
wire [7:0] result;
adder_4bit u1 (.a(a), .b(b), .sum(result));  // 4-bit output connected to 8-bit wire
```

**Right:**
```verilog
wire [3:0] result;
adder_4bit u1 (.a(a), .b(b), .sum(result));
```

---

## 5. Not Including All Required Design Files During Simulation

**Wrong:**
```bash
iverilog -o sim tb_adder.v        # Missing adder module file
```

**Right:**
```bash
iverilog -o sim tb_adder.v adder_4bit.v full_adder.v
```

---

## 6. Mismatching Parameter Name in Override

**Wrong:**
```verilog
generic_adder #(.width(8)) u1 (...);  // Wrong: parameter is 'WIDTH' not 'width'
```

**Right:**
```verilog
generic_adder #(.WIDTH(8)) u1 (...);  // Verilog is case-sensitive
```

---

## 7. Using `defparam` Instead of `#( )` Override

**Wrong (old style):**
```verilog
defparam u1.WIDTH = 8;
generic_adder u1 (...);
```

**Right:**
```verilog
generic_adder #(.WIDTH(8)) u1 (...);
```

**Why:** `defparam` is deprecated in SystemVerilog and may not be supported by all tools.

---

## 8. Connecting Inputs to Wrong Signal Directions

**Wrong:**
```verilog
module top;
    wire result;
    assign result = 1'b0;   // driven by assign

    my_module u1 (.out(result));  // trying to drive 'result' from module too
                                  // -> multiple drivers!
endmodule
```

**Right:** Only one driver per net. Use `reg`/`wire` correctly and avoid multiple assignments.

---

## 9. Instantiating Inside `always` or `initial` Blocks

**Wrong:**
```verilog
always @(*) begin
    full_adder fa (.a(a), .b(b), ...);  // ILLEGAL — instantiation is structural
end
```

**Right:**
```verilog
// Module instantiation is always at the module body level, not inside procedural blocks
full_adder fa (.a(a), .b(b), .cin(cin), .sum(s), .cout(c));
```

---

## 10. Circular Instantiation

**Wrong:**
```verilog
module A;
    B b_inst (...);  // A instantiates B
endmodule

module B;
    A a_inst (...);  // B instantiates A — circular! Not allowed in Verilog
endmodule
```

**Right:** Verilog modules form a strict hierarchy (a directed acyclic graph). A module cannot (directly or indirectly) instantiate itself.
