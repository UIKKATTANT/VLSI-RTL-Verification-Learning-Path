// Module: traffic_light_fsm
// Description: 4-state traffic light controller (Moore FSM)
//   States: RED -> GREEN -> YELLOW -> RED ...
//   Timer counts up to a threshold then transitions.
// Synthesizable: Yes

`timescale 1ns/1ps

module traffic_light_fsm #(
    parameter RED_CNT    = 4'd10,
    parameter GREEN_CNT  = 4'd8,
    parameter YELLOW_CNT = 4'd3
)(
    input  wire       clk,
    input  wire       rst,
    output reg  [1:0] light  // 2'b00=RED, 2'b01=GREEN, 2'b10=YELLOW
);
    localparam RED    = 2'b00;
    localparam GREEN  = 2'b01;
    localparam YELLOW = 2'b10;

    reg [1:0]  state;
    reg [3:0]  timer;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= RED;
            timer <= 4'd0;
            light <= 2'b00;
        end else begin
            timer <= timer + 4'd1;
            case (state)
                RED: begin
                    light <= 2'b00;
                    if (timer == RED_CNT - 1) begin
                        state <= GREEN;
                        timer <= 4'd0;
                    end
                end
                GREEN: begin
                    light <= 2'b01;
                    if (timer == GREEN_CNT - 1) begin
                        state <= YELLOW;
                        timer <= 4'd0;
                    end
                end
                YELLOW: begin
                    light <= 2'b10;
                    if (timer == YELLOW_CNT - 1) begin
                        state <= RED;
                        timer <= 4'd0;
                    end
                end
                default: begin
                    state <= RED;
                    timer <= 4'd0;
                end
            endcase
        end
    end
endmodule
