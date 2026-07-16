`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.02.2026 15:13:27
// Design Name: 
// Module Name: riscv32
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

 
module riscv32(input clk ,rst);

wire [31:0] pc_top  ,  instruction_top  , rd1_top , rd2_top , immediate_top ,  mux1_top, mux2_top, mux3_top,  pc_adder_top , adder_sum_out, alu_top, memdata_top;
wire reg_write_top, alusrc_top, zero_top , branch_top , and_top , memwrite_top, memread_top, memetoreg_top;
wire [1:0] aluop_top;
wire [3:0] alu_control_top;


Program_Counter PC(.clk(clk), .rst(rst), .pc_in(mux2_top), .pc_out(pc_top));                                      //DONE- 1

pc_plus_4 PC_add( .frompc(pc_top),.nexttopc(pc_adder_top));
Instruction_Memory IM( .read_address(pc_top), .instruction_out(instruction_top));           //DONE- 2

register_file RF(.clk(clk), .rst(rst),
                 .regwrite(reg_write_top), .rs1(instruction_top[19:15]),
                 .rs2(instruction_top[24:20]), .rd(instruction_top[11:7]),
                 .write_data(mux3_top), .read_data1(rd1_top), .read_data2(rd2_top));

Immediate_Gen IG(.opcode(instruction_top[31:0]), .instruction(instruction_top), .immediate_exit(immediate_top));  //DONE-4

Control_Unit CU(.instruction(instruction_top[6:0]), .Branch(branch_top),
                .MemRead(memread_top), .MemtoReg(memetoreg_top), .ALUOp(aluop_top),
                .MemWrite(memwrite_top), .ALUSrc(alusrc_top), .RegWrite(reg_write_top));

alu_ctrl AC( .fun7(instruction_top[30]),                                                                         //DONE- 6
             .fun3(instruction_top[14:12]),
             .alu_op(aluop_top),
             .control_out(alu_control_top));
             
alu ALU(.a(rd1_top),.b(mux1_top),.control_in(alu_control_top),.zero(zero_top),.result(alu_top));
   
mux mux1(.sel(alusrc_top), .a(rd2_top), .b(immediate_top), .y(mux1_top) ); //Register file ke baad wala //DONE
adder adder(.a(pc_top), .b(immediate_top), .sum(adder_sum_out)); // top right                                        //DONE -7
and_logic and_logic(.branch(branch_top), .zero(zero_top), .out(and_top));
mux mux2(.sel(and_top), .a(pc_adder_top), .b(adder_sum_out), .y(mux2_top));



Data_Mem DM(.clk(clk), .rst(rst) , .memwrite(memwrite_top),.memread(memread_top), .read_address(alu_top), .write_data(rd2_top), .mem_data_out(memdata_top));


mux mux3 ( .sel(memetoreg_top), .a(memdata_top), .b(alu_top) , .y(mux3_top));  

endmodule
