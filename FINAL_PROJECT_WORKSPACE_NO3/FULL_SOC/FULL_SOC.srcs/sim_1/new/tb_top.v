`timescale 1ns/1ps
module tb_top;
    reg clk;
    reg ext_reset_in;   // ??a vào Processor System Reset

    FULL_SOC_DB_wrapper dut (
        .sys_clock(clk),           // ten port tuy vao ten IP clock ban dat trong BD
        .reset_rtl(ext_reset_in)  // ten port tuy theo external port ban tao
    );

    initial clk = 0;
    always #5 clk = ~clk;   // 100MHz

    initial begin
        ext_reset_in = 1;   // gia su active-high tu ben ngoai, PS reset se dao cuc tinh
        #100;
        ext_reset_in = 0;
        #100000; 
        $finish;
    end

    initial begin
        $dumpfile("tb_top.vcd");
        $dumpvars(0, tb_top);
    end
endmodule