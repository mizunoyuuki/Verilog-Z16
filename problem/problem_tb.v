module Problem_tb;
	reg [7:0] i_p0;
	reg [7:0] i_p1;
	reg [7:0] i_p2;
	wire [7:0] o_op;

initial begin
	$dumpfile("wave.vcd");
	$dumpvars(0, Problem_tb);
end

problem DTU(
	.p0 (i_p0),
	.p1 (i_p1),
	.p2 (i_p2),
	.op (o_op)
);

initial begin
    i_p0 = 8'h00;
    i_p1 = 8'h00;
    i_p2 = 8'h00;
    #2
    i_p0 = 8'h0f;
    i_p1 = 8'h55;
    i_p2 = 8'h88;
    #2
    i_p0 = 8'h74;
    i_p1 = 8'h81;
    i_p2 = 8'h11;
    #2
    $finish;
end

endmodule
