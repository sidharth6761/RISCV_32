`timescale 1ns / 1ps

module register_file (
    input clk,
    input rst,
    input regwrite,
    input [4:0] rs1, rs2, rd,
    input [31:0] write_data,
    output [31:0] read_data1,
    output [31:0] read_data2
);

reg [31:0] registers [31:0];
integer i;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        registers[0]  <= 0;
        registers[1]  <= 4;
        registers[2]  <= 2;
        registers[3]  <= 24;
        registers[4]  <= 4;
        registers[5]  <= 1;
        registers[6]  <= 44;
        registers[7]  <= 4;
        registers[8]  <= 2;
        registers[9]  <= 1;
        registers[10] <= 23;
        registers[11] <= 4;
        registers[12] <= 90;
        registers[13] <= 10;
        registers[14] <= 20;
        registers[15] <= 30;
        registers[16] <= 40;
        registers[17] <= 90;
        registers[18] <= 60;
        registers[19] <= 70;
        registers[20] <= 80;

        for (i = 21; i < 32; i = i + 1)
            registers[i] <= 0;
    end
    else begin
        if (regwrite && rd != 5'd0)
            registers[rd] <= write_data;
    end
end

assign read_data1 = registers[rs1];
assign read_data2 = registers[rs2];

endmodule
