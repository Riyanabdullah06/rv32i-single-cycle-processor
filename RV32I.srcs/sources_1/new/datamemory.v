`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/16/2026 03:09:08 PM
// Design Name: 
// Module Name: datamemory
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


module DataMemory(

    input clk,

    input MemWrite,

    input [31:0] Address,

    input [31:0] WriteData,

    output [31:0] ReadData

);

reg [31:0] memory [0:255];

always @(posedge clk)
begin

    if(MemWrite)

        memory[Address[9:2]] <= WriteData;

end

assign ReadData = memory[Address[9:2]];

endmodule