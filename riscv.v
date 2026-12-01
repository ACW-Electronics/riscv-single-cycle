`timescale 1ns/1ps

module riscv(
    input clk, rst,
    input [31:0] instr, readdata,
    output [31:0] pc, aluresult, writedata,
    output memwrite
);
    wire regwrite, alusrcb, zero, negative, overflow, carry, funct7b5;
    wire [1:0] alusrca, resultsrc, pcsrc;
    wire [2:0] immsrc, funct3;
    wire [3:0] aluctrl;
    wire [6:0] op;

    assign op = instr[6:0];
    assign funct3 = instr[14:12];
    assign funct7b5 = instr[30];

    controller riscvcontroller(.op(op), .funct3(funct3), .funct7b5(funct7b5), .zero(zero), .negative(negative), .overflow(overflow), .carry(carry), .regwrite(regwrite), .memwrite(memwrite), .alusrcb(alusrcb), .resultsrc(resultsrc), .alusrca(alusrca), .pcsrc(pcsrc), .immsrc(immsrc), .aluctrl(aluctrl));
    
    datapath riscvdatapath(.clk(clk), .rst(rst), .alusrcb(alusrcb), .regwrite(regwrite), .resultsrc(resultsrc), .pcsrc(pcsrc), .alusrca(alusrca), .immsrc(immsrc), .aluctrl(aluctrl), .instr(instr), .readdata(readdata), .zero(zero), .negative(negative), .overflow(overflow), .carry(carry), .aluresult(aluresult), .writedata(writedata), .pc(pc));

    imem riscvimem(.pc(pc), .rd(instr));
    
    dmem riscvdmem(.clk(clk), .we(memwrite), .a(aluresult), .wd(writedata), .rd(resultmux));

endmodule