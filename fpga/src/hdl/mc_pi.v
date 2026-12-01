module mc_pi (
	input wire	clk,
	input wire	rst_n,
	input wire [31:0] in_word,
	input wire	in_valid,
	output reg [31:0] trials,
	output reg [31:0] over
);

(* MARK_DEBUG = "TRUE" *) reg [15:0] x,y;
(* MARK_DEBUG = "TRUE" *) reg [31:0] x_sq, y_sq;
(* MARK_DEBUG = "TRUE" *) reg [32:0] sum;

(* MARK_DEBUG = "TRUE" *) reg	b1,b2,b3;

always @(posedge clk) begin
	x <= in_word[31:16];
	y <= in_word[15:0];
	x_sq <= x * x;
	y_sq <= y * y;
	sum <= {1'b0, x_sq} + {1'b0, y_sq};
	
end

always @(posedge clk) begin
  if (!rst_n) begin
	b1 <=	1'b0;
	b2 <=	1'b0;
	b3 <=	1'b0;
	trials <= 32'b0;
	over <= 32'b0;
  end
  else begin
	b1 <= in_valid;
	b2 <= b1;
	b3 <= b2;
	if (b3) begin
		trials <= trials + 32'b1;
		if (sum[32])
			over <= over + 32'b1;
		end
	end
end

endmodule
