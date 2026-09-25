module bitWiseAnd (res, a, b);
input [3:0] a,b;
output [3:0] res;
and(res[0], a[0], b[0]);
and(res[1], a[1], b[1]);
and(res[2], a[2], b[2]);
and(res[3], a[3], b[3]);
endmodule