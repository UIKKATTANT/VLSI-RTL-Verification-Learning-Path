// Module: mux_4to1
// Description: 4-to-1 multiplexer — parameterized data width
// Synthesizable: Yes

`timescale 1ns/1ps

module mux_4to1 #(
    parameter WIDTH = 1
)(
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    input  wire [WIDTH-1:0] c,
    input  wire [WIDTH-1:0] d,
    input  wire [1:0]       sel,
    output reg  [WIDTH-1:0] y
);
    always @(*) begin
        case (sel)
            2'b00: y = a;
            2'b01: y = b;
            2'b10: y = c;
            2'b11: y = d;
            default: y = {WIDTH{1'bx}};
        endcase
    end
endmodule

// Self-test
module tb_mux_4to1;
    reg  [3:0] a, b, c, d;
    reg  [1:0] sel;
    wire [3:0] y;

    mux_4to1 #(.WIDTH(4)) uut (.a(a), .b(b), .c(c), .d(d), .sel(sel), .y(y));

    initial begin
        a = 4'hA; b = 4'hB; c = 4'hC; d = 4'hD;
        sel = 2'b00; #10; $display("sel=00 y=%h (expect A)", y);
        sel = 2'b01; #10; $display("sel=01 y=%h (expect B)", y);
        sel = 2'b10; #10; $display("sel=10 y=%h (expect C)", y);
        sel = 2'b11; #10; $display("sel=11 y=%h (expect D)", y);
        $finish;
    end
endmodule
