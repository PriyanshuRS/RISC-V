`timescale 1ns / 1ps
module tb_bench;
    reg clk;
    reg reset;
    top_fpga dut (
        .clk(clk), .reset(reset)
    );
    always #10 clk = ~clk;
    initial begin
        clk = 0; reset = 1;
        #100 reset = 0;
        #5000;
        $display("--------------------------------------------------");
        $display("RISC-V Simulation Stopped (5us completed)");
        $display("--------------------------------------------------");
        $finish;
    end
endmodule
