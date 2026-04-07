// Module: fsm_onehot
// Description: Sequence detector "101" using one-hot encoding
//   One-hot: exactly one state bit is '1' at any time.
//   Preferred in FPGAs for fastest decode.
// Synthesizable: Yes

`timescale 1ns/1ps

module fsm_onehot (
    input  wire clk,
    input  wire rst,
    input  wire in,
    output wire det
);
    // One-hot state bits
    reg [3:0] state;
    localparam S0 = 4'b0001;
    localparam S1 = 4'b0010;  // Got '1'
    localparam S2 = 4'b0100;  // Got '10'
    localparam S3 = 4'b1000;  // Got '101'

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= S0;
        end else begin
            case (1'b1)  // one-hot: check which bit is set
                state[0]: state <= in ? S1 : S0;
                state[1]: state <= in ? S1 : S2;
                state[2]: state <= in ? S3 : S0;
                state[3]: state <= in ? S1 : S2;
                default:  state <= S0;
            endcase
        end
    end

    assign det = state[3];
endmodule

module tb_fsm_onehot;
    reg  clk, rst, in;
    wire det;

    fsm_onehot uut (.clk(clk), .rst(rst), .in(in), .det(det));
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst=1; in=0; @(posedge clk); #1; rst=0;
        $display("=== One-Hot FSM Sequence Detector ===");
        in=1; @(posedge clk); #1; $display("in=1 det=%b", det);
        in=0; @(posedge clk); #1; $display("in=0 det=%b", det);
        in=1; @(posedge clk); #1; $display("in=1 det=%b (expect 1)", det);
        in=1; @(posedge clk); #1; $display("in=1 det=%b", det);
        in=0; @(posedge clk); #1; $display("in=0 det=%b", det);
        in=1; @(posedge clk); #1; $display("in=1 det=%b (expect 1)", det);
        $finish;
    end
endmodule
