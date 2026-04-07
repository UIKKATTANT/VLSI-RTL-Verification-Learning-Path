// Module: basic_mux
// Description: A simple 2-to-1 MUX — used as the building block for
//   instantiation examples in this folder.
// Synthesizable: Yes

`timescale 1ns/1ps

module basic_mux #(
    parameter WIDTH = 1
)(
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    input  wire             sel,
    output wire [WIDTH-1:0] y
);
    assign y = sel ? b : a;
endmodule
