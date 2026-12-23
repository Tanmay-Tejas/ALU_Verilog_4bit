// Parameterized ripple-carry adder.
// Carry propagates from bit 0 toward the most significant bit.
module rca #(
    parameter N = 4
) (
    input  wire [N-1:0] A,
    input  wire [N-1:0] B,
    input  wire         Cin,
    output wire [N-1:0] Sum,
    output wire         Cout
);
    wire [N:0] carry;
    assign carry[0] = Cin;
    assign Cout = carry[N];

    genvar i;
    generate
        for (i = 0; i < N; i = i + 1) begin : gen_full_adders
            full_adder fa (
                .A(A[i]),
                .B(B[i]),
                .Cin(carry[i]),
                .Sum(Sum[i]),
                .Cout(carry[i+1])
            );
        end
    endgenerate
endmodule
