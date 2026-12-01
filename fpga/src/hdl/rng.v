module rng (
	input wire	clk,
	input wire	rst_n,
	output [31:0]	out_word,
	output		out_valid,
	output [31:0]	trip_cnt
);

(* MARK_DEBUG = "TRUE" *) wire [31:0]	trng_word;
wire		busy;
wire		err;
wire [31:0]	wrd_cnt;
(* MARK_DEBUG = "TRUE" *) wire		validity;

	ro_trng u_trng(
		.clk	(clk),
		.rst_n	(rst_n),
		.en	(rst_n),
		.trip_count (trip_cnt),
		.word	(trng_word),
		.word_valid	(validity),
		.busy	(busy),
		.error	(err),
		.word_count (wrd_cnt)
);

(* MARK_DEBUG = "TRUE" *) wire [31:0]	lfsr_word;

	lfsr u_lfsr(
		.clk	(clk),
		.rst_n	(rst_n),
		.q	(lfsr_word)
	);

assign out_word = trng_word ^ lfsr_word;

assign out_valid = validity;

endmodule
