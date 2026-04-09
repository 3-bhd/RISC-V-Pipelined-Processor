`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/25/2025 03:52:28 PM
// Design Name: 
// Module Name: ControlUnit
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


module ControlUnit(input [31:0] inst, output reg branch, memread, memtoreg, memwrite, alusrc, regwrite, jal, jalr, auipc,
 output reg [1:0] aluop
    );

    always @(*) 
    begin
    // Default values
    branch = 0;
    memread = 0;
    memtoreg = 0;
    memwrite = 0;
    alusrc = 0;
    regwrite = 0;
    aluop = 2'b00;
    jal = 0;
    jalr = 0;
    auipc = 0;
    // Decode the instruction
    // Check the opcode and funct3 fields to determine control signals
    // The opcode is in bits [6:0] and funct3 is in bits [14:12]
        case (inst[6:2])
            5'b01100: begin branch=0; memread=0; memtoreg=0; aluop=2'b10; memwrite=0; alusrc=0; regwrite=1; end // R-type  
            5'b00000: begin branch=0; memread=1; memtoreg=1; aluop=2'b00; memwrite=0; alusrc=1; regwrite=1; end // Load  
            5'b01000: begin branch=0; memread=0; memtoreg=1'bx; aluop=2'b00; memwrite=1; alusrc=1; regwrite=0; end // Store  
            5'b11000: begin branch=1; memread=0; memtoreg=1'bx; aluop=2'b01; memwrite=0; alusrc=0; regwrite=0; end // Branch  
            5'b00100: begin branch=0; memread=0; memtoreg=0; aluop=2'b00; memwrite=0; alusrc=1; regwrite=1; end // I-type  
            5'b11011: begin branch=0; memread=0; memtoreg=0; aluop=2'b00; memwrite=0; alusrc=1; regwrite=1; jal = 1; end // JAL  
            5'b00101: begin branch=0; memread=0; memtoreg=0; aluop=2'b00; memwrite=0; alusrc=1; regwrite=1; auipc = 1; end // AUIPC  
            5'b01101: begin branch=0; memread=0; memtoreg=0; aluop=2'bxx; memwrite=0; alusrc=1; regwrite=1; end // LUI  
            5'b11001: begin branch=0; memread=0; memtoreg=0; aluop=2'b00; memwrite=0; alusrc=1; regwrite=1; jalr = 1; end // JALR  
            5'b00011: begin branch=0; memread=0; memtoreg=1'bx; aluop=2'bxx; memwrite=0; alusrc=1'bx; regwrite=0; end // FENCE  
            5'b11100: begin branch=0; memread=0; memtoreg=1'bx; aluop=2'bxx; memwrite=0; alusrc=1'bx; regwrite=0; end // ECALL/EBREAK  
    
    endcase
    end
endmodule
