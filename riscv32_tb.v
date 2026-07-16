`timescale 1ns / 1ps

module riscv32_tb;

   
    reg clk;
    reg rst;

    
    riscv32 DUT (
        .clk(clk),
        .rst(rst)
    );

   
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  
    end

   
    initial begin
        rst = 1;         
   #5     rst = 0;          
    end

    initial begin
        $dumpfile("riscv32_tb.vcd");  
        $dumpvars(0, riscv32_tb);

        #150;   
        $finish;
    end

endmodule
