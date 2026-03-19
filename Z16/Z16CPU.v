module Z16CPU(
	input wire  i_clk,
	input wire  i_rst
);

reg  [15:0]  r_pc;       // クロック毎に2増加するプログラムカウンタ

wire [15:0]  w_instr;    //
wire [3:0]   w_rs1_addr; // RS1アドレス信号線
wire [15:0]  w_rs1_data; // RS1のデータ
wire [3:0]   w_rs2_addr; // RS2アドレス信号線
wire [15:0]  w_rs2_data; // RS2のデータ
wire [15:0]  w_imm;      // 即値信号線
wire [3:0]   w_rd_addr;  // RDアドレス信号線
wire         w_rd_wen;   // レジスタ書き込み有効化信号線
wire         w_mem_wen;  // メモリ書き込み有効化信号線
wire [3:0]   w_alu_ctrl; // ALU演算制御信号線
wire [15:0]  w_alu_data; // ALUの演算結果
//
wire [15:0]  w_mem_rdata;



always @(posedge i_clk) begin
	if (i_rst) begin
		r_pc <= 16'h0000;
	end else begin
		r_pc <= r_pc + 16'h0002;
	end
end

Z16InstrMemory InstrMem(
	.i_addr   (r_pc),

	.o_instr  (w_instr)
);

Z16DataMemory DataMem(
	.i_clk   (i_clk),
	.i_addr  (w_alu_data),
	.i_wen   (w_mem_wen),
	.i_data  (w_rs2_data),

	.o_data  (w_mem_rdata)
);

// LOAD命令
// メモリからデータを取り出してレジスタに保存する操作
// 1. 命令メモリから命令をフェッチ
// 2. デコーダが命令を解釈
// 3. レジスタからRS1の値を取り出す
// 4. ALUでアドレス計算
// 5. データメモリからデータを取り出す
// 6. レジスタにデータを書き込む
Z16Decoder Decoder(
	.i_instr    (w_instr),

	.o_rd_addr  (w_rd_addr),
	.o_rs1_addr (w_rs1_addr),
	.o_rs2_addr (w_rs2_addr),
	.o_imm      (w_imm),
	.o_rd_wen   (w_rd_wen),
	.o_mem_wen  (w_mem_wen),
	.o_alu_ctrl (w_alu_ctrl)
);

Z16ALU ALU(
	.i_data_a   (w_rs1_data),
	.i_data_b   (w_imm),
	.i_ctrl     (w_alu_ctrl),
	.o_data     (w_alu_data)
);

Z16RegisterFile RegFile(
	.i_clk       (i_clk),

	.i_rs1_addr  (w_rs1_addr), // RS1のアドレスを接続
	.o_rs1_data  (w_rs1_data), // RS1のデータを出力

	.i_rs2_addr  (w_rs2_addr),
	.o_rs2_data  (w_rs2_data),
	.i_rd_data   (w_mem_rdata),
	.i_rd_addr   (w_rd_addr),
	.i_rd_wen    (w_rd_wen)
);

// レジスタファイルからの値の読み出し

endmodule
