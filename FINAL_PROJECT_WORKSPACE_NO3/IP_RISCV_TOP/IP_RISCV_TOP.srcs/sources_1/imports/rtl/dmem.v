// dmem.v - Local data memory (dung cho stack / bien, KHONG phai vung AXI)
`timescale 1ns/1ps

module dmem #(
    parameter DEPTH = 1024
)(
    input  wire        clk,
    input  wire [31:0] addr,   // byte address
    input  wire [31:0] wdata,
    input  wire        we,
    input  wire        re,
    output wire [31:0] rdata
);
    reg [31:0] mem [0:DEPTH-1];
    integer i;
    initial begin
        for (i = 0; i < DEPTH; i = i + 1) mem[i] = 32'd0;
    end

    always @(posedge clk) begin
        if (we) mem[addr[31:2]] <= wdata;
    end

    assign rdata = mem[addr[31:2]];
endmodule
