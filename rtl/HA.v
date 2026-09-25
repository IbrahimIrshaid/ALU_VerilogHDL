module HA(s, c, x, y);// half adder in structral moduling 
input x,y;
output s,c;
xor G1(s, x,y);
and G2(c, x,y);
endmodule