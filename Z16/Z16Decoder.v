module Z16Decoder(
	input wire   [15:0]   i_instr,     // 命令入力
	//
	output wire   [3:0]   o_opecode,   // オペコード出力
	output wire   [3:0]   o_rd_addr,   // RDアドレス出力
	output wire   [3:0]   o_rs1_addr   // RSアドレス出力
	output wire   [15:0]  o_imm,       // ビット拡張した即値出力
        //
	output wire           o_rd_wen,    // registerfileへの書き込み有効化信号
	output wire           o_mem_wen    // メモリ書き込み有効化信号
	//
	output wire  [3:0]    o_alu_ctrl   // ALU演算制御信号
);

assign o_opeocde  = i_instr[3:0];
assign o_rd_addr  = i_instr[7:4];
assign o_rs1_addr = i_instr[11:8];
assign o_imm = get_imm(i_instr);


function [15:0] get_imm;
	input [15:0] i_instr;
	begin
		case (i_inster[3:0])
			4'hA    : get_imm = { {12{i_instr[15]}}, i_instr[15:12] };
			default : get_imm = 16'h0000;
		endcase
	end
endfunction


function get_rd_wen;
	input [15:0]  i_instr;
	begin
		if(4'hA == i_instr[3:03:03:0]) begin
			get_rd_wen = 1'b1;
		end else begin
			get_rd_wen = 1'b0;
		end
	end
end
endfunction


function get_mem_wen;
	input [15:0] i_instr;
	begin
		if(4'hA == i_instr[3:0]) begin
			get_mem_wen = 1'b0;
		end else begin
			get_mem_wen = 1'b1;
		end
	end
endfunction

function get_alu_ctl;
	input [15:0]  i_instr;
	begin
		if(4'hA == i_instr[3:0]) begin
			get_alu_ctrl = 4'h0;
		end else begin
			get_alu_ctl = 4'h0;
		end
	end

endmodule

