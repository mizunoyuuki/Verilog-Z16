module problem2(
	input [7:0] p0,
	input [7:0] p1,
	input [7:0] p2,
	output [7:0] op
);

wire w_i;
assign w_i = p0 | p1;
assign op = w_i + p2;

endmodule
