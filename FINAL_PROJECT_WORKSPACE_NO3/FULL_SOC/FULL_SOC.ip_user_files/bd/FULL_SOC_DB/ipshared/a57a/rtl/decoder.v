// decoder.v - Giai ma lenh RV32I (subset) va sinh immediate
`timescale 1ns/1ps

module decoder(
    input  wire [31:0] instr,

    output wire [6:0]  opcode,
    output wire [4:0]  rd,
    output wire [4:0]  rs1,
    output wire [4:0]  rs2,
    output wire [2:0]  funct3,
    output wire [6:0]  funct7,
    output wire [31:0] imm,

    // Control signals
    output reg         reg_write,   // ghi vao register file
    output reg         mem_read,    // doc memory (lw)
    output reg         mem_write,   // ghi memory (sw)
    output reg         branch,      // la lenh branch
    output reg         jump,        // jal / jalr
    output reg         alu_src,     // 1: ALU dung immediate, 0: dung rs2
    output reg [1:0]   wb_sel,      // chon du lieu ghi ve rd: 0=ALU,1=MEM,2=PC+4,3=IMM(lui)
    output reg [3:0]   alu_ctrl     // ma dieu khien ALU
);

    assign opcode = instr[6:0];
    assign rd     = instr[11:7];
    assign rs1    = instr[19:15];
    assign rs2    = instr[24:20];
    assign funct3 = instr[14:12];
    assign funct7 = instr[31:25];

    // ---- Immediate generation ----
    wire [31:0] imm_i = {{20{instr[31]}}, instr[31:20]};
    wire [31:0] imm_s = {{20{instr[31]}}, instr[31:25], instr[11:7]};
    wire [31:0] imm_b = {{19{instr[31]}}, instr[31], instr[7], instr[30:25], instr[11:8], 1'b0};
    wire [31:0] imm_u = {instr[31:12], 12'b0};
    wire [31:0] imm_j = {{11{instr[31]}}, instr[31], instr[19:12], instr[20], instr[30:21], 1'b0};

    reg [31:0] imm_r;
    assign imm = imm_r;

    // ---- Opcode encodings ----
    localparam OP_RTYPE  = 7'b0110011;
    localparam OP_ITYPE  = 7'b0010011;
    localparam OP_LOAD   = 7'b0000011;
    localparam OP_STORE  = 7'b0100011;
    localparam OP_BRANCH = 7'b1100011;
    localparam OP_LUI    = 7'b0110111;
    localparam OP_AUIPC  = 7'b0010111;
    localparam OP_JAL    = 7'b1101111;
    localparam OP_JALR   = 7'b1100111;

    // ---- ALU control codes ----
    localparam ALU_ADD = 4'd0;
    localparam ALU_SUB = 4'd1;
    localparam ALU_AND = 4'd2;
    localparam ALU_OR  = 4'd3;
    localparam ALU_XOR = 4'd4;
    localparam ALU_SLT = 4'd5;
    localparam ALU_PASSB = 4'd6; // dung cho LUI (truyen thang immediate)

    always @(*) begin
        // default values
        reg_write = 1'b0;
        mem_read  = 1'b0;
        mem_write = 1'b0;
        branch    = 1'b0;
        jump      = 1'b0;
        alu_src   = 1'b0;
        wb_sel    = 2'd0;
        alu_ctrl  = ALU_ADD;
        imm_r     = 32'd0;

        case (opcode)
            OP_RTYPE: begin
                reg_write = 1'b1;
                alu_src   = 1'b0;
                wb_sel    = 2'd0;
                case ({funct7, funct3})
                    {7'b0000000,3'b000}: alu_ctrl = ALU_ADD; // add
                    {7'b0100000,3'b000}: alu_ctrl = ALU_SUB; // sub
                    {7'b0000000,3'b111}: alu_ctrl = ALU_AND; // and
                    {7'b0000000,3'b110}: alu_ctrl = ALU_OR;  // or
                    {7'b0000000,3'b100}: alu_ctrl = ALU_XOR; // xor
                    {7'b0000000,3'b010}: alu_ctrl = ALU_SLT; // slt
                    default: alu_ctrl = ALU_ADD;
                endcase
            end

            OP_ITYPE: begin
                reg_write = 1'b1;
                alu_src   = 1'b1;
                wb_sel    = 2'd0;
                imm_r     = imm_i;
                case (funct3)
                    3'b000: alu_ctrl = ALU_ADD; // addi
                    3'b111: alu_ctrl = ALU_AND; // andi
                    3'b110: alu_ctrl = ALU_OR;  // ori
                    3'b100: alu_ctrl = ALU_XOR; // xori
                    3'b010: alu_ctrl = ALU_SLT; // slti
                    default: alu_ctrl = ALU_ADD;
                endcase
            end

            OP_LOAD: begin // lw
                reg_write = 1'b1;
                mem_read  = 1'b1;
                alu_src   = 1'b1;
                wb_sel    = 2'd1;
                imm_r     = imm_i;
                alu_ctrl  = ALU_ADD;
            end

            OP_STORE: begin // sw
                mem_write = 1'b1;
                alu_src   = 1'b1;
                imm_r     = imm_s;
                alu_ctrl  = ALU_ADD;
            end

            OP_BRANCH: begin // beq, bne
                branch   = 1'b1;
                alu_src  = 1'b0;
                imm_r    = imm_b;
                alu_ctrl = ALU_SUB; // dung ALU de so sanh (rs1-rs2)
            end

            OP_LUI: begin
                reg_write = 1'b1;
                alu_src   = 1'b1;
                imm_r     = imm_u;
                wb_sel    = 2'd3; // ghi thang imm ve rd
                alu_ctrl  = ALU_PASSB;
            end

            OP_AUIPC: begin
                reg_write = 1'b1;
                imm_r     = imm_u;
                wb_sel    = 2'd0;
                alu_ctrl  = ALU_ADD; // PC + imm, thuc hien o EX voi toan hang A=PC
            end

            OP_JAL: begin
                reg_write = 1'b1;
                jump      = 1'b1;
                imm_r     = imm_j;
                wb_sel    = 2'd2; // ghi PC+4 ve rd
            end

            OP_JALR: begin
                reg_write = 1'b1;
                jump      = 1'b1;
                alu_src   = 1'b1;
                imm_r     = imm_i;
                wb_sel    = 2'd2;
                alu_ctrl  = ALU_ADD;
            end

            default: begin
                // NOP / unsupported -> khong lam gi
            end
        endcase
    end

endmodule
