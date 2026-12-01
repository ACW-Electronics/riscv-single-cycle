`timescale 1ns/1ps

module dmem(
    input clk, we,
    input [31:0] a, wd,
    output [31:0] rd
);
    reg [31:0] ram [0:63];
    wire [5:0] index;
    assign index = a[7:2];
    assign rd = ram[index];
    always @(posedge clk) begin
        if(we) begin
            ram[index] <= wd;
        end
    end
endmodule