`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/22/2024 04:23:31 PM
// Design Name: 
// Module Name: rca_8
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

module rca_8 #(parameter N = 8)(input [N-1:0]A, input [N-1:0]B, input cin, output [N-1:0] Sum, output cout);
wire [N-2:0] c;
wire [N-1:0] S;
//wire [N:0] a;
//wire [N:0] b;
//assign a = (A[N-1])? {1,A} : {0,A};
//assign b = (B[N-1])? {1,B} : {0,B};

full_adder_1 myFull1(A[0],B[0],cin, S[0], c[0]);
genvar i;
generate
for (i=1; i<=N-2; i=i+1) begin: mygenloop
full_adder_1 myFull2(A[i],B[i],c[i-1],S[i],c[i]);
end
endgenerate
full_adder_1 myFull3(A[N-1],B[N-1],c[N-2], S[N-1], cout);
assign Sum = S;
endmodule
