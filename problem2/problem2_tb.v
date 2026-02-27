module problem2_tb;

reg [7:0] i_p0;
reg [7:0] i_p1;
reg [7:0] i_p2;
wire [7:0] o_op;

initial begin
	$dumpfile("wave.vcd");
	$dumpvars(0, problem2_tb);
end

problem2 DUT (
	.p0 (i_p0),
	.p1 (i_p0),
	.p2 (i_p0),
	.op (o_op)
);

initial begin
    i_p0 = 8'h55;
    i_p1 = 8'h77;
    i_p2 = 8'h01;
    #2
    $display("o_p = %02x", o_op);
    i_p0 = 8'hf0;
    i_p1 = 8'h55;
    i_p2 = 8'h5a;
    #2
    $display("o_p = %02x", o_op);
    i_p0 = 8'hff;
    i_p1 = 8'h88;
    i_p2 = 8'h11;
    #2
    $display("o_p = %02x", o_op);
    $finish;
end

endmodule
