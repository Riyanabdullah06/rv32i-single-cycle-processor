`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/16/2026 09:58:28 AM
// Design Name: 
// Module Name: RegisterFile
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


module RegisterFile(

    input clk,

    input [4:0] addr1,
    input [4:0] addr2,

    input [4:0] wr_addr,

    input [31:0] data_in,

    input wr_en,

    output [31:0] data1,
    output [31:0] data2

);

reg [31:0] registers [0:31];

// Read ports (combinational)
assign data1 = (addr1 == 5'd0) ? 32'd0 : registers[addr1];  //its a fall safe it can also be like assign data1 = registers[addr1]
assign data2 = (addr2 == 5'd0) ? 32'd0 : registers[addr2];

// Write port (sequential)
always @(posedge clk)
begin
    if (wr_en && wr_addr != 5'd0)
        registers[wr_addr] <= data_in;
end

endmodule
