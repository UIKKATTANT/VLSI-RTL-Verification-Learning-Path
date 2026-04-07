// Module: vending_machine
// Description: Simple vending machine FSM (15-cent item, accepts 5 and 10 cent coins)
// Synthesizable: Yes

`timescale 1ns/1ps

module vending_machine (
    input  wire clk,
    input  wire rst,
    input  wire coin5,    // 5-cent coin inserted
    input  wire coin10,   // 10-cent coin inserted
    output reg  dispense, // item dispensed
    output reg  change    // 5-cent change returned
);
    localparam IDLE   = 2'd0;
    localparam GOT5   = 2'd1;
    localparam GOT10  = 2'd2;
    localparam VEND   = 2'd3;

    reg [1:0] state;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state    <= IDLE;
            dispense <= 0;
            change   <= 0;
        end else begin
            dispense <= 0;
            change   <= 0;
            case (state)
                IDLE: begin
                    if (coin5)       state <= GOT5;
                    else if (coin10) state <= GOT10;
                end
                GOT5: begin
                    if (coin5)       state <= GOT10;
                    else if (coin10) begin
                        state    <= IDLE;
                        dispense <= 1;
                    end
                end
                GOT10: begin
                    if (coin5) begin
                        state    <= IDLE;
                        dispense <= 1;
                    end else if (coin10) begin
                        state    <= IDLE;
                        dispense <= 1;
                        change   <= 1;  // 20 - 15 = 5 cents change
                    end
                end
                default: state <= IDLE;
            endcase
        end
    end
endmodule
