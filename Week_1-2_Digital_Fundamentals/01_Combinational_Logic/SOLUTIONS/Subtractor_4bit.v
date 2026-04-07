// Module: subtractor_4bit
// Description: 4-bit subtractor using two's complement (reuses full_adder)
// A - B = A + (~B) + 1
// Synthesizable: Yes

`timescale 1ns/1ps

module full_adder (
    input  wire a, b, cin,
    output wire sum, cout
);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

module subtractor_4bit (
    input  wire [3:0] a,
    input  wire [3:0] b,
    output wire [3:0] diff,
    output wire       borrow   // borrow = ~cout for subtraction
);
    wire cout;
    wire [3:0] b_inv;
    wire c0, c1, c2;

    assign b_inv = ~b;

    // cin = 1 completes the two's complement negation of b
    full_adder fa0 (.a(a[0]), .b(b_inv[0]), .cin(1'b1), .sum(diff[0]), .cout(c0));
    full_adder fa1 (.a(a[1]), .b(b_inv[1]), .cin(c0),   .sum(diff[1]), .cout(c1));
    full_adder fa2 (.a(a[2]), .b(b_inv[2]), .cin(c1),   .sum(diff[2]), .cout(c2));
    full_adder fa3 (.a(a[3]), .b(b_inv[3]), .cin(c2),   .sum(diff[3]), .cout(cout));

    assign borrow = ~cout;  // no borrow when cout=1 (result non-negative)
endmodule

module tb_subtractor_4bit;
    reg  [3:0] a, b;
    wire [3:0] diff;
    wire       borrow;
    integer    errors;

    subtractor_4bit uut (.a(a), .b(b), .diff(diff), .borrow(borrow));

    initial begin
        errors = 0;
        a=4'd7; b=4'd3; #10;
        if (diff !== 4'd4 || borrow !== 0) begin $display("FAIL: 7-3=%0d borrow=%b", diff, borrow); errors=errors+1; end
        else $display("PASS: 7-3=%0d borrow=%b", diff, borrow);

        a=4'd3; b=4'd7; #10;
        if (borrow !== 1) begin $display("FAIL: 3-7 should borrow"); errors=errors+1; end
        else $display("PASS: 3-7 borrows correctly, diff=%0d (two's comp)", diff);

        a=4'd5; b=4'd5; #10;
        if (diff !== 4'd0 || borrow !== 0) begin $display("FAIL: 5-5=%0d", diff); errors=errors+1; end
        else $display("PASS: 5-5=0");

        if (errors==0) $display("ALL TESTS PASSED");
        else $display("%0d FAILED", errors);
        $finish;
    end
endmodule
