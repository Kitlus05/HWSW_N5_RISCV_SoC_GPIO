// no_resp_slave.v
// AXI Slave nhan AWVALID nhung KHONG BAO GIO len AWREADY
// -> gia lap hanh vi "khong co slave" dung nghia
`timescale 1ns/1ps
module no_resp_slave(
    input  wire        clk,
    input  wire        rst_n,
    // AXI4-Lite Slave
    input  wire [31:0] S_AXI_AWADDR,
    input  wire        S_AXI_AWVALID,
    output wire        S_AXI_AWREADY,  // LUON = 0
    input  wire [31:0] S_AXI_WDATA,
    input  wire [3:0]  S_AXI_WSTRB,
    input  wire        S_AXI_WVALID,
    output wire        S_AXI_WREADY,   // LUON = 0
    output wire [1:0]  S_AXI_BRESP,
    output wire        S_AXI_BVALID,   // LUON = 0
    input  wire        S_AXI_BREADY,
    input  wire [31:0] S_AXI_ARADDR,
    input  wire        S_AXI_ARVALID,
    output wire        S_AXI_ARREADY,  // LUON = 0
    output wire [31:0] S_AXI_RDATA,
    output wire [1:0]  S_AXI_RRESP,
    output wire        S_AXI_RVALID,   // LUON = 0
    input  wire        S_AXI_RREADY
);
    // Khong phan hoi bat cu thu gi
    assign S_AXI_AWREADY = 1'b0;
    assign S_AXI_WREADY  = 1'b0;
    assign S_AXI_BVALID  = 1'b0;
    assign S_AXI_BRESP   = 2'b00;
    assign S_AXI_ARREADY = 1'b0;
    assign S_AXI_RVALID  = 1'b0;
    assign S_AXI_RDATA   = 32'h0;
    assign S_AXI_RRESP   = 2'b00;
endmodule