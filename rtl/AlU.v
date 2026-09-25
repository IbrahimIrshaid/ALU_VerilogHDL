module AlU (res, c, a, b, op);
input [3:0] a,b;
input [2:0] op;// is the selector of operations
output c;
output [3:0] res;

wire[3:0] bAnd, bOr, add, sub;
// calling the operations components performed by the ALU 
bitWiseOr G1(bOr, a, b);
bitWiseAnd G2(bAnd, a, b);
Adder G3(add, add_c, a, b, 0);// cin given value = 0 to perform addition 
subtractor G4(sub, sub_c, a, b, 1);// cin given value = 1 to perform subtraction

reg [3:0]res;
reg c;
always @(*)
	begin
		case(op)// creating the cases to choose the operations based on the value of (op) the selector
			3'b000: {c, res} = {add_c, add};//performs addition when op = 0
			3'b001: {c, res} = {sub_c, sub};// performs subtraction when op = 1
			3'b010: {c, res} = bOr;// performs bit wise Oring when op = 2 
			3'b011: {c, res} = bAnd;// performs bit wise and when op = 3
			default: {c, res} = {1'b0, 4'b0000};// sets all outputs to 0 when op is not one of the 4 cases above 
		endcase
	end
endmodule 