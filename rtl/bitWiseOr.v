module bitWiseOr (res, a, b);
input [3:0] a,b;
output [3:0] res;
or (res[0], a[0], b[0]);
or (res[1], a[1], b[1]);
or (res[2], a[2], b[2]);
or (res[3], a[3], b[3]);
endmodule
