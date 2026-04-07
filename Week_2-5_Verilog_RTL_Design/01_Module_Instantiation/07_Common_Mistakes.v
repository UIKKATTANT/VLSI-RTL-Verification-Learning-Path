// Module: common_mistakes
// Description: Documented anti-patterns in module instantiation
//   Each section shows WRONG vs CORRECT usage with comments.
//   Compile this file to see that corrections are valid.
// NOTE: The "wrong" examples are commented out to allow compilation.

`timescale 1ns/1ps

// ============================================================
// Helper module for examples
// ============================================================
module helper_add #(
    parameter W = 8
)(
    input  wire [W-1:0] a,
    input  wire [W-1:0] b,
    output wire [W-1:0] s,
    output wire         co
);
    assign {co, s} = a + b;
endmodule

// ============================================================
// MISTAKE 1: Positional mapping with wrong port order
// ============================================================
module mistake1_demo;
    reg  [7:0] x, y;
    wire [7:0] result;
    wire       carry;

    // WRONG: positional order assumes a=x, b=y, s=result, co=carry
    // If someone reorders ports in helper_add, this breaks silently.
    // helper_add u1 (x, y, result, carry);  // FRAGILE

    // CORRECT: named mapping
    helper_add #(.W(8)) u1 (
        .a (x),
        .b (y),
        .s (result),
        .co(carry)
    );

    initial begin
        x=8'd10; y=8'd20; #5;
        $display("Mistake1: result=%0d (expect 30)", result);
        $finish;
    end
endmodule

// ============================================================
// MISTAKE 2: Unconnected output port (floating net)
// ============================================================
module mistake2_demo;
    reg  [7:0] a, b;
    wire [7:0] s;
    // wire co;  // Unconnected!

    // WRONG: leaving 'co' unconnected — causes warning, may be logic error
    // helper_add #(.W(8)) u2 (.a(a), .b(b), .s(s));   // 'co' floating

    // CORRECT: explicitly connect to a wire or use open (SystemVerilog)
    wire co_unused;
    helper_add #(.W(8)) u2 (.a(a), .b(b), .s(s), .co(co_unused));

    initial begin
        a=8'd100; b=8'd200; #5;
        $display("Mistake2: s=%0d co=%b", s, co_unused);
        $finish;
    end
endmodule

// ============================================================
// MISTAKE 3: Parameter width mismatch
// ============================================================
module mistake3_demo;
    reg  [3:0] a4, b4;
    wire [7:0] s_wrong;   // 8-bit wire but module outputs 4 bits
    wire       co;

    // WRONG: connecting 4-bit module output to 8-bit wire
    // Upper 4 bits will be 0 — may cause confusion or incorrect results
    // helper_add #(.W(4)) u3 (.a(a4), .b(b4), .s(s_wrong), .co(co));

    // CORRECT: match wire width to parameter
    wire [3:0] s_correct;
    helper_add #(.W(4)) u3 (.a(a4), .b(b4), .s(s_correct), .co(co));

    initial begin
        a4=4'd9; b4=4'd5; #5;
        $display("Mistake3: s_correct=%0d (expect 14)", s_correct);
        $finish;
    end
endmodule

// ============================================================
// MISTAKE 4: Forgetting the instance name
// ============================================================
module mistake4_demo;
    reg  [7:0] a, b;
    wire [7:0] s;
    wire       co;

    // WRONG: no instance name
    // helper_add #(.W(8)) (.a(a), .b(b), .s(s), .co(co));  // SYNTAX ERROR

    // CORRECT: always provide a unique instance name
    helper_add #(.W(8)) u_adder_inst (.a(a), .b(b), .s(s), .co(co));

    initial begin
        a=8'd1; b=8'd1; #5;
        $display("Mistake4: s=%0d (expect 2)", s);
        $finish;
    end
endmodule
