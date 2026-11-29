`timescale 1ns/1ps

module branch(
    input zero, negative, overflow, carry,
    input [2:0] funct3,
    output reg taken
);
    always @(*) begin
        case(funct3)
            3'b000: taken = zero;                     //beq
            3'b001: taken = ~zero;                    //bne
            3'b100: taken = negative ^ overflow;      //blt
            3'b101: taken = ~(negative ^ overflow);   //bge
            3'b110: taken = ~carry;                   //bltu
            3'b111: taken = carry;                    //bgeu
            default: taken = 1'b0;
        endcase
    end


endmodule