`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.02.2026 19:57:13
// Design Name: 
// Module Name: Immediate_Gen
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


module Immediate_Gen(input [6:0] opcode,
input [31:0] instruction,
output reg [31:0] immediate_exit );

always @ (*) begin
    case (opcode) 
        7'b0000011: immediate_exit={{20{instruction [31]}}, instruction [31:20]};
        7'b0100011: immediate_exit={{20{instruction [31] }}, instruction [31:25], instruction [11:7]};
        7'b1100011: immediate_exit= {{19{instruction [31]}}, instruction [11], instruction [30:25], instruction [11:8], 1'b0};
        
    endcase
end
endmodule
