// Module: adder_4bit (hierarchical)
// Description: 4-bit ripple carry adder built from four 1-bit full_adder instances.
//   This is the canonical example of hierarchical design in Verilog.
// Synthesizable: Yes

`timescale 1ns/1ps

// Level 0: 1-bit full adder (leaf module)
module full_adder_h (
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire cout
);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

// Level 1: 4-bit adder (mid-level)
module adder_4bit_h (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output wire [3:0] sum,
    output wire       cout
);
    wire c0, c1, c2;  // Internal carry wires

    // Named port mapping — explicit and clear
    full_adder_h fa0 (.a(a[0]), .b(b[0]), .cin(cin), .sum(sum[0]), .cout(c0));
    full_adder_h fa1 (.a(a[1]), .b(b[1]), .cin(c0),  .sum(sum[1]), .cout(c1));
    full_adder_h fa2 (.a(a[2]), .b(b[2]), .cin(c1),  .sum(sum[2]), .cout(c2));
    full_adder_h fa3 (.a(a[3]), .b(b[3]), .cin(c2),  .sum(sum[3]), .cout(cout));
endmodule

// Level 2: 8-bit adder built from two 4-bit adders
module adder_8bit_h (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    output wire [7:0] sum,
    output wire       cout
);
    wire mid_carry;

    adder_4bit_h lo (.a(a[3:0]), .b(b[3:0]), .cin(cin),       .sum(sum[3:0]), .cout(mid_carry));
    adder_4bit_h hi (.a(a[7:4]), .b(b[7:4]), .cin(mid_carry), .sum(sum[7:4]), .cout(cout));
endmodule

// Testbench
module tb_hierarchical;
    reg  [7:0] a, b;
    reg        cin;
    wire [7:0] sum;
    wire       cout;
    integer    errors;

    adder_8bit_h uut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        errors = 0;
        cin = 0;

        a=8'd100; b=8'd55; #10;
        if ({cout,sum} !== 9'd155) begin $display("FAIL: 100+55=%0d", {cout,sum}); errors=errors+1; end
        else $display("PASS: 100+55=%0d", {cout,sum});

        a=8'd200; b=8'd100; #10;
        if ({cout,sum} !== 9'd300) begin $display("FAIL: 200+100=%0d", {cout,sum}); errors=errors+1; end
        else $display("PASS: 200+100=%0d", {cout,sum});

        a=8'd255; b=8'd1; #10;
        if ({cout,sum} !== 9'd256) begin $display("FAIL: 255+1=%0d", {cout,sum}); errors=errors+1; end
        else $display("PASS: 255+1=%0d (overflow)", {cout,sum});

        if (errors==0) $display("ALL TESTS PASSED");
        else $display("%0d FAILED", errors);
        $finish;
    end
endmodule
