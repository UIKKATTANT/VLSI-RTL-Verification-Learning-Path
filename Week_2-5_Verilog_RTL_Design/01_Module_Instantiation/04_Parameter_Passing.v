// Module: parameter_passing_example
// Description: Demonstrates parameter passing at module instantiation.
//   Using #(.PARAM(value)) overrides defaults set in the module definition.
// Synthesizable: Yes

`timescale 1ns/1ps

// Generic adder — width is a parameter
module generic_adder #(
    parameter WIDTH = 8
)(
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    output wire [WIDTH-1:0] sum,
    output wire             cout
);
    assign {cout, sum} = a + b;
endmodule

// Top-level using three different widths
module parameter_passing_example;
    reg  [3:0]  a4, b4;
    wire [3:0]  sum4;
    wire        cout4;

    reg  [7:0]  a8, b8;
    wire [7:0]  sum8;
    wire        cout8;

    reg  [15:0] a16, b16;
    wire [15:0] sum16;
    wire        cout16;

    // 4-bit adder instance
    generic_adder #(.WIDTH(4)) u_add4 (
        .a   (a4),
        .b   (b4),
        .sum (sum4),
        .cout(cout4)
    );

    // 8-bit adder instance (default WIDTH=8)
    generic_adder #(.WIDTH(8)) u_add8 (
        .a   (a8),
        .b   (b8),
        .sum (sum8),
        .cout(cout8)
    );

    // 16-bit adder instance
    generic_adder #(.WIDTH(16)) u_add16 (
        .a   (a16),
        .b   (b16),
        .sum (sum16),
        .cout(cout16)
    );

    initial begin
        a4=4'd9;    b4=4'd7;    #10;
        $display("4-bit:  %0d + %0d = %0d cout=%b", a4, b4, sum4, cout4);

        a8=8'd200;  b8=8'd100;  #10;
        $display("8-bit:  %0d + %0d = %0d cout=%b", a8, b8, sum8, cout8);

        a16=16'd60000; b16=16'd10000; #10;
        $display("16-bit: %0d + %0d = %0d cout=%b", a16, b16, sum16, cout16);
        $finish;
    end
endmodule
