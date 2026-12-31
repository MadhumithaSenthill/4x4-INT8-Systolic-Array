`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.07.2026 10:44:48
// Design Name: 
// Module Name: controller
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



module controller #(
    parameter TOTAL_CYCLES = 10
)(
    input clk,
    input reset,
    input start,
    output reg enable,
    output reg done
);

localparam IDLE = 2'b00;
localparam RUN  = 2'b01;
localparam FINISH = 2'b10;

reg [1:0] state;
reg [3:0] counter;

always @(posedge clk) begin

    if (reset) begin
        state   <= IDLE;
        counter <= 0;
    end

    else begin
case (state)
        IDLE: begin
            enable = 0;
            done = 0;
        end

        RUN: begin
            enable = 1;
            done = 0;
        end

        FINISH: begin
            enable = 0;
            done = 1;
        end

        default: begin
            enable = 0;
            done = 0;
        end

    endcase
  end
endmodule
