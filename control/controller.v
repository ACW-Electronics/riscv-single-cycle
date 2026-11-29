`timescale 1ns/1ps

module controller (
    input [6:0] op,
    input [2:0] funct3,
    input funct7b5, zero, negative, overflow, carry,
    output regwrite, memwrite, alusrcb,
    output [1:0] resultsrc, alusrca, pcsrc,
    output [2:0] immsrc,
    output [3:0] aluctrl
);  
    wire [1:0] aluop;
    wire br, jump, jalr, taken;
    aludec aludec(.funct3(funct3), .funct7b5(funct7b5), .op5(op[5]), .aluop(aluop), .aluctrl(aluctrl));
    maindec maindec(.op(op), .aluop(aluop), .regwrite(regwrite), .alusrca(alusrca), .alusrcb(alusrcb), .memwrite(memwrite), .jump(jump), .branch(br), .immsrc(immsrc), .resultsrc(resultsrc), .jalr(jalr));
    branch branch(.zero(zero), .negative(negative), .overflow(overflow), .carry(carry), .funct3(funct3), .taken(taken));
    assign pcsrc = {jalr, jump | (br & taken)};

endmodule
