`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.07.2026 10:24:29
// Design Name: 
// Module Name: systolic_4x4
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
//////////////////////////////////////////////////////////////////////////////
module systolic_4x4(
    input clk,
    input reset,
    input enable,

    input [7:0] A11,A12,A13,A14,
    input [7:0] A21,A22,A23,A24,
    input [7:0] A31,A32,A33,A34,
    input [7:0] A41,A42,A43,A44,

    input [7:0] B11,B12,B13,B14,
    input [7:0] B21,B22,B23,B24,
    input [7:0] B31,B32,B33,B34,
    input [7:0] B41,B42,B43,B44,

    output [15:0] C11,C12,C13,C14,
    output [15:0] C21,C22,C23,C24,
    output [15:0] C31,C32,C33,C34,
    output [15:0] C41,C42,C43,C44
);

// Store the input matrices
wire [7:0] A_matrix [0:3][0:3];
wire [7:0] B_matrix [0:3][0:3];
assign A_matrix[0][0]=A11;
assign A_matrix[0][1]=A12;
assign A_matrix[0][2]=A13;
assign A_matrix[0][3]=A14;

assign A_matrix[1][0]=A21;
assign A_matrix[1][1]=A22;
assign A_matrix[1][2]=A23;
assign A_matrix[1][3]=A24;

assign A_matrix[2][0]=A31;
assign A_matrix[2][1]=A32;
assign A_matrix[2][2]=A33;
assign A_matrix[2][3]=A34;

assign A_matrix[3][0]=A41;
assign A_matrix[3][1]=A42;
assign A_matrix[3][2]=A43;
assign A_matrix[3][3]=A44;

assign B_matrix[0][0]=B11;
assign B_matrix[0][1]=B12;
assign B_matrix[0][2]=B13;
assign B_matrix[0][3]=B14;
assign B_matrix[1][0]=B21;
assign B_matrix[1][1]=B22;
assign B_matrix[1][2]=B23;
assign B_matrix[1][3]=B24;

assign B_matrix[2][0]=B31;
assign B_matrix[2][1]=B32;
assign B_matrix[2][2]=B33;
assign B_matrix[2][3]=B34;

assign B_matrix[3][0]=B41;
assign B_matrix[3][1]=B42;
assign B_matrix[3][2]=B43;
assign B_matrix[3][3]=B44;


// Systolic data buses
wire [7:0] a_data [0:3][0:4];
wire [7:0] b_data [0:4][0:3];

wire a_valid [0:3][0:4];
wire b_valid [0:4][0:3];

wire [15:0] result_matrix [0:3][0:3];
reg [3:0] cycle_count;

always @(posedge clk) begin
    if (reset)
        cycle_count <= 0;
    else if (enable && cycle_count < 10)
        cycle_count <= cycle_count + 1;
end


// Boundary input registers
reg [7:0] a_boundary [0:3];
reg [7:0] b_boundary [0:3];

reg a_boundary_valid [0:3];
reg b_boundary_valid [0:3];

integer i;

always @(*) begin

    for (i=0; i<4; i=i+1) begin
      a_boundary[i] = 0;
        a_boundary_valid[i] = 0;

        b_boundary[i] = 0;
        b_boundary_valid[i] = 0;

        // A enters each row with row-dependent delay
        if ((cycle_count >= i) &&
            (cycle_count < i+4)) begin

            a_boundary[i] =
                A_matrix[i][cycle_count-i];

            a_boundary_valid[i] = 1;
        end

        // B enters each column with column-dependent delay
        if ((cycle_count >= i) &&
            (cycle_count < i+4)) begin

            b_boundary[i] =
                B_matrix[cycle_count-i][i];

            b_boundary_valid[i] = 1;
         end

    end
end


// Connect input boundaries
genvar r,c;

generate
    for (r=0; r<4; r=r+1) begin: ROW

        assign a_data[r][0] = a_boundary[r];
        assign a_valid[r][0] = a_boundary_valid[r];

    end

    for (c=0; c<4; c=c+1) begin: COL

        assign b_data[0][c] = b_boundary[c];
        assign b_valid[0][c] = b_boundary_valid[c];

    end
endgenerate
 // Instantiate 16 Processing Elements
generate
    for (r=0; r<4; r=r+1) begin: PE_ROW

        for (c=0; c<4; c=c+1) begin: PE_COL

            pe PE_UNIT (

                .clk(clk),
                .reset(reset),
                .enable(enable),

                .valid_a_in(a_valid[r][c]),
                .valid_b_in(b_valid[r][c]),

                .A_in(a_data[r][c]),
                .B_in(b_data[r][c]),

                .valid_a_out(a_valid[r][c+1]),
                .valid_b_out(b_valid[r+1][c]),

                .A_out(a_data[r][c+1]),
                .B_out(b_data[r+1][c]),
              .result(result_matrix[r][c])

            );

        end
    end
endgenerate


// Matrix output connections
assign C11=result_matrix[0][0];
assign C12=result_matrix[0][1];
assign C13=result_matrix[0][2];
assign C14=result_matrix[0][3];

assign C21=result_matrix[1][0];
assign C22=result_matrix[1][1];
assign C23=result_matrix[1][2];
assign C24=result_matrix[1][3];

assign C31=result_matrix[2][0];
assign C32=result_matrix[2][1];
assign C33=result_matrix[2][2];
assign C34=result_matrix[2][3];

assign C41=result_matrix[3][0];
assign C42=result_matrix[3][1];
assign C43=result_matrix[3][2];
assign C44=result_matrix[3][3];

endmodule

