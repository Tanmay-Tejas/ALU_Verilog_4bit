`timescale 1ns/1ps
module tb_alu4;
    reg [3:0] A, B;
    reg [2:0] OP;
    wire [3:0] Y_rca, Y_cla;
    wire C_rca, Z_rca, V_rca;
    wire C_cla, Z_cla, V_cla;

    reg [6:0] expected;
    reg [4:0] temp;
    reg [3:0] ref_y;
    reg ref_c, ref_v, ref_z;
    integer a, b, op;

    alu_rca #(.N(4)) dut_rca (
        .A(A), .B(B), .OP(OP), .Y(Y_rca),
        .Cout(C_rca), .Zero(Z_rca), .Overflow(V_rca)
    );

    alu_cla #(.N(4)) dut_cla (
        .A(A), .B(B), .OP(OP), .Y(Y_cla),
        .Cout(C_cla), .Zero(Z_cla), .Overflow(V_cla)
    );

    task calculate_reference;
        input [3:0] x, y;
        input [2:0] code;
        begin
            ref_y = 4'b0000;
            ref_c = 1'b0;
            ref_v = 1'b0;
            temp = 5'b00000;
            case (code)
                3'b000: begin
                    temp = {1'b0,x} + {1'b0,y};
                    ref_y = temp[3:0];
                    ref_c = temp[4];
                    ref_v = (x[3] == y[3]) && (ref_y[3] != x[3]);
                end
                3'b001: begin
                    temp = {1'b0,x} + {1'b0,~y} + 5'd1;
                    ref_y = temp[3:0];
                    ref_c = temp[4];
                    ref_v = (x[3] != y[3]) && (ref_y[3] != x[3]);
                end
                3'b010: ref_y = x & y;
                3'b011: ref_y = x | y;
                3'b100: ref_y = x ^ y;
                3'b101: ref_y = ~x;
                3'b110: ref_y = ~(x & y);
                3'b111: ref_y = ~(x | y);
            endcase
            ref_z = (ref_y == 4'b0000);
            expected = {ref_c, ref_v, ref_z, ref_y};
        end
    endtask

    initial begin
        $dumpfile("build/alu4.vcd");
        $dumpvars(0, tb_alu4);
        for (a = 0; a < 16; a = a + 1)
            for (b = 0; b < 16; b = b + 1)
                for (op = 0; op < 8; op = op + 1) begin
                    A = a; B = b; OP = op;
                    calculate_reference(A, B, OP);
                    #1;
                    if ({C_rca,V_rca,Z_rca,Y_rca} !== expected)
                        $fatal(1, "4-bit RCA ALU mismatch A=%h B=%h OP=%b", A, B, OP);
                    if ({C_cla,V_cla,Z_cla,Y_cla} !== expected)
                        $fatal(1, "4-bit CLA ALU mismatch A=%h B=%h OP=%b", A, B, OP);
                end
        $display("PASS: 4-bit RCA and CLA ALUs (2048 cases each)");
        $finish;
    end
endmodule
