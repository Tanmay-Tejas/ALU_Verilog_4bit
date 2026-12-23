// 4-bit carry-lookahead adder using expanded carry equations.
module cla4 (
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire       Cin,
    output wire [3:0] Sum,
    output wire       Cout
);
    wire [3:0] P;
    wire [3:0] G;
    wire C1, C2, C3, C4;

    assign P = A ^ B;
    assign G = A & B;

    assign C1 = G[0] | (P[0] & Cin);

    assign C2 = G[1]
              | (P[1] & G[0])
              | (P[1] & P[0] & Cin);

    assign C3 = G[2]
              | (P[2] & G[1])
              | (P[2] & P[1] & G[0])
              | (P[2] & P[1] & P[0] & Cin);

    assign C4 = G[3]
              | (P[3] & G[2])
              | (P[3] & P[2] & G[1])
              | (P[3] & P[2] & P[1] & G[0])
              | (P[3] & P[2] & P[1] & P[0] & Cin);

    assign Sum[0] = P[0] ^ Cin;
    assign Sum[1] = P[1] ^ C1;
    assign Sum[2] = P[2] ^ C2;
    assign Sum[3] = P[3] ^ C3;
    assign Cout = C4;
endmodule
