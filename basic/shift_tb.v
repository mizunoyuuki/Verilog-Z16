module shift_tb;

    reg [15:0] i_data;
    reg [15:0] i_num;
    wire [15:0] o_data;

    initial begin
	    $dumpfile("wave.vcd");
	    $dumpvars(0, shift_tb);
    end

    shift DUT (
	    .i_data (i_data),
	    .i_num  (i_num),
	    .o_data (o_data)
    );

    initial begin
	    #2
	    i_data = 16'h1;
	    i_num = 16'h5;
	    #2
	    $finish;
    end
endmodule
