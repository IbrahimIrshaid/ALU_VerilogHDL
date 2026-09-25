module Adder(s,c,a,b,cin);//4-bit adder implemented using 4-Full Adders
input cin;//later will be given value = 0 to perform addition 
input [3:0] a,b;
output [3:0]s;
output c;
wire [2:0] w;// to transport the carry from to the next Full Adder
FA FA1(s[0], w[0], a[0], b[0],cin);
FA FA2(s[1], w[1], a[1], b[1],w[0]);
FA FA3(s[2], w[2], a[2], b[2],w[1]);
FA FA4(s[3], c, a[3], b[3],w[2]);
endmodule