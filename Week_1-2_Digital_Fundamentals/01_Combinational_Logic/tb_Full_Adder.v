// Testbench: tb_Full_Adder
// Tests all 8 input combinations of the full adder
// Run: iverilog -o sim tb_Full_Adder.v 04_Full_Adder.v && vvp sim

`timescale 1ns/1ps

module tb_Full_Adder;
    reg  a, b, cin;
    wire sum, cout;

    full_adder uut (
        .a   (a),
        .b   (b),
        .cin (cin),
        .sum (sum),
        .cout(cout)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_Full_Adder);
    end

    integer errors;
    initial errors = 0;

    task check;
        input exp_sum, exp_cout;
        begin
            #10;
            if (sum !== exp_sum || cout !== exp_cout) begin
                $display("FAIL: a=%b b=%b cin=%b => sum=%b cout=%b (expected sum=%b cout=%b)",
                         a, b, cin, sum, cout, exp_sum, exp_cout);
                errors = errors + 1;
            end else begin
                $display("PASS: a=%b b=%b cin=%b => sum=%b cout=%b",
                         a, b, cin, sum, cout);
            end
        end
    endtask

    initial begin
        $display("=== Full Adder Test ===");
        a=0; b=0; cin=0; check(0, 0);
        a=0; b=0; cin=1; check(1, 0);
        a=0; b=1; cin=0; check(1, 0);
        a=0; b=1; cin=1; check(0, 1);
        a=1; b=0; cin=0; check(1, 0);
        a=1; b=0; cin=1; check(0, 1);
        a=1; b=1; cin=0; check(0, 1);
        a=1; b=1; cin=1; check(1, 1);

        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("%0d TEST(S) FAILED", errors);
        $finish;
    end
endmodule
