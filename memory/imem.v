`timescale 1ns/1ps

module imem
    #(parameter FILE = "../tests/prog.hex")(
    input [31:0] pc,
    output [31:0] rd
);
    reg [31:0] ram [0:63];
    wire [5:0] index;
    assign index = pc[7:2];
    assign rd = ram[index];
    initial begin
        $readmemh(FILE, ram);
    end
endmodule