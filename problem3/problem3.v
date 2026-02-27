module problem3(
	input [15:0] p0,
	input [15:0] p1,
	output [15:0] o
);

wire [15:0] n_p0;

assign n_p0 = ~p0;
assign o = n_p0 & p1;

endmodule
