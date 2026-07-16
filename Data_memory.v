`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.02.2026 14:26:00
// Design Name: 
// Module Name: data_mem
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


module Data_Mem(input clk ,rst,memwrite,memread,
                input [31:0]read_address,write_data,
                output [31:0] mem_data_out );
integer i;
reg[31:0]D_mem[63:0];
always @ (posedge clk or posedge rst) begin
    if( rst) begin
          for(i =0;i<32;i=i+1) begin
                D_mem[i]<=32'b00;
          end       
    end
    else if (memwrite) begin
        D_mem[read_address]<=write_data;
    end 
end

assign mem_data_out= (memread)? D_mem[read_address]: 32'b00;
endmodule
