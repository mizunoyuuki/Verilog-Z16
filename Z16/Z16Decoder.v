//            4bit        4bit     4bit       4bit
//            [15:12]     [11:8]   [7:4]      [3:0]
// LOAD 命令: imm[3:0]    rs1[11:8] rd[3:0]   opcode[3:0]
//
// 1. 命令メモリから命令をフェッチ
// 2. デコーダが命令を解釈
// 3. レジスタからRS1の値を取り出す
// 4. ALUでアドレス計算
// 5. データメモリからデータを取り出す
// 6. レジスタにデータを書き込む
//
//
//            4bit        4bit      4bit      4bit
//            [15:12]     [11:8]    [7:4]     [3:0]
// STORE命令: rs2[3:0]    rs[3:0]   imm[3:0]  opcode[3:0]
//
// 1. 命令メモリから命令をフェッチ
// 2. デコーダが命令を解釈
// 3. レジスタからRS1, RS2の値を取り出す
// 4. ALUでアドレス計算
// 5. データメモリにRS2の値を書き込む

module Z16Decoder(
	input wire   [15:0]   i_instr,     // 命令入力
	//
	output wire   [3:0]   o_opecode,   // オペコード出力
	output wire   [3:0]   o_rd_addr,   // RDアドレス出力
	output wire   [3:0]   o_rs1_addr,  // RS1アドレス出力
	output wire   [3:0]   o_rs2_addr,  // RS2アドレス出力
	//
	output wire   [15:0]  o_imm,       // ビット拡張した即値出力
        //
	output wire           o_rd_wen,    // registerfileへの書き込み有効化信号
	output wire           o_mem_wen,   // メモリ書き込み有効化信号
	//
	output wire  [3:0]    o_alu_ctrl   // ALU演算制御信号
);

assign o_opeocde  = i_instr[3:0];
assign o_rd_addr  = i_instr[7:4];
assign o_rs1_addr = i_instr[11:8];
assign o_rs2_addr = i_instr[15:12];
assign o_imm = get_imm(i_instr);
assign o_rd_wen = get_rd_wen(i_instr);
assign o_mem_wen = get_mem_wen(i_instr);
assign o_alu_ctrl = get_alu_ctrl(i_instr);


function [15:0] get_imm;
	input [15:0] i_instr;
	begin
		case (i_instr[3:0])
			4'hA    : get_imm = { {12{i_instr[15]}}, i_instr[15:12] };
			4'hB    : get_imm = { {12{i_instr[15]}}, i_instr[7:4]};
			default : get_imm = 16'h0000;
		endcase
	end
endfunction


function get_rd_wen;
	input [15:0]  i_instr;
	begin
		if(4'hA == i_instr[3:0]) begin
			get_rd_wen = 1'b1;
		end else begin
			get_rd_wen = 1'b0;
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

function [3:0] get_alu_ctrl;
	input [15:0]  i_instr;
	begin
		if(4'hA == i_instr[3:0]) begin
			get_alu_ctrl = 4'h0;
		end else begin
			get_alu_ctrl = 4'h0;
		end
	end
endfunction

//function [3:0] get_mem_wen;
	//input [15:0] i_instr;
//	begin
		//if(4'hB == i_instr[3:0]) begin
			//get_mem_wen = 1'b1;
		//end else begin
			//get_mem_wen = 1'b0;
		//end
	//end
//endfunction

endmodule

