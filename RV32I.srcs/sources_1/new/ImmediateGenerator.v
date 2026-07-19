`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/16/2026 11:38:07 AM
// Design Name: 
// Module Name: ImmediateGenerator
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


module ImmediateGenerator(

    input  [31:0] instruction,
    output reg [31:0] immediate

);

wire [6:0] opcode;

assign opcode = instruction[6:0];

always @(*)
begin

    case(opcode)

        //=========================
        // I-Type
        // ADDI, LW, JALR
        //=========================
        7'b0010011,    // ADDI
        7'b0000011,    // LW
        7'b1100111:    // JALR
        begin
            immediate = {{20{instruction[31]}},
                         instruction[31:20]};
        end


        //=========================
        // S-Type
        // SW
        //=========================
        7'b0100011:
        begin
            immediate = {{20{instruction[31]}},
                         instruction[31:25],
                         instruction[11:7]};
        end


        //=========================
        // B-Type
        // BEQ
        //=========================
        7'b1100011:
        begin
            immediate = {{19{instruction[31]}},
                         instruction[31],
                         instruction[7],
                         instruction[30:25],
                         instruction[11:8],
                         1'b0};
        end


        //=========================
        // U-Type
        // LUI
        // AUIPC
        //=========================
        7'b0110111,    // LUI
        7'b0010111:    // AUIPC
        begin
            immediate = {instruction[31:12],
                         12'b0};
        end


        //=========================
        // J-Type
        // JAL
        //=========================
        7'b1101111:
        begin
            immediate = {{11{instruction[31]}},
                         instruction[31],
                         instruction[19:12],
                         instruction[20],
                         instruction[30:21],
                         1'b0};
        end


        //=========================
        // R-Type
        // ADD, SUB, AND...
        //=========================
        default:
        begin
            immediate = 32'd0;
        end

    endcase

end

endmodule
