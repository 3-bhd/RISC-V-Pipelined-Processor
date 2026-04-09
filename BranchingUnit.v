module BranchingUnit(
    input [31:0] inst,
    input [31:0] pc,
    input [31:0] shifted_imm,
    input zero_flag,
    input sign_flag,
    input carry_out,
    input branch,
    output reg branch_taken,
    output reg [31:0] next_pc
);
    wire [31:0] pc_plus_4, branch_target;
    assign pc_plus_4 = pc + 4;
    assign branch_target = pc + shifted_imm;
    always @(*) begin
        branch_taken = 0;                    // Default value
        if (branch) begin
            case (inst[14:12])               // funct3 determines branch type
                3'b000: branch_taken = (zero_flag == 1);   // BEQ
                3'b001: branch_taken = (zero_flag == 0);   // BNE
                3'b100: branch_taken = (sign_flag == 1);   // BLT (signed)
                3'b101: branch_taken = (sign_flag == 0);   // BGE (signed)
                3'b110: branch_taken = (carry_out == 1);   // BLTU (unsigned)
                3'b111: branch_taken = (carry_out == 0);   // BGEU (unsigned)
                default: branch_taken = 0;
            endcase
        end
        // Assign next_pc inside the always block (no continuous assign)
        next_pc = branch_taken ? branch_target : pc_plus_4;
    end
endmodule