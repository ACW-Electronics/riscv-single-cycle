`timescale 1ns/1ps

module top_tb();
    reg clk, rst;
    wire [31:0] dataadr, writedata;
    wire memwrite;
    top riscvcpu(.clk(clk), .rst(rst), .dataadr(dataadr), .writedata(writedata), .memwrite(memwrite));

    initial begin
        clk = 0;
        rst = 1;
        #22
        rst = 0;
    end

    initial begin
        #1000;
        $display("FAIL timeout");
        $finish;
    end

    always #5 clk = ~clk;

    always @(negedge clk) begin
        if(memwrite) begin
            if(dataadr == 100 && writedata == 17) begin
                $display("PASS");
                $finish;
            end
            else begin
                $display("FAIL: dataadr=%0d writedata=%0d", dataadr, writedata);
                $finish;
            end
        end
    end

endmodule