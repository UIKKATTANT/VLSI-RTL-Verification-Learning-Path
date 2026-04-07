// Module: updown_counter
// Description: 8-bit up/down counter with enable and synchronous reset
// Synthesizable: Yes

`timescale 1ns/1ps

module updown_counter (
    input  wire       clk,
    input  wire       rst,
    input  wire       en,
    input  wire       dir,   // 1 = up, 0 = down
    output reg  [7:0] count
);
    always @(posedge clk) begin
        if (rst)
            count <= 8'd0;
        else if (en)
            count <= dir ? count + 8'd1 : count - 8'd1;
    end
endmodule

module tb_updown_counter;
    reg clk, rst, en, dir;
    wire [7:0] count;

    updown_counter uut (.clk(clk), .rst(rst), .en(en), .dir(dir), .count(count));
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst=1; en=0; dir=1; @(posedge clk); #1; rst=0;
        en=1; dir=1;
        repeat(5) @(posedge clk); #1;
        $display("Up count=5: %0d (expect 5)", count);
        dir=0;
        repeat(3) @(posedge clk); #1;
        $display("Down count=2: %0d (expect 2)", count);
        $finish;
    end
endmodule
