module ShiftLeft1 #(parameter N = 8)(
    input signed [N-1:0] in,
    input [4:0] shamt, 
    input [3:0] alufn,
    output reg [N-1:0] out
);

    always @(*) begin
        case(alufn)
            4'b10_00: out = in >> shamt;   // Logical right shift (SRL)
            4'b10_10: out = in >>> shamt;  // Arithmetic right shift (SRA)
            4'b10_01: out = in << shamt;   // Logical left shift (SLL)
            default: out = in;             // Default case
        endcase
    end
endmodule
