`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/04/2025 11:27:05 AM
// Design Name: 
// Module Name: DataMem
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Byte-addressable data memory
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module DataMem (
    input clk,
    input MemRead,
    input MemWrite,
    input [31:0] Inst,
    input [6:0] addr, // byte address (aligned)
    input [31:0] data_in,
    output reg [31:0] data_out
);
    reg [7:0] mem [0:127]; // 256 bytes of memory
    wire [2:0] funct3 = Inst[14:12];
    // Read logic (little-endian)
    always@(*)
    if(MemRead)
        case(funct3)
            3'b000: begin // LB
                data_out = {{24{mem[addr][7]}}, mem[addr]};
            end
            3'b001: begin // LH
                data_out = {{16{mem[addr+1][7]}}, mem[addr+1], mem[addr]};
            end
            3'b010: begin // LW
                data_out = {mem[addr+3], mem[addr+2], mem[addr+1], mem[addr]};
            end
            3'b100: begin // LBU
                data_out = {24'b0, mem[addr]};
            end
            3'b101: begin // LHU
                data_out = {16'b0, mem[addr+1], mem[addr]};
            end
            default: begin // Invalid funct3
                data_out = 32'b0;
            end
        endcase
    else
        data_out = 32'b0;

        
    // Write logic (on positive clock edge, little-endian)
    always @(posedge clk) begin
        if (MemWrite) begin
            case(funct3)
                3'b000: begin // SB
                    mem[addr] = data_in[7:0];
                end
                3'b001: begin // SH
                    mem[addr]     = data_in[7:0];
                    mem[addr+1]   = data_in[15:8];
                end
                3'b010: begin // SW
                    mem[addr]     = data_in[7:0];
                    mem[addr+1]   = data_in[15:8];
                    mem[addr+2]   = data_in[23:16];
                    mem[addr+3]   = data_in[31:24];
                end
                default: begin // Invalid funct3
                    mem[addr]     = data_in[7:0];
                    mem[addr+1]   = data_in[15:8];
                    mem[addr+2]   = data_in[23:16];
                    mem[addr+3]   = data_in[31:24];
                end
            endcase
        end
    end

    // Optional: initialize with test values
    initial begin
        // mem[0]–mem[3] = 32'd17
        {mem[3], mem[2], mem[1], mem[0]} = 32'd17;
        {mem[7], mem[6], mem[5], mem[4]} = 32'd9;
        {mem[11], mem[10], mem[9], mem[8]} = 32'd25;
    end

endmodule
