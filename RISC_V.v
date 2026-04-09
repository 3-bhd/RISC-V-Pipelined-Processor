`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/10/2025 12:07:18 PM
// Design Name: 
// Module Name: RISC_V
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


module RISC_V(
input clk, rst
,input [1:0] ledSel, input [3:0] ssdSel, output reg [15:0] LED, output reg [12:0] num
    );
    
    wire [31:0] Inst;
    wire [31:0] gen_out, shifted_imm;
    wire [31:0] read_data_1, read_data_2;
    wire [31:0] write_data;
    wire [4:0] read_address_1, read_address_2, write_address;
    wire [31:0] alu_b;
    wire [1:0] alu_op;
    wire [31:0] alu_out;
    wire [3:0] alu_sel;
    wire z_flag;
    wire branch, memread, memtoreg, memwrite, regwrite, alu_src;
    wire [31:0] memo_data_out;
    reg [31:0] pc;
    wire [31:0] pc_plus_4_adder_output, branch_target_adder_output, pc_input;
    
    wire [31:0] IFIDInst, IFIDpc;
    wire branch_ctrl, memread_ctrl, memtoreg_ctrl, memwrite_ctrl, alu_src_ctrl, regwrite_ctrl;
    wire [1:0] alu_op_ctrl;

    
    wire IDEXbranch, IDEXmemread, IDEXmemtoreg, IDEXmemwrite, IDEXalusrc, IDEXregwrite;
    wire [1:0] IDEXalu_op;
    wire [31:0] IDEXpc, IDEXread_data_1, IDEXread_data_2, IDEXgen_out, IDEXinst;
    wire [4:0] IDEXrs1, IDEXrs2, IDEXrd;
    wire [1:0] ForwardA, ForwardB; 
    wire [31:0] forward_a_mux_out, forward_b_mux_out;
    
    wire EXMEMregwrite, EXMEMmemtoreg, EXMEMbranch, EXMEMmemread, EXMEMmemwrite, EXMEMzflag;
    wire [31:0] EXMEMbranch_target_adder_output, EXMEMalu_out, EXMEMread_data_2, EXMEMinst;
    wire [4:0] EXMEMrd;
        
    wire MEMWBregwrite, MEMWBmemtoreg;
    wire [31:0] MEMWBmemo_data_out, MEMWBalu_out, MEMWBinst;
    wire [4:0] MEMWBrd;


    wire stall;          
    wire pc_write;      
    wire IF_ID_write;     
    wire control_mux_sel; 
    
    wire branch_taken;  
    wire flush;         
    wire PCSrc;    
         
    wire EXMEMcf, EXMEMvf, EXMEMsf, EXMEMjal, EXMEMjalr;
    
    wire [31:0] EXMEMjump_pc, EXMEMreturn_address_jump, EXMEMbranch_pc;
    wire EXMEMtake_branch;

    wire mem_stall;  // New signal for memory structural hazards

    assign branch_taken = EXMEMbranch && EXMEMzflag;
    assign flush = (branch_taken && !mem_stall);  
    assign PCSrc = branch_taken;

//    assign pc_plus_4_adder_output = pc + 4;
//    assign pc_input = (PCSrc) ? EXMEMbranch_target_adder_output : pc_plus_4_adder_output; //********************
    assign pc_input = (EXMEMjal | EXMEMjalr) ? EXMEMjump_pc : (EXMEMbranch & EXMEMtake_branch)? EXMEMbranch_pc: pc + 4;

    // InstMem im(pc[5:0], Inst);
    
    assign IF_ID_write = ~stall;
    N_REG #(64) IFID(clk, IF_ID_write, (rst || flush), {pc,Inst}, {IFIDpc, IFIDInst});
    
    assign read_address_1 = IFIDInst[19:15];
    assign read_address_2 = IFIDInst[24:20];
    assign IDEXrd = IDEXinst[11:7];
    
    // hazardDetUnit hzd(
    // IDEXmemread,
    // IDEXrd,     
    // read_address_1, 
    // read_address_2, 
    // stall           
    // );

    hazardDetUnit hzd(
    .IDEXmemread(IDEXmemread),
    .IDEXrd(IDEXrd),     
    .IFIDrs1(read_address_1), 
    .IFIDrs2(read_address_2),
    .mem_stall(mem_stall),    // New connection
    .stall(stall)           
);



    RegFile reg_file(clk, rst, MEMWBregwrite, read_address_1, read_address_2, write_address, read_data_1, read_data_2, write_data);
    ImmGen Imm_Gen(IFIDInst, gen_out);
    
    wire jal, jalr, auipc;
    wire jal_ctrl, jalr_ctrl, auipc_ctrl;

    ControlUnit control_unit(IFIDInst, branch_ctrl, memread_ctrl, memtoreg_ctrl, memwrite_ctrl, alu_src_ctrl, regwrite_ctrl, jal_ctrl, jalr_ctrl, auipc_ctrl, alu_op_ctrl);
    assign control_mux_sel = ~stall;
    assign branch = control_mux_sel ? branch_ctrl : 1'b0;
    assign memread = control_mux_sel ? memread_ctrl : 1'b0;
    assign memtoreg = control_mux_sel ? memtoreg_ctrl : 1'b0;
    assign memwrite = control_mux_sel ? memwrite_ctrl : 1'b0;
    assign alu_src = control_mux_sel ? alu_src_ctrl : 1'b0;
    assign regwrite = control_mux_sel ? regwrite_ctrl : 1'b0;
    assign jal = control_mux_sel ? jal_ctrl : 1'b0;
    assign jalr = control_mux_sel ? jalr_ctrl : 1'b0;
    assign auipc = control_mux_sel ? auipc_ctrl : 1'b0;
    assign alu_op = control_mux_sel ? alu_op_ctrl : 2'b00;


    wire IDEXjal, IDEXjalr, IDEXauipc;
    N_REG #(171) IDEX(clk, 1, (rst || flush), {branch, memread, memtoreg, memwrite, alu_src, regwrite, jal, jalr, auipc, alu_op, IFIDpc, read_data_1, read_data_2, gen_out, IFIDInst}, {IDEXbranch, IDEXmemread, IDEXmemtoreg, IDEXmemwrite, IDEXalusrc, IDEXregwrite, IDEXjal, IDEXjalr, IDEXauipc, IDEXalu_op, IDEXpc, IDEXread_data_1, IDEXread_data_2, IDEXgen_out, IDEXinst});

    assign IDEXrs1 = IDEXinst[19:15];
    assign IDEXrs2 = IDEXinst[24:20];
    
    ShiftLeft1 #(32) sh(IDEXgen_out, 2, 2'b01, shifted_imm);
    
    assign branch_target_adder_output = shifted_imm + IDEXpc; //***************************
    
    ALU_CU alu_cu(IDEXalu_op, IDEXinst, alu_sel);

    forwardingUnit fwd(
    IDEXrs1,
    IDEXrs2,
    EXMEMrd,
    write_address,
    EXMEMregwrite,
    MEMWBregwrite,
    ForwardA,
    ForwardB
    );

    assign forward_a_mux_out = (ForwardA == 2'b10) ? EXMEMalu_out :
                              (ForwardA == 2'b01) ? write_data : IDEXread_data_1;
                              
    assign forward_b_mux_out = (ForwardB == 2'b10) ? EXMEMalu_out :
                              (ForwardB == 2'b01) ? write_data : IDEXread_data_2;
                              
    assign alu_b = IDEXalusrc ? IDEXgen_out : forward_b_mux_out;
    
    wire [31:0] alu_a;
    
    assign alu_a = IDEXauipc? IDEXpc : forward_a_mux_out;
    
    wire cf, vf, sf;
    
    ALU alu(alu_a, alu_b, IDEXrs2, alu_out, cf, z_flag, vf, sf, alu_sel);
    wire [31:0] jump_pc, return_address_jump;
    JumpUnit ju(
    .pc(IDEXpc),          // Current program counter
    .imm(IDEXgen_out),         // Immediate value (pre-processed)
    .rs1(alu_a),         // Value of register rs1 (for JALR)
    .jal(IDEXjal),                // Control signal for JAL
    .jalr(IDEXjalr),               // Control signal for JALR
    .next_pc(jump_pc),// Next PC value
    .return_addr(return_address_jump)); // PC + 4 (for rd)

    wire take_branch;
    wire [31:0] branch_pc;
    BranchingUnit bu(
    IDEXinst,
    IDEXpc,
    shifted_imm,
    z_flag,
    sf,
    cf,
    IDEXbranch,
    take_branch,
    branch_pc
);
    

    N_REG #(236) EXMEM(clk, 1, rst, {IDEXregwrite, IDEXmemtoreg, IDEXbranch, IDEXmemread, IDEXmemwrite, branch_target_adder_output, z_flag, cf, vf, sf, IDEXjal, IDEXjalr, jump_pc, return_address_jump, branch_pc, take_branch, alu_out, forward_b_mux_out, IDEXinst}, {EXMEMregwrite, EXMEMmemtoreg, EXMEMbranch, EXMEMmemread, EXMEMmemwrite, EXMEMbranch_target_adder_output, EXMEMzflag, EXMEMcf, EXMEMvf, EXMEMsf, EXMEMjal, EXMEMjalr, EXMEMjump_pc, EXMEMreturn_address_jump, EXMEMbranch_pc, EXMEMtake_branch, EXMEMalu_out, EXMEMread_data_2, EXMEMinst});
    
    assign EXMEMrd = EXMEMinst[11:7];
    // DataMem dm(clk, EXMEMmemread, EXMEMmemwrite, EXMEMinst, EXMEMalu_out[6:0], EXMEMread_data_2, memo_data_out);
    wire [31:0] inst_from_mem;
    wire [31:0] data_from_mem;

    // Memory controller instance
    MemoryController mc(
        .clk(clk),
        .rst(rst),
        // Instruction interface
        .inst_addr(pc[7:0]),
        .instruction(inst_from_mem),
        // Data interface
        .data_memread(EXMEMmemread),
        .data_memwrite(EXMEMmemwrite),
        .inst(EXMEMinst),
        .data_addr({1'b1, EXMEMalu_out[6:0]}),  // Add MSB=1 to place data at higher addresses
        .data_in(EXMEMread_data_2),
        .data_out(data_from_mem),
        // Pipeline control
        .mem_stall(mem_stall)
    );
    // Add these to your outputs for debugging
    wire memory_access_state;
    assign memory_access_state = mc.current_state;
    // Use outputs from memory controller
    assign Inst = inst_from_mem;
    assign memo_data_out = data_from_mem;    
    wire [31:0] MEMWBreturn_address_jump;
    wire MEMWBjal;
    N_REG #(131) MEMWB(clk, 1, rst, {EXMEMregwrite, EXMEMmemtoreg, memo_data_out, EXMEMjal, EXMEMreturn_address_jump, EXMEMalu_out, EXMEMinst}, {MEMWBregwrite, MEMWBmemtoreg, MEMWBmemo_data_out, MEMWBjal, MEMWBreturn_address_jump, MEMWBalu_out, MEMWBinst});
 
    assign write_data = MEMWBmemtoreg ? MEMWBmemo_data_out : MEMWBjal? MEMWBreturn_address_jump: MEMWBalu_out; 

    assign write_address = MEMWBinst[11:7];

    wire stop;
    assign stop = (Inst[6:0] == 7'b1110011 | Inst[6:0] == 7'b0001111) ? 1 : 0;

    
    assign pc_write = ~stall;
    always @(posedge clk, posedge rst)
    begin
    if(rst)
        pc <= 0;
    
    else if(pc_write)
        if(stop)
            pc <= pc;
        else
            pc <= pc_input;
    end



    
    
    always @(ledSel)
    case(ledSel)
    2'b00: LED = Inst[15:0];
    2'b01: LED = Inst[31:16];
    2'b10: LED = {2'b00, branch, z_flag, branch && z_flag, memread, memtoreg, alu_op, memwrite, alu_src, regwrite, alu_sel};
    endcase    
    always @(ssdSel)
    case(ssdSel)
        4'b0000: num = {8'b00000000, pc};
        4'b001: num = {8'b00000000, pc_plus_4_adder_output};
        4'b0010: num = {8'b00000000, branch_target_adder_output};
        4'b0011: num = {8'b00000000, pc_input};
        4'b0100: num = read_data_1 [12:0];
        4'b0101: num = read_data_2 [12:0];
        4'b0110: num = write_data [12:0];
        4'b0111: num = gen_out [12:0];
        4'b1000: num = shifted_imm [12:0];
        4'b1001: num = alu_b [12:0];
        4'b1010: num = alu_out [12:0];
        4'b1011: num = memo_data_out [12:0];
    endcase
endmodule
