// Testbench: tb_Traffic_Light_FSM
// Run: iverilog -o sim tb_Traffic_Light_FSM.v 04_Traffic_Light_FSM.v && vvp sim

`timescale 1ns/1ps

module tb_Traffic_Light_FSM;
    reg        clk, rst;
    wire [1:0] light;

    // Short timers for simulation
    traffic_light_fsm #(.RED_CNT(4), .GREEN_CNT(3), .YELLOW_CNT(2)) uut (
        .clk(clk), .rst(rst), .light(light)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    // Light name function
    function [47:0] light_name;
        input [1:0] l;
        case (l)
            2'b00: light_name = "RED   ";
            2'b01: light_name = "GREEN ";
            2'b10: light_name = "YELLOW";
            default: light_name = "??????";
        endcase
    endfunction

    integer i;
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_Traffic_Light_FSM);

        rst = 1; @(posedge clk); #1; rst = 0;
        $display("Cycle | Light");
        $display("------+-------");

        for (i = 0; i < 30; i = i + 1) begin
            @(posedge clk); #1;
            $display(" %4d | %s", i, light_name(light));
        end
        $finish;
    end
endmodule
