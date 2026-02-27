module shift(
	input wire [15:0] i_data,
	input wire [15:0] i_num,
	output wire [15:0] o_data
);

assign o_data = i_data << i_num;

endmodule
