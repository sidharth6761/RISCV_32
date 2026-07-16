`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.02.2026 18:57:17
// Design Name: 
// Module Name: Program_Counter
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


module Program_Counter(input clk ,rst, 
                       input [31:0] pc_in, 
                       output reg [31:0] pc_out);

always @(posedge clk or posedge rst) begin
    if(rst) 
        pc_out<= 32'b00;
    else
        pc_out<=pc_in;
        
end    
endmodule


module pc_plus_4( input [31:0] frompc, 
                  output [31:0] nexttopc);
                  
         assign nexttopc = 4 + frompc;         
                  
endmodule
