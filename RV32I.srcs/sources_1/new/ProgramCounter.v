`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/15/2026 10:09:56 PM
// Design Name: 
// Module Name: ProgramCounter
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


module ProgramCounter(

    input clk,
    input reset,

    input [31:0] next_pc,

    output reg [31:0] pc

);

always @(posedge clk)
begin

    if(reset)
        pc <= 32'd0;

    else
        pc <= next_pc;

end

endmodule