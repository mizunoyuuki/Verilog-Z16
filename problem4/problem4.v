module problem4(
	input i_clk,
	input i_rst,
	output reg [15:0] o_p
);

always @(posedge i_clk) begin
	if(i_rst) begin
		o_p <= 16'h0000;
	end else begin
		o_p <= o_p + 16'h0001;
	end
end

endmodule
