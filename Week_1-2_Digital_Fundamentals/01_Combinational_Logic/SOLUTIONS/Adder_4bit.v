// Module: adder_4bit
// Description: 4-bit ripple carry adder using full_adder instances
// Synthesizable: Yes

`timescale 1ns/1ps

module full_adder (
    input  wire a, b, cin,
    output wire sum, cout
);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

module adder_4bit (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output wire [3:0] sum,
    output wire       cout
);
    wire c0, c1, c2;

    full_adder fa0 (.a(a[0]), .b(b[0]), .cin(cin),  .sum(sum[0]), .cout(c0));
    full_adder fa1 (.a(a[1]), .b(b[1]), .cin(c0),   .sum(sum[1]), .cout(c1));
    full_adder fa2 (.a(a[2]), .b(b[2]), .cin(c1),   .sum(sum[2]), .cout(c2));
    full_adder fa3 (.a(a[3]), .b(b[3]), .cin(c2),   .sum(sum[3]), .cout(cout));
endmodule

module tb_adder_4bit;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] sum;
    wire       cout;
    integer    errors;

    adder_4bit uut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        errors = 0;
        // Test cases
        a=4'd5;  b=4'd3;  cin=0; #10;
        if ({cout,sum} !== 5'd8)  begin $display("FAIL: 5+3=%0d", {cout,sum}); errors=errors+1; end
        else $display("PASS: 5+3=%0d", {cout,sum});

        a=4'd15; b=4'd1;  cin=0; #10;
        if ({cout,sum} !== 5'd16) begin $display("FAIL: 15+1=%0d", {cout,sum}); errors=errors+1; end
        else $display("PASS: 15+1=%0d", {cout,sum});

        a=4'd9;  b=4'd7;  cin=1; #10;
        if ({cout,sum} !== 5'd17) begin $display("FAIL: 9+7+1=%0d", {cout,sum}); errors=errors+1; end
        else $display("PASS: 9+7+1=%0d", {cout,sum});

        if (errors==0) $display("ALL TESTS PASSED");
        else $display("%0d FAILED", errors);
        $finish;
    end
endmodule
