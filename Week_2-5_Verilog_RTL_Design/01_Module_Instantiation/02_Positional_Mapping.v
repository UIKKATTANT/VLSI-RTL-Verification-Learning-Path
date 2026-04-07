// Module: positional_mapping_example
// Description: Demonstrates positional port mapping.
//   NOTE: Positional mapping is error-prone. Named mapping is preferred.
// Synthesizable: Yes

`timescale 1ns/1ps

// Re-declare basic_mux inline for this example
module basic_mux_pos #(
    parameter WIDTH = 1
)(
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    input  wire             sel,
    output wire [WIDTH-1:0] y
);
    assign y = sel ? b : a;
endmodule

// Parent module using POSITIONAL mapping
module positional_mapping_example (
    input  wire [3:0] data_a,
    input  wire [3:0] data_b,
    input  wire       select,
    output wire [3:0] result
);
    // Positional: order must match module port declaration exactly
    // Port order: a, b, sel, y
    basic_mux_pos #(.WIDTH(4)) u_mux (data_a, data_b, select, result);
    //                                   ^       ^       ^       ^
    //                                   a       b      sel      y
endmodule

// Self-test
module tb_positional;
    reg  [3:0] a, b;
    reg        sel;
    wire [3:0] y;

    positional_mapping_example uut (a, b, sel, y);

    initial begin
        a=4'hA; b=4'hB; sel=0; #10;
        $display("sel=0: y=%h (expect A)", y);
        sel=1; #10;
        $display("sel=1: y=%h (expect B)", y);
        $finish;
    end
endmodule
