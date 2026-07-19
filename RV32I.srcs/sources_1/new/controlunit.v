`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/16/2026 01:30:00 PM
// Design Name: 
// Module Name: controlunit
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


module ControlUnit(

    input [31:0] instruction,
    input Zero,

    output reg SrcSel,
    output reg MemWrite,
    output reg RegWrite,

    output reg [1:0] RegWB,

    output reg AuipcSel,
    output reg BranchPcSel,
    output reg JalrPcSel,

    output reg [3:0] AluSel

);

wire [6:0] opcode;
wire [2:0] funct3;
wire [6:0] funct7;

assign opcode = instruction[6:0];
assign funct3 = instruction[14:12];
assign funct7 = instruction[31:25];

always @(*)
begin

    //-------------------------
    // Default values
    //-------------------------

    SrcSel      = 0;
    MemWrite    = 0;
    RegWrite    = 0;

    RegWB       = 2'b00;

    AuipcSel    = 0;
    BranchPcSel = 0;
    JalrPcSel   = 0;

    AluSel      = 4'b0000;

    case(opcode)

    //-------------------------------------------------
    // R-Type
    // ADD SUB
    //-------------------------------------------------
    7'b0110011:
    begin

        RegWrite = 1;
        SrcSel   = 0;
        RegWB    = 2'b00;

        case(funct3)

3'b000:
begin
    if(funct7 == 7'b0000000)
        AluSel = 4'b0000;      // ADD
    else
        AluSel = 4'b0001;      // SUB
end

3'b111:
    AluSel = 4'b0010;          // AND

3'b110:
    AluSel = 4'b0011;          // OR

3'b100:
    AluSel = 4'b0100;          // XOR

3'b001:
    AluSel = 4'b0101;          // SLL

3'b101:
begin
    if(funct7 == 7'b0000000)
        AluSel = 4'b0110;      // SRL
    else
        AluSel = 4'b0111;      // SRA
end

3'b010:
    AluSel = 4'b1000;          // SLT

3'b011:
    AluSel = 4'b1001;          // SLTU

default:
    AluSel = 4'b0000;

endcase

    end

    //-------------------------------------------------
    // ADDI
    //-------------------------------------------------
    7'b0010011:
    begin

        RegWrite = 1;

        SrcSel = 1;

        RegWB = 2'b00;

        AluSel = 4'b0000;

    end

    //-------------------------------------------------
    // LW
    //-------------------------------------------------
    7'b0000011:
    begin

        RegWrite = 1;

        SrcSel = 1;

        RegWB = 2'b01;

        AluSel = 4'b0000;

    end

    //-------------------------------------------------
    // SW
    //-------------------------------------------------
    7'b0100011:
    begin

        MemWrite = 1;

        SrcSel = 1;

        AluSel = 4'b0000;

    end

    //-------------------------------------------------
    // BEQ
    //-------------------------------------------------
    7'b1100011:
    begin

        SrcSel = 0;

        AluSel = 4'b0001;

        if(Zero)
            BranchPcSel = 1;
        else
            BranchPcSel = 0;

    end

    //-------------------------------------------------
    // JAL
    //-------------------------------------------------
    7'b1101111:
    begin

        RegWrite = 1;

        RegWB = 2'b10;

        BranchPcSel = 1;

    end

    //-------------------------------------------------
    // JALR
    //-------------------------------------------------
    7'b1100111:
    begin

        RegWrite = 1;

        SrcSel = 1;

        RegWB = 2'b10;

        JalrPcSel = 1;

        AluSel = 4'b0000;

    end

    //-------------------------------------------------
    // AUIPC
    //-------------------------------------------------
    7'b0010111:
    begin

        RegWrite = 1;

        SrcSel = 1;

        AuipcSel = 1;

        RegWB = 2'b00;

        AluSel = 4'b0000;

    end

    //-------------------------------------------------
    // LUI
    //-------------------------------------------------
    7'b0110111:
    begin

        RegWrite = 1;

        RegWB = 2'b11;

    end

    //-------------------------------------------------
    // Default
    //-------------------------------------------------
    default:
    begin

        SrcSel      = 0;
        MemWrite    = 0;
        RegWrite    = 0;

        RegWB       = 2'b00;

        AuipcSel    = 0;
        BranchPcSel = 0;
        JalrPcSel   = 0;

        AluSel      = 4'b0000;

    end

    endcase

end

endmodule