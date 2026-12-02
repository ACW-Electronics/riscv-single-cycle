`timescale 1ns/1ps

module top(
    input clk, rst,
    output [31:0] dataadr, writedata,
    output memwrite
);
    wire [31:0] pc, instr, readdata;
    riscv topriscv(.clk(clk), .rst(rst), .instr(instr), .readdata(readdata), .pc(pc), .aluresult(dataadr), .writedata(writedata), .memwrite(memwrite));

    imem topimem(.pc(pc), .rd(instr));
    
    dmem topdmem(.clk(clk), .we(memwrite), .a(dataadr), .wd(writedata), .rd(readdata));

endmodule