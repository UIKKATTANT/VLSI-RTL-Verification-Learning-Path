// Module: counter_8bit
// Description: 8-bit up counter with synchronous reset and enable
// Synthesizable: Yes

`timescale 1ns/1ps

module counter_8bit (
    input  wire       clk,
    input  wire       rst,    // synchronous active-high reset
    input  wire       en,     // count enable
    output reg  [7:0] count
);
    always @(posedge clk) begin
        if (rst)
            count <= 8'd0;
        else if (en)
            count <= count + 8'd1;
        // else: hold
    end
endmodule
