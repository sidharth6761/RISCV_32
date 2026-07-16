`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.02.2026 21:53:02
// Design Name: 
// Module Name: components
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

//MUX
module mux(input sel,
 input [31:0] a,b,
 output [31:0] y);
 
 assign y = (sel==1'b0)? a:b;
 
endmodule
 
//AND_LOGIC
module and_logic(input branch,zero, 
output out);

assign out = branch & zero;

endmodule 

//ADDER
module adder(input [31:0]a,b,
output [31:0] sum);

assign sum = a+b;
endmodule
