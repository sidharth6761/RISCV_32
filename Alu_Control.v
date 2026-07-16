`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.02.2026 13:55:08
// Design Name: 
// Module Name: alu_ctrl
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

//pg 350
module alu_ctrl(   input fun7,
                   input [2:0] fun3,
                   input [1:0] alu_op
                   ,output reg [3:0] control_out);
    
always @(*)begin
    case({alu_op,fun7,fun3})
        6'b000000: control_out<= 4'b0010;
         6'b010000: control_out<= 4'b0110;
      6'b100000: control_out<= 4'b0010;
      6'b101000: control_out<= 4'b0110;
      6'b100111: control_out<= 4'b0000;
          6'b100110: control_out<= 4'b0001;
     endcase
 end   
endmodule
