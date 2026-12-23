`timescale 1ns/1ps
module tb_cla4;
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] Sum;
    wire Cout;
    reg [4:0] expected;
    integer i, j, k;

    cla4 dut (.A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));

    initial begin
        $dumpfile("build/cla4.vcd");
        $dumpvars(0, tb_cla4);
        for (i = 0; i < 16; i = i + 1)
            for (j = 0; j < 16; j = j + 1)
                for (k = 0; k < 2; k = k + 1) begin
                    A = i; B = j; Cin = k;
                    expected = i + j + k;
                    #1;
                    if ({Cout, Sum} !== expected)
                        $fatal(1, "CLA4 failed: A=%h B=%h Cin=%b", A, B, Cin);
                end
        $display("PASS: 4-bit CLA (512 combinations)");
        $finish;
    end
endmodule
