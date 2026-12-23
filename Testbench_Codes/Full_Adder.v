`timescale 1ns/1ps
module tb_full_adder;
    reg A, B, Cin;
    wire Sum, Cout;
    integer i;

    full_adder dut (.A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));

    initial begin
        $dumpfile("build/full_adder.vcd");
        $dumpvars(0, tb_full_adder);
        for (i = 0; i < 8; i = i + 1) begin
            {A, B, Cin} = i[2:0];
            #1;
            if ({Cout, Sum} !== ({1'b0, A} + {1'b0, B} + {1'b0, Cin}))
                $fatal(1, "Full adder failed for A=%b B=%b Cin=%b", A, B, Cin);
        end
        $display("PASS: 1-bit full adder (8 combinations)");
        $finish;
    end
endmodule
