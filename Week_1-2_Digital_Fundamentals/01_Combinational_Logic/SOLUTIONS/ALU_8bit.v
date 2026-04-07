// Module: alu_8bit
// Description: Simple 8-bit ALU with 8 operations
// Synthesizable: Yes

`timescale 1ns/1ps

module alu_8bit (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire [2:0] op,
    output reg  [7:0] result,
    output wire       zero
);
    // op encoding
    localparam ADD  = 3'b000;
    localparam SUB  = 3'b001;
    localparam AND  = 3'b010;
    localparam OR   = 3'b011;
    localparam XOR  = 3'b100;
    localparam NOTA = 3'b101;
    localparam SHL  = 3'b110;
    localparam SHR  = 3'b111;

    always @(*) begin
        case (op)
            ADD:  result = a + b;
            SUB:  result = a - b;
            AND:  result = a & b;
            OR:   result = a | b;
            XOR:  result = a ^ b;
            NOTA: result = ~a;
            SHL:  result = a << 1;
            SHR:  result = a >> 1;
            default: result = 8'bx;
        endcase
    end

    assign zero = (result == 8'b0);
endmodule

module tb_alu_8bit;
    reg  [7:0] a, b;
    reg  [2:0] op;
    wire [7:0] result;
    wire       zero;
    integer    errors;

    alu_8bit uut (.a(a), .b(b), .op(op), .result(result), .zero(zero));

    initial begin
        errors = 0;
        a = 8'd10; b = 8'd3;

        op = 3'b000; #10; if (result !== 8'd13) begin $display("FAIL ADD"); errors=errors+1; end else $display("PASS ADD: %0d", result);
        op = 3'b001; #10; if (result !== 8'd7)  begin $display("FAIL SUB"); errors=errors+1; end else $display("PASS SUB: %0d", result);
        op = 3'b010; #10; if (result !== (8'd10&8'd3)) begin $display("FAIL AND"); errors=errors+1; end else $display("PASS AND: %b", result);
        op = 3'b011; #10; if (result !== (8'd10|8'd3)) begin $display("FAIL OR");  errors=errors+1; end else $display("PASS OR: %b", result);
        op = 3'b100; #10; if (result !== (8'd10^8'd3)) begin $display("FAIL XOR"); errors=errors+1; end else $display("PASS XOR: %b", result);
        op = 3'b101; #10; if (result !== ~8'd10)       begin $display("FAIL NOT"); errors=errors+1; end else $display("PASS NOT: %b", result);
        op = 3'b110; #10; if (result !== 8'd20)        begin $display("FAIL SHL"); errors=errors+1; end else $display("PASS SHL: %0d", result);
        op = 3'b111; #10; if (result !== 8'd5)         begin $display("FAIL SHR"); errors=errors+1; end else $display("PASS SHR: %0d", result);

        // Test zero flag
        a = 8'd5; b = 8'd5; op = 3'b001; #10;
        if (zero !== 1) begin $display("FAIL zero flag"); errors=errors+1; end
        else $display("PASS zero flag (5-5=0)");

        if (errors==0) $display("ALL TESTS PASSED");
        else $display("%0d FAILED", errors);
        $finish;
    end
endmodule
