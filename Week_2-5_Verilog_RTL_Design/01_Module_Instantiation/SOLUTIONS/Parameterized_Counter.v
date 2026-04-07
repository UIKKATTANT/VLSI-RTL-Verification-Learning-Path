// Solution: Parameterized counter — two instances (4-bit and 8-bit)
// Synthesizable: Yes

`timescale 1ns/1ps

module param_counter #(
    parameter WIDTH = 8
)(
    input  wire             clk,
    input  wire             rst,
    input  wire             en,
    output reg  [WIDTH-1:0] count
);
    always @(posedge clk) begin
        if (rst)  count <= {WIDTH{1'b0}};
        else if (en) count <= count + 1'b1;
    end
endmodule

module tb_param_counter;
    reg  clk, rst, en;
    wire [3:0] cnt4;
    wire [7:0] cnt8;

    param_counter #(.WIDTH(4)) u4 (.clk(clk), .rst(rst), .en(en), .count(cnt4));
    param_counter #(.WIDTH(8)) u8 (.clk(clk), .rst(rst), .en(en), .count(cnt8));

    initial clk = 0;
    always #5 clk = ~clk;

    integer i;
    initial begin
        rst=1; en=0; @(posedge clk); #1; rst=0; en=1;
        for (i=0; i<5; i=i+1) begin
            @(posedge clk); #1;
            $display("4-bit=%0d  8-bit=%0d", cnt4, cnt8);
        end
        $finish;
    end
endmodule
