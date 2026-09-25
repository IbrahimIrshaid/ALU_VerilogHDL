module FA(s,c,x,y,z);// Full Adder implemented using 2 Half Adders
input x,y,z;
output s,c; 
wire w1,w2,w3;
HA HA1(w1, w2, x,y);
HA HA2(s,w3,w1,z);
or G1(c, w3, w2);
endmodule
