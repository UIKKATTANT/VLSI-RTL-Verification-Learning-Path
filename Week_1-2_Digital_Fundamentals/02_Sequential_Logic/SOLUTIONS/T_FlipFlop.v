// Module: t_ff
// Description: T flip-flop with synchronous reset
// Synthesizable: Yes

`timescale 1ns/1ps

module t_ff (
    input  wire clk,
    input  wire rst,
    input  wire t,
    output reg  q
);
    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else if (t)
            q <= ~q;
        // else hold
    end
endmodule

module tb_t_ff;
    reg clk, rst, t;
    wire q;

    t_ff uut (.clk(clk), .rst(rst), .t(t), .q(q));
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst = 1; t = 0; @(posedge clk); #1;
        $display("After reset: q=%b (expect 0)", q);
        rst = 0; t = 1;
        repeat(4) begin
            @(posedge clk); #1;
            $display("t=1 toggle: q=%b", q);
        end
        t = 0;
        @(posedge clk); #1;
        $display("t=0 hold: q=%b", q);
        $finish;
    end
endmodule
