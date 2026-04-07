// Module: seq_det_mealy
// Description: Sequence detector for "101" — Mealy FSM
//   Output 'det' goes high in the SAME cycle the last bit of "101" arrives.
//   Responds one cycle earlier than Moore equivalent.
// Synthesizable: Yes

`timescale 1ns/1ps

module seq_det_mealy (
    input  wire clk,
    input  wire rst,
    input  wire in,
    output reg  det    // combinational output
);
    localparam S0 = 2'd0;
    localparam S1 = 2'd1;  // Got '1'
    localparam S2 = 2'd2;  // Got '10'

    reg [1:0] state, next_state;

    // State register
    always @(posedge clk or posedge rst) begin
        if (rst) state <= S0;
        else     state <= next_state;
    end

    // Next-state + output (Mealy: output depends on state AND input)
    always @(*) begin
        next_state = S0;
        det = 1'b0;
        case (state)
            S0: begin
                if (in) next_state = S1;
            end
            S1: begin
                if (!in) next_state = S2;
                else     next_state = S1;
            end
            S2: begin
                if (in) begin
                    next_state = S1;  // overlap: reuse the '1'
                    det = 1'b1;       // output in same cycle as last bit
                end
            end
        endcase
    end
endmodule

module tb_seq_det_mealy;
    reg  clk, rst, in;
    wire det;

    seq_det_mealy uut (.clk(clk), .rst(rst), .in(in), .det(det));
    initial clk = 0;
    always #5 clk = ~clk;

    // For Mealy FSM: show output BEFORE clock edge (combinational output settles with input)
    task apply_bit;
        input b;
        begin
            in = b; #2;  // let combinational output settle
            $display("in=%b det=%b", b, det);
            @(posedge clk); #1;  // then advance state
        end
    endtask

    initial begin
        rst = 1; in = 0; @(posedge clk); #1; rst = 0;
        $display("=== Mealy Sequence Detector: 101 ===");
        apply_bit(1);
        apply_bit(0);
        apply_bit(1);   // det=1 here (same cycle, combinational)
        apply_bit(1);
        apply_bit(0);
        apply_bit(1);   // second detection
        $finish;
    end
endmodule
