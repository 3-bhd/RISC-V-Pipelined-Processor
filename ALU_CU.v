`timescale 1ns / 1ps

`define     ALU_ADD         4'b00_00
`define     ALU_SUB         4'b00_01
`define     ALU_PASS        4'b00_11
`define     ALU_OR          4'b01_00
`define     ALU_AND         4'b01_01
`define     ALU_XOR         4'b01_11
`define     ALU_SRL         4'b10_00
`define     ALU_SRA         4'b10_10
`define     ALU_SLL         4'b10_01
`define     ALU_SLT         4'b11_01
`define     ALU_SLTU        4'b11_11

module ALU_CU(
    input [1:0] aluop,
    input [31:0] inst,
    output reg [3:0] alusel
);
    wire [2:0] funct3 = inst[14:12];
    wire funct7_bit5 = inst[30];

    always @(*) begin
        case(aluop)
            2'bxx: alusel = `ALU_PASS; // Default for LUI
            2'b00: begin // Load, Store, JALR, and I-type ALU
            case (inst[6:0])
                7'b0000011: alusel = `ALU_ADD; // Load instructions: ADD address + offset
                7'b0100011: alusel = `ALU_ADD; // Store instructions: ADD base + offset
                7'b1100111: alusel = `ALU_ADD; // JALR: ADD to compute target address
                7'b0010011: begin              // I-type ALU ops
                    case (funct3)
                        3'b000: alusel = `ALU_ADD;  // ADDI
                        3'b001: alusel = `ALU_SLL;  // SLLI
                        3'b010: alusel = `ALU_SLT;  // SLTI
                        3'b011: alusel = `ALU_SLTU; // SLTIU
                        3'b100: alusel = `ALU_XOR;  // XORI
                        3'b101: alusel = (funct7_bit5) ? `ALU_SRA : `ALU_SRL; // SRAI/SRLI
                        3'b110: alusel = `ALU_OR;   // ORI
                        3'b111: alusel = `ALU_AND;  // ANDI
                        default: alusel = `ALU_ADD;
                    endcase
                end
                default: alusel = `ALU_ADD;
            endcase
        end
            2'b01: begin // Branch instructions
                alusel = `ALU_SUB; // BEQ/BNE/BLT/BGE/BLTU/BGEU
            end
            2'b10: begin // R-type
                case(funct3)
                    3'b000: alusel = (funct7_bit5) ? `ALU_SUB : `ALU_ADD; // ADD/SUB
                    3'b001: alusel = `ALU_SLL;  // SLL
                    3'b010: alusel = `ALU_SLT;  // SLT
                    3'b011: alusel = `ALU_SLTU; // SLTU
                    3'b100: alusel = `ALU_XOR;  // XOR
                    3'b101: alusel = (funct7_bit5) ? `ALU_SRA : `ALU_SRL; // SRL/SRA
                    3'b110: alusel = `ALU_OR;   // OR
                    3'b111: alusel = `ALU_AND;  // AND
                    default: alusel = `ALU_ADD;
                endcase
            end
            default: alusel = `ALU_ADD;
        endcase
    end
endmodule