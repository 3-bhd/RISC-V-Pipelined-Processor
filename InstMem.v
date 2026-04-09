`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/04/2025 11:09:07 AM
// Design Name: 
// Module Name: InstMem
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Byte-addressable instruction memory for RISC-V
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module InstMem (input [5:0] addr, output [31:0] data_out);
    reg [7:0] mem [0:127]; // 128 bytes of memory (32 instructions * 4 bytes)

        initial begin
        // Instruction 0: nop (addi x0, x0, 0)
        {mem[3], mem[2], mem[1], mem[0]} = 32'b000000000000_00000_000_00000_0010011;

        // Instruction 1: addi x1, x0, 5   ; x1 = 5
        {mem[7], mem[6], mem[5], mem[4]} = 32'b000000000101_00000_000_00001_0010011;

        // Instruction 2: addi x2, x0, -3  ; x2 = -3
        {mem[11], mem[10], mem[9], mem[8]} = 32'b111111111101_00000_000_00010_0010011;

        // Instruction 3: slti x3, x2, 0   ; x3 = (x2 < 0)?1:0 ? should be 1
        {mem[15], mem[14], mem[13], mem[12]} = 32'b000000000000_00010_010_00011_0010011;

        // Instruction 4: sltiu x4, x2, 1  ; x4 = (unsigned(x2) < 1)?1:0 ? should be 0
        {mem[19], mem[18], mem[17], mem[16]} = 32'b000000000001_00010_011_00100_0010011;

        // Instruction 5: xori x5, x1, 6 ; x5 = x1 ^ 6
        {mem[23], mem[22], mem[21], mem[20]} = 32'b000000000110_00001_100_00101_0010011;

        // Instruction 6: ori x6, x1, 7 ; x6 = x1 | 7
        {mem[27], mem[26], mem[25], mem[24]} = 32'b000000000111_00001_110_00110_0010011;

        // Instruction 7: andi x7, x1, 8 ; x7 = x1 & 8
        {mem[31], mem[30], mem[29], mem[28]} = 32'b000000001000_00001_111_00111_0010011;

        // Instruction 8: slli x8, x1, 2 ; x8 = x1 << 2 = 5 << 2 = 20
        {mem[35], mem[34], mem[33], mem[32]} = 32'b0000000_00010_00001_001_01000_0010011;

        // Instruction 9: srli x9, x2, 1 ; logical right shift of -3 ? large positive
        {mem[39], mem[38], mem[37], mem[36]} = 32'b0000000_00001_00010_101_01001_0010011;

        // Instruction 10: srai x10, x2, 1 ; arithmetic right shift of -3 ? still -2
        {mem[43], mem[42], mem[41], mem[40]} = 32'b0100000_00001_00010_101_01010_0010011;
    end


    // Fetch 4 bytes starting from addr (assumes addr is multiple of 4)
    assign data_out = {mem[addr+3], mem[addr+2], mem[addr+1], mem[addr]};
endmodule
