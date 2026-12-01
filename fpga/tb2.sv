`timescale 1ns/1ps

module tb_trng;
	reg clk	= 1'b0;
	reg rst_n = 1'b0;
	always #10 clk = ~clk;
	
	wire [31:0] out_word, trip_cnt, trials, over;
	wire	out_valid;
	integer count = 0;

	rng tb_rng (
		.clk(clk),
		.rst_n(rst_n),
		.out_word(out_word),
		.out_valid(out_valid),
		.trip_cnt(trip_cnt)
);

	mc_pi test_pi (
		.clk(clk),
		.rst_n(rst_n),
		.in_word(out_word),
		.in_valid(out_valid),
		.trials(trials),
		.over(over)
);
	reg  [31:0] direct_word = 32'b0;
	reg	direct_valid = 1'b0;
	wire [31:0] direct_trials, direct_over;

	mc_pi boundary_mc (
		.clk(clk),
		.rst_n(rst_n),
		.in_word(direct_word),
		.in_valid(direct_valid),
		.trials(direct_trials),
		.over(direct_over)
);

	
	always @(posedge clk)
		if (out_valid) begin
			count = count + 1;
			$display(" word %0d: trng=%h lfsr=%h out=%h x=%h y=%h", count, tb_rng.trng_word, tb_rng.lfsr_word, out_word, out_word[31:16], out_word[15:0]);
	end

	initial begin
		repeat (5) @(negedge clk);
		rst_n = 1;
		repeat (8) begin
			$display("lfsr = %h", tb_rng.lfsr_word);
			@(negedge clk);
		end
	wait (count >= 20);
	repeat (10) @(negedge clk);
	$display("over = %0d, trials = %0d", over, trials);


	
	
@(negedge clk);
	direct_word = 32'h0000_0000;
	direct_valid = 1;
	@(negedge clk);
	direct_valid = 0;
	repeat (4) @(negedge clk);
	$display("in_word = 0000_0000, result (over) = %0d (expected 0)", direct_over);

@(negedge clk);
	direct_word = 32'hFFFF_0000;
	direct_valid = 1;
	@(negedge clk);
	direct_valid = 0;
	repeat (4) @(negedge clk);
	$display("in_word = FFFF_0000, result (over) = %0d (expected 0)", direct_over);

@(negedge clk);
	direct_word = 32'h8000_8000;
	direct_valid = 1;
	@(negedge clk);
	direct_valid = 0;
	repeat (4) @(negedge clk);
	$display("in_word = 8000_8000, result (over) = %0d (expected 0)", direct_over);

@(negedge clk);
	direct_word = 32'hB504_B504;
	direct_valid = 1;
	@(negedge clk);
	direct_valid = 0;
	repeat (4) @(negedge clk);
	$display("in_word = B504_B504, result (over) = %0d (expected 0)", direct_over);

@(negedge clk);
	direct_word = 32'hB505_B505;
	direct_valid = 1;
	@(negedge clk);
	direct_valid = 0;
	repeat (4) @(negedge clk);
	$display("in_word = B505_B505, result (over) = %0d (expected 1)", direct_over);

@(negedge clk);
	direct_word = 32'hFFFF_FFFF;
	direct_valid = 1;
	@(negedge clk); 
	direct_valid = 0;
	repeat (4) @(negedge clk);
	$display("in_word = FFFF_FFFF, result (over) = %0d (expected 2)", direct_over);

	$finish;
	end

endmodule
