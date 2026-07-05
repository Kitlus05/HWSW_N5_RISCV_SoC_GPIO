// regfile.v - 32 thanh ghi x0..x31, x0 luon = 0
`timescale 1ns/1ps

module regfile(
    input  wire        clk,
    input  wire         we,
    input  wire [4:0]   rs1,
    input  wire [4:0]   rs2,
    input  wire [4:0]   rd,
    input  wire [31:0]  wdata,
    output wire [31:0]  rdata1,
    output wire [31:0]  rdata2
);
    reg [31:0] regs [0:31];
    integer i;
    initial begin
        for (i = 0; i < 32; i = i + 1) regs[i] = 32'd0;
    end

    always @(posedge clk) begin
        if (we && rd != 5'd0)
            regs[rd] <= wdata;
    end

    assign rdata1 = (rs1 == 5'd0) ? 32'd0 : regs[rs1];
    assign rdata2 = (rs2 == 5'd0) ? 32'd0 : regs[rs2];
endmodule
