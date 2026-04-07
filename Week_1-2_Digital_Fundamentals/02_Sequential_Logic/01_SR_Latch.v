// Module: sr_latch
// Description: SR latch — NOR-gate implementation (behavioral)
// Synthesizable: Yes — but latches should be avoided in RTL design
// NOTE: This is shown for educational purposes only.
//       SR latches can cause hold-time issues and metastability.
//       Use D flip-flops instead.

`timescale 1ns/1ps

module sr_latch (
    input  wire s,   // Set
    input  wire r,   // Reset
    output reg  q,
    output wire q_n
);
    assign q_n = ~q;

    always @(*) begin
        if (s && r)
            q = 1'bx;   // Forbidden state: both S and R active
        else if (s)
            q = 1'b1;
        else if (r)
            q = 1'b0;
        // else: hold (no change)
    end
endmodule

// Quick self-test
module tb_sr_latch;
    reg  s, r;
    wire q, q_n;

    sr_latch uut (.s(s), .r(r), .q(q), .q_n(q_n));

    initial begin
        $display("SR Latch Test");
        $display("S R | Q  Q_n");
        s=0; r=0; #10; $display("%b %b | %b  %b  (hold)", s, r, q, q_n);
        s=1; r=0; #10; $display("%b %b | %b  %b  (set)", s, r, q, q_n);
        s=0; r=0; #10; $display("%b %b | %b  %b  (hold)", s, r, q, q_n);
        s=0; r=1; #10; $display("%b %b | %b  %b  (reset)", s, r, q, q_n);
        s=0; r=0; #10; $display("%b %b | %b  %b  (hold)", s, r, q, q_n);
        s=1; r=1; #10; $display("%b %b | %b  %b  (forbidden - X)", s, r, q, q_n);
        $finish;
    end
endmodule
