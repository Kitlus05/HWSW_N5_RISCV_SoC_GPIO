// riscv_core.v - CPU single-cycle RV32I subset
// Dinh tuyen truy cap memory: 0x4000_xxxx -> AXI, con lai -> dmem noi bo
`timescale 1ns/1ps

module riscv_core(
    input  wire        clk,
    input  wire        rst_n,

    // Instruction memory
    output wire [31:0] imem_addr,
    input  wire [31:0] imem_instr,

    // Local data memory
    output wire [31:0] dmem_addr,
    output wire [31:0] dmem_wdata,
    output wire         dmem_we,
    output wire         dmem_re,
    input  wire [31:0] dmem_rdata,

    // AXI-side simplified interface (noi vao axi_lite_master)
    output wire [31:0] axi_addr,
    output wire [31:0] axi_wdata,
    output wire         axi_we,
    output wire         axi_re,
    input  wire [31:0] axi_rdata,
    input  wire         axi_ready
);

    // ---------------- PC ----------------
    reg [31:0] pc;
    wire [31:0] pc_next;
    wire stall; // = 1 khi dang cho AXI

    assign imem_addr = pc;

    // ---------------- Fetch/Decode ----------------
    wire [31:0] instr = imem_instr;

    wire [6:0] opcode; wire [4:0] rd, rs1, rs2;
    wire [2:0] funct3; wire [6:0] funct7;
    wire [31:0] imm;
    wire reg_write, mem_read, mem_write, branch, jump, alu_src;
    wire [1:0] wb_sel;
    wire [3:0] alu_ctrl;

    decoder u_decoder(
        .instr(instr), .opcode(opcode), .rd(rd), .rs1(rs1), .rs2(rs2),
        .funct3(funct3), .funct7(funct7), .imm(imm),
        .reg_write(reg_write), .mem_read(mem_read), .mem_write(mem_write),
        .branch(branch), .jump(jump), .alu_src(alu_src), .wb_sel(wb_sel),
        .alu_ctrl(alu_ctrl)
    );

    // ---------------- Register file ----------------
    wire [31:0] rdata1, rdata2;
    wire [31:0] wb_data;
    wire reg_write_en = reg_write & ~stall;

    regfile u_regfile(
        .clk(clk), .we(reg_write_en), .rs1(rs1), .rs2(rs2), .rd(rd),
        .wdata(wb_data), .rdata1(rdata1), .rdata2(rdata2)
    );

    // ---------------- ALU ----------------
    wire [31:0] alu_a = (opcode == 7'b0010111) ? pc : rdata1; // AUIPC dung PC
    wire [31:0] alu_b = alu_src ? imm : rdata2;
    wire [31:0] alu_result;
    wire alu_zero;

    alu u_alu(.a(alu_a), .b(alu_b), .ctrl(alu_ctrl), .result(alu_result), .zero(alu_zero));

    // ---------------- Memory address decode ----------------
    // Vung AXI GPIO mac dinh Vivado gan: 0x4000_0000 - 0x4000_FFFF
    wire is_axi_region = (alu_result[31:16] == 16'h4000);

    assign dmem_addr  = alu_result;
    assign dmem_wdata = rdata2;
    assign dmem_we    = mem_write & ~is_axi_region;
    assign dmem_re    = mem_read  & ~is_axi_region;

    // want_axi: lenh hien tai can truy cap vung AXI (giu nguyen suot thoi gian stall
    // vi PC/instr khong doi cho toi khi stall=0)
    wire want_axi = (mem_read | mem_write) & is_axi_region;

    // axi_busy: bat len ngay khi bat dau giao dich, tat khi axi_ready ve.
    // Dam bao axi_we/axi_re CHI phat xung dung 1 chu ky (canh dau tien).
    reg axi_busy;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            axi_busy <= 1'b0;
        else if (want_axi && !axi_busy)
            axi_busy <= 1'b1;
        else if (axi_busy && axi_ready)
            axi_busy <= 1'b0;
    end

    assign axi_addr  = alu_result;
    assign axi_wdata = rdata2;
    assign axi_we    = want_axi & mem_write & ~axi_busy;
    assign axi_re    = want_axi & mem_read  & ~axi_busy;

    // stall: giu PC/regfile dung yen cho toi khi axi_ready bao giao dich xong
    assign stall = want_axi & ~axi_ready;

    // ---------------- Writeback mux ----------------
    wire [31:0] mem_rdata_final = is_axi_region ? axi_rdata : dmem_rdata;

    assign wb_data = (wb_sel == 2'd0) ? alu_result       :
                      (wb_sel == 2'd1) ? mem_rdata_final  :
                      (wb_sel == 2'd2) ? (pc + 32'd4)      :
                                          imm;              // LUI

    // ---------------- Branch / Jump resolution ----------------
    wire branch_taken = branch & ((funct3 == 3'b000) ? alu_zero : ~alu_zero); // beq / bne
    wire [31:0] pc_plus4 = pc + 32'd4;
    wire [31:0] branch_target = pc + imm;
    wire [31:0] jalr_target   = (rdata1 + imm) & ~32'd1;

    assign pc_next = (opcode == 7'b1100111) ? jalr_target :      // jalr
                      (opcode == 7'b1101111) ? (pc + imm)  :      // jal
                      (branch_taken)          ? branch_target :
                                                 pc_plus4;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) pc <= 32'd0;
        else if (!stall) pc <= pc_next;
    end

endmodule
