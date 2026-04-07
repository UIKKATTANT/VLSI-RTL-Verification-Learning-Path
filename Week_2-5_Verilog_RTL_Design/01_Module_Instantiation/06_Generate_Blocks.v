// Module: generate_example
// Description: Using generate-for to instantiate an array of modules.
//   Avoids manually writing N repetitive instantiations.
// Synthesizable: Yes

`timescale 1ns/1ps

// Leaf module: 1-bit full adder
module fa_gen (
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire cout
);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

// Parameterized N-bit adder using generate
module adder_Nbit #(
    parameter N = 8
)(
    input  wire [N-1:0] a,
    input  wire [N-1:0] b,
    input  wire         cin,
    output wire [N-1:0] sum,
    output wire         cout
);
    wire [N:0] carry;
    assign carry[0] = cin;
    assign cout     = carry[N];

    genvar i;
    generate
        for (i = 0; i < N; i = i + 1) begin : adder_stage
            fa_gen fa_inst (
                .a   (a[i]),
                .b   (b[i]),
                .cin (carry[i]),
                .sum (sum[i]),
                .cout(carry[i+1])
            );
        end
    endgenerate
endmodule

// Testbench — test 4-bit and 8-bit instances
module tb_generate;
    // 4-bit instance
    reg  [3:0] a4, b4;
    wire [3:0] sum4;
    wire       cout4;

    adder_Nbit #(.N(4)) u4 (.a(a4), .b(b4), .cin(1'b0), .sum(sum4), .cout(cout4));

    // 8-bit instance
    reg  [7:0] a8, b8;
    wire [7:0] sum8;
    wire       cout8;

    adder_Nbit #(.N(8)) u8 (.a(a8), .b(b8), .cin(1'b0), .sum(sum8), .cout(cout8));

    initial begin
        a4=4'd5; b4=4'd3; #10;
        $display("4-bit 5+3=%0d cout=%b (expect 8)", {cout4,sum4}, cout4);

        a8=8'd150; b8=8'd110; #10;
        $display("8-bit 150+110=%0d cout=%b (expect 260)", {cout8,sum8}, cout8);

        $finish;
    end
endmodule
