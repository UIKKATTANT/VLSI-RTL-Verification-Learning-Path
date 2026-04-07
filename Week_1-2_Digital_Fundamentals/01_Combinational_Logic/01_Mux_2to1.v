// Module: mux_2to1
// Description: 2-to-1 multiplexer — continuous assign and always styles
// Synthesizable: Yes

`timescale 1ns/1ps

// Style 1: continuous assignment
module mux_2to1_assign (
    input  wire a,
    input  wire b,
    input  wire sel,
    output wire y
);
    assign y = sel ? b : a;
endmodule

// Style 2: always @(*)
module mux_2to1_always (
    input  wire a,
    input  wire b,
    input  wire sel,
    output reg  y
);
    always @(*) begin
        if (sel)
            y = b;
        else
            y = a;
    end
endmodule

// Self-test (no separate testbench needed)
module tb_mux_2to1;
    reg  a, b, sel;
    wire y_assign, y_always;

    mux_2to1_assign u_assign (.a(a), .b(b), .sel(sel), .y(y_assign));
    mux_2to1_always u_always (.a(a), .b(b), .sel(sel), .y(y_always));

    initial begin
        $display("sel a b | y_assign y_always");
        {sel, a, b} = 3'b0_0_0; #10;
        $display("  %b  %b %b |    %b        %b", sel, a, b, y_assign, y_always);
        {sel, a, b} = 3'b0_1_0; #10;
        $display("  %b  %b %b |    %b        %b", sel, a, b, y_assign, y_always);
        {sel, a, b} = 3'b1_0_1; #10;
        $display("  %b  %b %b |    %b        %b", sel, a, b, y_assign, y_always);
        {sel, a, b} = 3'b1_1_0; #10;
        $display("  %b  %b %b |    %b        %b", sel, a, b, y_assign, y_always);
        $finish;
    end
endmodule
