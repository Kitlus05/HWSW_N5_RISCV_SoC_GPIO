// riscv_top.v - Dong goi thanh 1 IP co giao tiep AXI4-Lite Master
// Day la module se duoc "Create and Package New IP" trong Vivado
`timescale 1ns/1ps

module riscv_top #(
    parameter IMEM_DEPTH = 1024,
    parameter DMEM_DEPTH = 1024
)(
    input  wire        clk,
    input  wire        rst_n,

    // ---- AXI4-Lite Master (noi ra AXI Interconnect -> AXI GPIO) ----
    output wire [31:0] M_AXI_AWADDR,
    output wire         M_AXI_AWVALID,
    input  wire          M_AXI_AWREADY,

    output wire [31:0] M_AXI_WDATA,
    output wire [3:0]  M_AXI_WSTRB,
    output wire         M_AXI_WVALID,
    input  wire          M_AXI_WREADY,

    input  wire [1:0]  M_AXI_BRESP,
    input  wire          M_AXI_BVALID,
    output wire           M_AXI_BREADY,

    output wire [31:0] M_AXI_ARADDR,
    output wire          M_AXI_ARVALID,
    input  wire           M_AXI_ARREADY,

    input  wire [31:0] M_AXI_RDATA,
    input  wire [1:0]  M_AXI_RRESP,
    input  wire          M_AXI_RVALID,
    output wire           M_AXI_RREADY
);

    // ---- Instruction memory ----
    wire [31:0] imem_addr, imem_instr;
    imem #(.DEPTH(IMEM_DEPTH)) u_imem (
        .addr(imem_addr), .instr(imem_instr)
    );

    // ---- Local data memory ----
    wire [31:0] dmem_addr, dmem_wdata, dmem_rdata;
    wire dmem_we, dmem_re;
    dmem #(.DEPTH(DMEM_DEPTH)) u_dmem (
        .clk(clk), .addr(dmem_addr), .wdata(dmem_wdata),
        .we(dmem_we), .re(dmem_re), .rdata(dmem_rdata)
    );

    // ---- AXI-side simplified signals ----
    wire [31:0] axi_addr, axi_wdata, axi_rdata;
    wire axi_we, axi_re, axi_ready;

    // ---- Core ----
    riscv_core u_core (
        .clk(clk), .rst_n(rst_n),
        .imem_addr(imem_addr), .imem_instr(imem_instr),
        .dmem_addr(dmem_addr), .dmem_wdata(dmem_wdata),
        .dmem_we(dmem_we), .dmem_re(dmem_re), .dmem_rdata(dmem_rdata),
        .axi_addr(axi_addr), .axi_wdata(axi_wdata),
        .axi_we(axi_we), .axi_re(axi_re),
        .axi_rdata(axi_rdata), .axi_ready(axi_ready)
    );

    // ---- AXI4-Lite Master bridge ----
    axi_lite_master u_axi_master (
        .clk(clk), .rst_n(rst_n),
        .core_addr(axi_addr), .core_wdata(axi_wdata),
        .core_we(axi_we), .core_re(axi_re),
        .core_rdata(axi_rdata), .core_ready(axi_ready),

        .M_AXI_AWADDR(M_AXI_AWADDR), .M_AXI_AWVALID(M_AXI_AWVALID), .M_AXI_AWREADY(M_AXI_AWREADY),
        .M_AXI_WDATA(M_AXI_WDATA), .M_AXI_WSTRB(M_AXI_WSTRB), .M_AXI_WVALID(M_AXI_WVALID), .M_AXI_WREADY(M_AXI_WREADY),
        .M_AXI_BRESP(M_AXI_BRESP), .M_AXI_BVALID(M_AXI_BVALID), .M_AXI_BREADY(M_AXI_BREADY),
        .M_AXI_ARADDR(M_AXI_ARADDR), .M_AXI_ARVALID(M_AXI_ARVALID), .M_AXI_ARREADY(M_AXI_ARREADY),
        .M_AXI_RDATA(M_AXI_RDATA), .M_AXI_RRESP(M_AXI_RRESP), .M_AXI_RVALID(M_AXI_RVALID), .M_AXI_RREADY(M_AXI_RREADY)
    );

endmodule
