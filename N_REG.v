`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/18/2025 12:28:22 PM
// Design Name: 
// Module Name: N_REG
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


module N_REG #(parameter N = 8)(
input clk, load, rst, input [N-1:0] D, output [N-1:0] Q
    );
    wire [N-1:0] d;
    N_2x1_mux #(N) mux(load, Q, D, d);
    genvar i;
	generate
		for (i = 0; i < N; i = i + 1) begin
          DFlipFlop df(clk, rst, d[i], Q[i]);
		end
	endgenerate
endmodule
