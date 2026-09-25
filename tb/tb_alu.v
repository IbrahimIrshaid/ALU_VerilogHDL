`timescale 1ns/1ps
// Exhaustive self-checking testbench: every op x every (a, b) pair.
module tb_alu;
    reg  [3:0] a, b;
    reg  [2:0] op;
    wire [3:0] res;
    wire       c;
    reg  [4:0] exp;
    integer i, j, k, errors = 0, checks = 0;

    AlU dut(.res(res), .c(c), .a(a), .b(b), .op(op));

    initial begin
        for (k = 0; k < 8; k = k + 1)
            for (i = 0; i < 16; i = i + 1)
                for (j = 0; j < 16; j = j + 1) begin
                    op = k; a = i; b = j;
                    #1;
                    case (op)
                        3'b000:  exp = a + b;                       // carry out in bit 4
                        3'b001:  exp = {1'b0, a} + {1'b0, ~b} + 1;  // carry = no borrow (a >= b)
                        3'b010:  exp = {1'b0, a | b};
                        3'b011:  exp = {1'b0, a & b};
                        default: exp = 5'b0;
                    endcase
                    checks = checks + 1;
                    if ({c, res} !== exp) begin
                        errors = errors + 1;
                        if (errors <= 10)
                            $display("FAIL op=%b a=%0d b=%0d -> c=%b res=%0d, expected c=%b res=%0d",
                                     op, a, b, c, res, exp[4], exp[3:0]);
                    end
                end
        if (errors == 0) $display("PASS: all %0d combinations correct", checks);
        else             $display("FAILED: %0d of %0d combinations", errors, checks);
        $finish;
    end
endmodule
