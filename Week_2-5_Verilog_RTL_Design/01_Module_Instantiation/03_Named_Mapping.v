// Module: named_mapping_example
// Description: Demonstrates named port mapping — the recommended style.
//   Port order in instantiation does not need to match declaration order.
//   This makes code more readable and less error-prone.
// Synthesizable: Yes

`timescale 1ns/1ps

module basic_mux_named #(
    parameter WIDTH = 1
)(
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    input  wire             sel,
    output wire [WIDTH-1:0] y
);
    assign y = sel ? b : a;
endmodule

// Parent module using NAMED mapping
module named_mapping_example (
    input  wire [3:0] data_a,
    input  wire [3:0] data_b,
    input  wire       select,
    output wire [3:0] result
);
    // Named: .port_name(signal_name) — order is flexible
    basic_mux_named #(.WIDTH(4)) u_mux (
        .y  (result),    // can be in any order
        .sel(select),
        .a  (data_a),
        .b  (data_b)
    );
endmodule

// Self-test
module tb_named;
    reg  [3:0] a, b;
    reg        sel;
    wire [3:0] y;

    named_mapping_example uut (.data_a(a), .data_b(b), .select(sel), .result(y));

    initial begin
        a=4'hC; b=4'hD; sel=0; #10;
        $display("sel=0: y=%h (expect C)", y);
        sel=1; #10;
        $display("sel=1: y=%h (expect D)", y);
        $finish;
    end
endmodule
