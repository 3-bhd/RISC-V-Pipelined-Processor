module JumpUnit(
    input [31:0] pc,          // Current program counter
    input [31:0] imm,         // Immediate value (pre-processed)
    input [31:0] rs1,         // Value of register rs1 (for JALR)
    input jal,                // Control signal for JAL
    input jalr,               // Control signal for JALR
    output reg [31:0] next_pc,// Next PC value
    output [31:0] return_addr // PC + 4 (for rd)
);
    // Calculate return address (PC + 4)
    assign return_addr = pc + 4;

    // Calculate target address
    wire [31:0] jal_target = pc + (imm << 1);   // JAL: imm is 20-bit, shifted left by 1
    wire [31:0] jalr_target = (rs1 + imm) & ~1; // JALR: (rs1 + imm) with LSB=0

    always @(*) begin
        if (jal) begin
            next_pc = jal_target;
        end else if (jalr) begin
            next_pc = jalr_target;
        end else begin
            next_pc = pc + 4; // Default (no jump)
        end
    end
endmodule