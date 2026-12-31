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

module pe(
    input clk,
    input reset,
    input enable,

    input valid_a_in,
    input valid_b_in,

    input [7:0] A_in,
    input [7:0] B_in,

    output reg valid_a_out,
    output reg valid_b_out,

    output reg [7:0] A_out,
    output reg [7:0] B_out,

    output reg [15:0] result
);

always @(posedge clk) begin

    if (reset) begin
        A_out <= 0;
        B_out <= 0;

        valid_a_out <= 0;
        valid_b_out <= 0;

        result <= 0;
    end

    else if (enable) begin

        A_out <= A_in;
        B_out <= B_in;

        valid_a_out <= valid_a_in;
        valid_b_out <= valid_b_in;

        if (valid_a_in && valid_b_in)
            result <= result + (A_in * B_in);

    end

end

endmodule
      
