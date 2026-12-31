`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.07.2026 10:03:08
// Design Name: 
// Module Name: pe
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

