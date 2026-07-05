// axi_lite_master.v
// Cau noi don gian: nhan yeu cau read/write tu core (1 giao dich tai 1 thoi diem)
// va thuc hien bat tay AXI4-Lite chuan (5 kenh: AW, W, B, AR, R).
// Core se bi "stall" (ready=0) cho toi khi giao dich AXI hoan tat.
`timescale 1ns/1ps

module axi_lite_master(
    input  wire        clk,
    input  wire        rst_n,

    // ---- Giao tiep phia core (don gian hoa) ----
    input  wire [31:0] core_addr,
    input  wire [31:0] core_wdata,
    input  wire         core_we,     // yeu cau ghi (1 xung)
    input  wire         core_re,     // yeu cau doc (1 xung)
    output reg  [31:0]  core_rdata,
    output reg           core_ready, // = 1 khi giao dich xong (1 xung)

    // ---- AXI4-Lite Master interface (noi ra AXI GPIO / Interconnect) ----
    output reg  [31:0] M_AXI_AWADDR,
    output reg          M_AXI_AWVALID,
    input  wire          M_AXI_AWREADY,

    output reg  [31:0] M_AXI_WDATA,
    output reg  [3:0]  M_AXI_WSTRB,
    output reg          M_AXI_WVALID,
    input  wire          M_AXI_WREADY,

    input  wire [1:0]  M_AXI_BRESP,
    input  wire          M_AXI_BVALID,
    output reg           M_AXI_BREADY,

    output reg  [31:0] M_AXI_ARADDR,
    output reg           M_AXI_ARVALID,
    input  wire          M_AXI_ARREADY,

    input  wire [31:0] M_AXI_RDATA,
    input  wire [1:0]  M_AXI_RRESP,
    input  wire          M_AXI_RVALID,
    output reg           M_AXI_RREADY
);

    localparam IDLE        = 3'd0;
    localparam WRITE_ADDR  = 3'd1;
    localparam WRITE_DATA  = 3'd2;
    localparam WRITE_RESP  = 3'd3;
    localparam READ_ADDR   = 3'd4;
    localparam READ_DATA   = 3'd5;
    localparam DONE        = 3'd6;

    reg [2:0] state;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state         <= IDLE;
            M_AXI_AWVALID <= 1'b0;
            M_AXI_WVALID  <= 1'b0;
            M_AXI_BREADY  <= 1'b0;
            M_AXI_ARVALID <= 1'b0;
            M_AXI_RREADY  <= 1'b0;
            core_ready    <= 1'b0;
            core_rdata    <= 32'd0;
            M_AXI_AWADDR  <= 32'd0;
            M_AXI_ARADDR  <= 32'd0;
            M_AXI_WDATA   <= 32'd0;
            M_AXI_WSTRB   <= 4'b1111;
        end else begin
            core_ready <= 1'b0; // mac dinh, chi len 1 khi DONE

            case (state)
                IDLE: begin
                    if (core_we) begin
                        M_AXI_AWADDR  <= core_addr;
                        M_AXI_WDATA   <= core_wdata;
                        M_AXI_WSTRB   <= 4'b1111;
                        M_AXI_AWVALID <= 1'b1;
                        M_AXI_WVALID  <= 1'b1;
                        state <= WRITE_ADDR;
                    end else if (core_re) begin
                        M_AXI_ARADDR  <= core_addr;
                        M_AXI_ARVALID <= 1'b1;
                        state <= READ_ADDR;
                    end
                end

                // ---- WRITE ----
                WRITE_ADDR: begin
                    if (M_AXI_AWREADY) M_AXI_AWVALID <= 1'b0;
                    if (M_AXI_WREADY)  M_AXI_WVALID  <= 1'b0;
                    if ((M_AXI_AWREADY || !M_AXI_AWVALID) &&
                        (M_AXI_WREADY  || !M_AXI_WVALID)) begin
                        M_AXI_BREADY <= 1'b1;
                        state <= WRITE_RESP;
                    end
                end

                WRITE_RESP: begin
                    if (M_AXI_BVALID) begin
                        M_AXI_BREADY <= 1'b0;
                        core_ready   <= 1'b1; // bao core: ghi xong
                        state        <= IDLE;
                    end
                end

                // ---- READ ----
                READ_ADDR: begin
                    if (M_AXI_ARREADY) begin
                        M_AXI_ARVALID <= 1'b0;
                        M_AXI_RREADY  <= 1'b1;
                        state <= READ_DATA;
                    end
                end

                READ_DATA: begin
                    if (M_AXI_RVALID) begin
                        core_rdata   <= M_AXI_RDATA;
                        M_AXI_RREADY <= 1'b0;
                        core_ready   <= 1'b1; // bao core: doc xong, du lieu san sang
                        state        <= IDLE;
                    end
                end

                default: state <= IDLE;
            endcase
        end
    end

endmodule
