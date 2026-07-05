// alu.v
`timescale 1ns/1ps

module alu(
    input  wire [31:0] a,
    input  wire [31:0] b,
    input  wire [3:0]  ctrl,
    output reg  [31:0] result,
    output wire        zero
);
    localparam ALU_ADD   = 4'd0;
    localparam ALU_SUB   = 4'd1;
    localparam ALU_AND   = 4'd2;
    localparam ALU_OR    = 4'd3;
    localparam ALU_XOR   = 4'd4;
    localparam ALU_SLT   = 4'd5;
    localparam ALU_PASSB = 4'd6;

    always @(*) begin
        case (ctrl)
            ALU_ADD:   result = a + b;
            ALU_SUB:   result = a - b;
            ALU_AND:   result = a & b;
            ALU_OR:    result = a | b;
            ALU_XOR:   result = a ^ b;
            ALU_SLT:   result = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;
            ALU_PASSB: result = b;
            default:   result = 32'd0;
        endcase
    end

    assign zero = (result == 32'd0);
endmodule
