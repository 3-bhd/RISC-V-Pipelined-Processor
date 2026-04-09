`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/18/2025 12:17:31 PM
// Design Name: 
// Module Name: N_2x1_mux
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


module N_2x1_mux #(parameter N = 8)(
input s, input [N-1:0] a, b, output [N-1:0] out 
    );
    genvar i;
	generate
		for (i = 0; i < N; i = i + 1) begin
          mux_2to1 mux(s, a[i], b[i], out[i]);
		end
	endgenerate
endmodule
