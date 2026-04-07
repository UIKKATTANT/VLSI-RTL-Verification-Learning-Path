// Module: shift_register
// Description: Parameterized shift register supporting SISO, SIPO, PISO modes
//   MODE 0 = SISO  : serial in, serial out
//   MODE 1 = SIPO  : serial in, parallel out
//   MODE 2 = PISO  : parallel in, serial out (load then shift)
// Synthesizable: Yes

`timescale 1ns/1ps

module shift_register #(
    parameter WIDTH = 8,
    parameter MODE  = 0   // 0=SISO, 1=SIPO, 2=PISO
)(
    input  wire             clk,
    input  wire             rst,
    input  wire             load,      // PISO: load parallel data
    input  wire             shift_en,  // shift enable
    input  wire             serial_in, // SISO/SIPO serial input
    input  wire [WIDTH-1:0] par_in,    // PISO parallel input
    output wire             serial_out,
    output wire [WIDTH-1:0] par_out
);
    reg [WIDTH-1:0] reg_data;

    always @(posedge clk) begin
        if (rst) begin
            reg_data <= {WIDTH{1'b0}};
        end else if (MODE == 2 && load) begin
            reg_data <= par_in;
        end else if (shift_en) begin
            reg_data <= {serial_in, reg_data[WIDTH-1:1]};  // shift right
        end
    end

    assign serial_out = reg_data[0];
    assign par_out    = reg_data;
endmodule

// Self-test for SISO mode
module tb_shift_register;
    reg        clk, rst, load, shift_en, serial_in;
    reg  [7:0] par_in;
    wire       serial_out;
    wire [7:0] par_out;
    integer    i;

    shift_register #(.WIDTH(8), .MODE(0)) uut (
        .clk(clk), .rst(rst), .load(load), .shift_en(shift_en),
        .serial_in(serial_in), .par_in(par_in),
        .serial_out(serial_out), .par_out(par_out)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst = 1; load = 0; shift_en = 0; serial_in = 0; par_in = 0;
        @(posedge clk); #1; rst = 0;

        // Shift in 8'b10110010 LSB first
        shift_en = 1;
        for (i = 0; i < 8; i = i + 1) begin
            serial_in = 8'b10110010 >> i & 1;
            @(posedge clk); #1;
        end
        shift_en = 0;
        $display("SISO: par_out=%b (expect 10110010)", par_out);
        $finish;
    end
endmodule
