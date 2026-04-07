// Testbench: tb_Counter
// Tests 8-bit counter: reset, enable, count-up, overflow
// Run: iverilog -o sim tb_Counter.v 03_Counter_8bit.v && vvp sim

`timescale 1ns/1ps

module tb_Counter;
    reg        clk, rst, en;
    wire [7:0] count;
    integer    errors;

    counter_8bit uut (.clk(clk), .rst(rst), .en(en), .count(count));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_Counter);
    end

    initial begin
        errors = 0;
        rst = 1; en = 0;
        @(posedge clk); #1;
        if (count !== 8'd0) begin $display("FAIL reset"); errors=errors+1; end
        else $display("PASS: reset -> count=0");

        rst = 0; en = 0;
        @(posedge clk); #1;
        if (count !== 8'd0) begin $display("FAIL: count should hold when en=0"); errors=errors+1; end
        else $display("PASS: en=0 hold -> count=0");

        en = 1;
        repeat(5) @(posedge clk);
        #1;
        if (count !== 8'd5) begin $display("FAIL: count after 5 clocks = %0d", count); errors=errors+1; end
        else $display("PASS: count=5 after 5 clocks");

        // Test reset mid-count
        rst = 1; @(posedge clk); #1; rst = 0;
        if (count !== 8'd0) begin $display("FAIL: mid-count reset"); errors=errors+1; end
        else $display("PASS: mid-count reset -> 0");

        // Count to overflow (255 -> 0)
        en = 1;
        repeat(256) @(posedge clk);
        #1;
        if (count !== 8'd0) begin $display("FAIL: overflow, count=%0d", count); errors=errors+1; end
        else $display("PASS: overflow wraps to 0");

        if (errors == 0) $display("ALL TESTS PASSED");
        else $display("%0d TEST(S) FAILED", errors);
        $finish;
    end
endmodule
