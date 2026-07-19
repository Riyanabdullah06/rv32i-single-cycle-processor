`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/18/2026 08:15:26 PM
// Design Name: 
// Module Name: Processor_tb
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

module Processor_tb;

reg clk;
reg reset;

Processor uut(

    .clk(clk),
    .reset(reset)

);

//----------------------------
// Clock
//----------------------------

initial
begin

    clk = 0;

    forever #5 clk = ~clk;

end

//----------------------------
// Reset
//----------------------------

initial
begin

    reset = 1;

    #20;

    reset = 0;

end

//----------------------------
// End Simulation
//----------------------------

initial
begin

    #300;

    $finish;

end

endmodule
