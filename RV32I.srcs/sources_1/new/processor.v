`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/18/2026 06:35:25 PM
// Design Name: 
// Module Name: processor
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

module Processor(

    input clk,
    input reset

);

//==============================
// Internal Wires
//==============================

wire [31:0] pc;
wire [31:0] next_pc;

wire [31:0] instruction;

wire [31:0] immediate;

wire [31:0] data1;
wire [31:0] data2;

wire [31:0] alu_input_a;
wire [31:0] alu_input_b;

wire [31:0] alu_result;

wire [31:0] memory_data;

wire [31:0] write_back_data;

wire Zero;

wire SrcSel;
wire MemWrite;
wire RegWrite;

wire [1:0] RegWB;

wire AuipcSel;
wire BranchPcSel;
wire JalrPcSel;

wire [3:0] AluSel;


//==============================
// Program Counter
//==============================

ProgramCounter PC(

    .clk(clk),
    .reset(reset),

    .next_pc(next_pc),

    .pc(pc)

);


//==============================
// Instruction Memory
//==============================

RamSp
#(
    .RAM_WIDTH(32),
    .RAM_ADDR_BITS(9),
    .DATA_FILE("Program.hex"),
    .INIT_START_ADDR(0),
    .INIT_END_ADDR(50)
)

InstructionMemory(

    .Clk(clk),

    .WrEn(4'b0000),

    .Addr(pc[10:2]),

    .WrData(32'd0),

    .RdData(instruction)

);


//==============================
// Control Unit
//==============================

ControlUnit CU(

    .instruction(instruction),
    .Zero(Zero),

    .SrcSel(SrcSel),
    .MemWrite(MemWrite),
    .RegWrite(RegWrite),

    .RegWB(RegWB),

    .AuipcSel(AuipcSel),
    .BranchPcSel(BranchPcSel),
    .JalrPcSel(JalrPcSel),

    .AluSel(AluSel)

);


//==============================
// Register File
//==============================

RegisterFile RF(

    .clk(clk),

    .addr1(instruction[19:15]),
    .addr2(instruction[24:20]),

    .wr_addr(instruction[11:7]),

    .data_in(write_back_data),

    .wr_en(RegWrite),

    .data1(data1),
    .data2(data2)

);


//==============================
// Immediate Generator
//==============================

ImmediateGenerator IG(

    .instruction(instruction),

    .immediate(immediate)

);


//==============================
// ALU Input MUX A
//==============================

assign alu_input_a =
        (AuipcSel) ? pc : data1;


//==============================
// ALU Input MUX B
//==============================

assign alu_input_b =
        (SrcSel) ? immediate : data2;


//==============================
// ALU
//==============================

ALU alu(

    .A(alu_input_a),

    .B(alu_input_b),

    .ALU_Control(AluSel),

    .Result(alu_result),

    .Zero(Zero)

);


//==============================
// Data Memory
//==============================

DataMemory DM(

    .clk(clk),

    .MemWrite(MemWrite),

    .Address(alu_result),

    .WriteData(data2),

    .ReadData(memory_data)

);


//==============================
// Write Back MUX
//==============================

assign write_back_data =

        (RegWB == 2'b00) ? alu_result :

        (RegWB == 2'b01) ? memory_data :

        (RegWB == 2'b10) ? (pc + 32'd4) :

                           immediate;


//==============================
// Next PC Logic
//==============================

assign next_pc =

        (JalrPcSel) ? alu_result :

        (BranchPcSel) ? (pc + immediate) :

                        (pc + 32'd4);


endmodule
