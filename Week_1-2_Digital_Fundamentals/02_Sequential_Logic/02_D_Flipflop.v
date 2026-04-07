// Module: d_ff_sync_rst, d_ff_async_rst
// Description: D flip-flop with synchronous and asynchronous reset
// Synthesizable: Yes

`timescale 1ns/1ps

// Variant 1: Synchronous reset (preferred for FPGA)
module d_ff_sync_rst (
    input  wire clk,
    input  wire rst,   // active-high synchronous reset
    input  wire d,
    output reg  q
);
    always @(posedge clk) begin
        if (rst)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule

// Variant 2: Asynchronous reset (common in ASIC)
module d_ff_async_rst (
    input  wire clk,
    input  wire rst_n, // active-low asynchronous reset
    input  wire d,
    output reg  q
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule

// Self-test
module tb_d_ff;
    reg clk, rst, rst_n, d;
    wire q_sync, q_async;

    d_ff_sync_rst  u_sync  (.clk(clk), .rst(rst),   .d(d), .q(q_sync));
    d_ff_async_rst u_async (.clk(clk), .rst_n(rst_n), .d(d), .q(q_async));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $display("D Flip-Flop Test");
        rst = 1; rst_n = 0; d = 0;
        @(posedge clk); #1;
        $display("After reset: q_sync=%b q_async=%b (expect 0 0)", q_sync, q_async);

        rst = 0; rst_n = 1; d = 1;
        @(posedge clk); #1;
        $display("d=1, clk edge: q_sync=%b q_async=%b (expect 1 1)", q_sync, q_async);

        d = 0;
        @(posedge clk); #1;
        $display("d=0, clk edge: q_sync=%b q_async=%b (expect 0 0)", q_sync, q_async);

        $finish;
    end
endmodule
