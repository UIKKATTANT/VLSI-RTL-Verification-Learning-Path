// Module: decoder_3to8
// Description: 3-to-8 decoder with active-high enable
// Synthesizable: Yes

`timescale 1ns/1ps

module decoder_3to8 (
    input  wire [2:0] in,
    input  wire       en,
    output reg  [7:0] out
);
    always @(*) begin
        if (!en) begin
            out = 8'b0;
        end else begin
            out = 8'b0;
            out[in] = 1'b1;
        end
    end
endmodule

// Self-test
module tb_decoder_3to8;
    reg  [2:0] in;
    reg        en;
    wire [7:0] out;
    integer    i;

    decoder_3to8 uut (.in(in), .en(en), .out(out));

    initial begin
        en = 0; in = 0; #10;
        $display("en=0: out=%b (expect 00000000)", out);
        en = 1;
        for (i = 0; i < 8; i = i + 1) begin
            in = i[2:0]; #10;
            $display("en=1 in=%0d: out=%b", in, out);
        end
        $finish;
    end
endmodule
