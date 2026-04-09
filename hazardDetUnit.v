`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.04.2025 19:07:42
// Design Name: 
// Module Name: hazardDetUnit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Detects load-use data hazards in the pipeline and generates
//              control signals to stall the pipeline when necessary
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module hazardDetUnit(
    input IDEXmemread,    
    input [4:0] IDEXrd,   
    input [4:0] IFIDrs1,  
    input [4:0] IFIDrs2,
    input mem_stall,      // New input for memory structural hazards
    output reg stall      
);
    
    always @(*) begin
        if ((IDEXmemread && 
            ((IDEXrd == IFIDrs1) || (IDEXrd == IFIDrs2)) && 
            (IDEXrd != 0)) || mem_stall) begin
            stall = 1'b1;
        end
        else begin
            stall = 1'b0;
        end
    end
endmodule