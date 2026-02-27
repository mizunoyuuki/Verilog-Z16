module problem(
	input [7:0] p0,
	input [7:0] p1,
	input [7:0] p2,
	output [7:0] op
);

wire [7:0] w_p0;

assign w_p0 = p0 & p1;
assign op = w_p0 | p2;

endmodule
