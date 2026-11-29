`timescale 1ns/1ps

module datapath (
    input clk, rst, alusrcb, regwrite,
    input [1:0] resultsrc, pcsrc, alusrca,
    input [2:0] immsrc,
    input [3:0] aluctrl,
    input [31:0] instr, readdata,
    output zero, negative, overflow, carry,
    output [31:0] aluresult, writedata, pc
);
    wire [31:0] pcnext, pctarget, pcplus4, immext, srca, srcb, result, rd1;
    flopr pcreg (.clk(clk), .rst(rst), .d(pcnext), .q(pc));
    thirty_two_bit_adder pcadd4(.a(pc), .b(32'd4), .sum(pcplus4), .cin(1'b0), .cout());
    thirty_two_bit_adder pcaddbranch(.a(pc), .b(immext), .sum(pctarget), .cin(1'b0), .cout());
    mux3 pcmux(.d0(pcplus4), .d1(pctarget), .d2({aluresult[31:1], 1'b0}), .sel(pcsrc), .y(pcnext));
    regfile regfile(.clk(clk), .we(regwrite), .a1(instr[19:15]), .a2(instr[24:20]), .a3(instr[11:7]), .wd3(result), .rd1(rd1), .rd2(writedata));
    extender ext(.instr(instr[31:7]), .immsrc(immsrc), .immext(immext));
    mux3 srcamux(.d0(rd1), .d1(pc), .d2(32'b0), .sel(alusrca), .y(srca));
    mux2 srcbmux(.d0(writedata), .d1(immext), .sel(alusrcb), .y(srcb));
    alu alu(.a(srca), .b(srcb), .F(aluctrl), .out(aluresult), .zero(zero), .negative(negative), .overflow(overflow), .carry(carry));
    mux3 resultmux(.d0(aluresult), .d1(readdata), .d2(pcplus4), .sel(resultsrc), .y(result));
    
endmodule
