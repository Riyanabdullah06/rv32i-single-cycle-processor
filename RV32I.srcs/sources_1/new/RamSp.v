`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/16/2026 09:13:03 AM
// Design Name: 
// Module Name: RamSp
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

module RamSp
#(
    parameter RAM_WIDTH       = 32,
    parameter RAM_ADDR_BITS   = 9,
    parameter DATA_FILE       = "data_file.txt",
    parameter INIT_START_ADDR = 0,
    parameter INIT_END_ADDR   = 10
)
(
    input Clk,
    input [(RAM_WIDTH/8)-1:0] WrEn,
    input [RAM_ADDR_BITS-1:0] Addr,
    input [RAM_WIDTH-1:0] WrData,
    output [RAM_WIDTH-1:0] RdData
);

reg [RAM_WIDTH-1:0] RamArray [0:(2**RAM_ADDR_BITS)-1];

integer i;

initial
    $readmemh(DATA_FILE, RamArray, INIT_START_ADDR, INIT_END_ADDR);

always @(posedge Clk)
begin
    for(i=0; i<(RAM_WIDTH/8); i=i+1)
    begin
        if(WrEn[i])
            RamArray[Addr][i*8 +: 8] <= WrData[i*8 +: 8];
    end
end

assign RdData = RamArray[Addr];

endmodule