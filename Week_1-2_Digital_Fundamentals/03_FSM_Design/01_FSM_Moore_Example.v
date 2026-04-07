// Module: seq_det_moore
// Description: Sequence detector for "101" — Moore FSM
//   Output 'det' goes high for one cycle AFTER the last bit of "101" is detected.
// Synthesizable: Yes

`timescale 1ns/1ps

module seq_det_moore (
    input  wire clk,
    input  wire rst,
    input  wire in,
    output reg  det
);
    // State encoding
    localparam S0 = 2'd0;  // Idle / no match
    localparam S1 = 2'd1;  // Got '1'
    localparam S2 = 2'd2;  // Got '10'
    localparam S3 = 2'd3;  // Got '101' — output high

    reg [1:0] state, next_state;

    // Process 1: State register
    always @(posedge clk or posedge rst) begin
        if (rst) state <= S0;
        else     state <= next_state;
    end

    // Process 2: Next-state logic
    always @(*) begin
        next_state = S0;  // default
        case (state)
            S0: next_state = in ? S1 : S0;
            S1: next_state = in ? S1 : S2;
            S2: next_state = in ? S3 : S0;
            S3: next_state = in ? S1 : S2;  // overlapping: reuse '1' or '10'
        endcase
    end

    // Output logic (Moore: depends only on state)
    always @(*) begin
        det = (state == S3) ? 1'b1 : 1'b0;
    end
endmodule

// Self-test: apply sequence 1 0 1 1 0 1
module tb_seq_det_moore;
    reg  clk, rst, in;
    wire det;

    seq_det_moore uut (.clk(clk), .rst(rst), .in(in), .det(det));
    initial clk = 0;
    always #5 clk = ~clk;

    task apply_bit;
        input b;
        begin
            in = b; @(posedge clk); #1;
            $display("in=%b state_out det=%b", in, det);
        end
    endtask

    initial begin
        rst = 1; in = 0; @(posedge clk); #1; rst = 0;
        $display("=== Moore Sequence Detector: 101 ===");
        apply_bit(1);  // got 1
        apply_bit(0);  // got 10
        apply_bit(1);  // got 101 -> det=1 next cycle
        apply_bit(1);  // overlap: starts new pattern
        apply_bit(0);
        apply_bit(1);  // second detection
        $finish;
    end
endmodule
