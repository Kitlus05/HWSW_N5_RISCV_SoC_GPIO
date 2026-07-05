// imem.v - Instruction memory, doc tu file .hex (dinh dang $readmemh)
`timescale 1ns/1ps

module imem #(
    parameter DEPTH = 1024   // so word 32-bit (4KB mac dinh)
)(
    input  wire [31:0] addr,   // byte address
    output wire [31:0] instr
);
    reg [31:0] mem [0:DEPTH-1];

    initial begin
        // Sua ten file cho dung khi bo vao project sim
        $readmemh("program.hex", mem);
    end

    // addr la byte address, ma memory luu theo word -> chia 4
    assign instr = mem[addr[31:2]];
endmodule
