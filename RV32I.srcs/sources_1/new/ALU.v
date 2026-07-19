`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/16/2026 12:08:07 PM
// Design Name: 
// Module Name: ALU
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


module ALU(

    input [31:0] A,
    input [31:0] B,
    input [3:0] ALU_Control,

    output reg [31:0] Result,
    output Zero

);

always @(*)
begin

    case(ALU_Control)

        4'b0000: Result = A + B;                       // ADD

        4'b0001: Result = A - B;                       // SUB

        4'b0010: Result = A & B;                       // AND

        4'b0011: Result = A | B;                       // OR

        4'b0100: Result = A ^ B;                       // XOR

        4'b0101: Result = A << B[4:0];                 // SLL

        4'b0110: Result = A >> B[4:0];                 // SRL

        4'b0111: Result = $signed(A) >>> B[4:0];       // SRA

        4'b1000:
            Result = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;   // SLT

        4'b1001:
            Result = (A < B) ? 32'd1 : 32'd0;                     // SLTU

        default:
            Result = 32'd0;

    endcase

end

assign Zero = (Result == 32'd0);    // IF Result = 0 then Zero = 1 , vice versa

endmodule
