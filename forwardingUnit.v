`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.04.2025 16:54:31
// Design Name: 
// Module Name: forwardingUnit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Forwarding Unit for handling data hazards in RISC-V pipeline
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module forwardingUnit(
    input [4:0] ID_EX_Rs1,     
    input [4:0] ID_EX_Rs2,     
    input [4:0] EX_MEM_Rd,     
    input [4:0] MEM_WB_Rd,     
    input EX_MEM_RegWrite,    
    input MEM_WB_RegWrite,     
    output reg [1:0] ForwardA,  
    output reg [1:0] ForwardB 
);

    always @(*) begin
        ForwardA = 2'b00;
        ForwardB = 2'b00;
        
        if (EX_MEM_RegWrite && (EX_MEM_Rd != 0) && (EX_MEM_Rd == ID_EX_Rs1)) begin
            ForwardA = 2'b10; 
        end
        
        else if (MEM_WB_RegWrite && (MEM_WB_Rd != 0) && (MEM_WB_Rd == ID_EX_Rs1)) begin
            ForwardA = 2'b01; 
        end
        
        if (EX_MEM_RegWrite && (EX_MEM_Rd != 0) && (EX_MEM_Rd == ID_EX_Rs2)) begin
            ForwardB = 2'b10; 
        end
        
        else if (MEM_WB_RegWrite && (MEM_WB_Rd != 0) && (MEM_WB_Rd == ID_EX_Rs2)) begin
            ForwardB = 2'b01; 
        end
    end

endmodule