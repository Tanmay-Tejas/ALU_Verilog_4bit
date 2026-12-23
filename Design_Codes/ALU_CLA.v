// 4-bit ALU using a 4-bit carry-lookahead adder.
// This project implements the 4-bit version only.
module alu_cla #(
    parameter N = 4
) (
    input  wire [N-1:0] A,
    input  wire [N-1:0] B,
    input  wire [2:0]   OP,
    output reg  [N-1:0] Y,
    output reg          Cout,
    output wire         Zero,
    output reg          Overflow
);
    wire is_sub;
    wire [N-1:0] B_operand;
    wire [N-1:0] arithmetic_sum;
    wire arithmetic_cout;

    assign is_sub = (OP == 3'b001);
    assign B_operand = B ^ {N{is_sub}};

    generate
        if (N == 4) begin : gen_cla4
            cla4 arithmetic_unit (
                .A(A), .B(B_operand), .Cin(is_sub),
                .Sum(arithmetic_sum), .Cout(arithmetic_cout)
            );
        end
        else begin : gen_unsupported_width
            assign arithmetic_sum = {N{1'b0}};
            assign arithmetic_cout = 1'b0;
        end
    endgenerate

    always @* begin
        Y = {N{1'b0}};
        Cout = 1'b0;
        Overflow = 1'b0;

        case (OP)
            3'b000: begin // ADD
                Y = arithmetic_sum;
                Cout = arithmetic_cout;
                Overflow = (A[N-1] == B[N-1]) &&
                           (Y[N-1] != A[N-1]);
            end
            3'b001: begin // SUB: Cout=1 means no borrow
                Y = arithmetic_sum;
                Cout = arithmetic_cout;
                Overflow = (A[N-1] != B[N-1]) &&
                           (Y[N-1] != A[N-1]);
            end
            3'b010: Y = A & B;
            3'b011: Y = A | B;
            3'b100: Y = A ^ B;
            3'b101: Y = ~A;
            3'b110: Y = ~(A & B);
            3'b111: Y = ~(A | B);
            default: Y = {N{1'b0}};
        endcase
    end

    assign Zero = (Y == {N{1'b0}});
endmodule
