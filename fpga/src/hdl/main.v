
module main
  (
   input wire clk_125,
   inout [14:0] DDR_addr,
   inout [2:0] 	DDR_ba,
   inout 	DDR_cas_n,
   inout 	DDR_ck_n,
   inout 	DDR_ck_p,
   inout 	DDR_cke,
   inout 	DDR_cs_n,
   inout [3:0] 	DDR_dm,
   inout [31:0] DDR_dq,
   inout [3:0] 	DDR_dqs_n,
   inout [3:0] 	DDR_dqs_p,
   inout 	DDR_odt,
   inout 	DDR_ras_n,
   inout 	DDR_reset_n,
   inout 	DDR_we_n,
   inout 	FIXED_IO_ddr_vrn,
   inout 	FIXED_IO_ddr_vrp,
   inout [53:0] FIXED_IO_mio,
   inout 	FIXED_IO_ps_clk,
   inout 	FIXED_IO_ps_porb,
   inout 	FIXED_IO_ps_srstb,

   output 	led0_r,
   output 	led0_g,
   output 	led0_b,
   output 	led1_r,
   output 	led1_g,
   output 	led1_b
   );

   assign led0_r = 0;
   assign led0_g = 0;
   assign led0_b = 0;
   //assign led1_r = 0;
   //assign led1_g = 0;
   //assign led1_b = 0;
   wire run,aack;
   wire [31:0] atrials, aover;      
   wire clk_50MHz;
   wire clk_50;
   reg [9:0] pwr_cnt = 10'b0;
   reg rst_n = 1'b0;

   always @(posedge clk_50) begin
      if (pwr_cnt != 10'h3FF)
         pwr_cnt <= pwr_cnt + 10'b1;
      else
         rst_n <= 1'b1;
   end

   wire [255:0] regs_in;
   wire [255:0] regs_out;
   wire [2:0] rgb_sel;
   wire pi_rst_n = rst_n & run; 
   assign regs_in[31:0]    = regs_out[31:0];
   assign regs_in[63:32]   = regs_out[63:32];   
   assign regs_in[95:64]   = atrials;  
   assign regs_in[127:96]  = aover;      
   assign regs_in[159:128] = {31'd0, aack};
   assign regs_in[255:160] = 96'd0;

   assign rgb_sel = regs_out[34:32];
   

(* MARK_DEBUG = "TRUE" *)   wire [31:0] word, trip_cnt, trials, over;
   wire	validity;

   clk_wiz_0 clk_wiz (
	.clk_in1 (clk_125),
        .clk_out1 (clk_50)
);
(* DONT_TOUCH = "TRUE" *)
   rng u_rng (
	.clk (clk_50),
	.rst_n(pi_rst_n),
	.out_word(word),
	.out_valid(validity),
	.trip_cnt(trip_cnt)
);
(* DONT_TOUCH = "TRUE" *)
   mc_pi u_mc_pi (
      .clk      (clk_50),
      .rst_n    (pi_rst_n),
      .in_word  (word),
      .in_valid (validity),
      .trials   (trials),
      .over     (over)
);

   pi_cdc u_pi_cdc (
    .aclk   (clk_50MHz),
    .clk    (clk_50),
    .arst_n (rstn_50MHz),
    .arun   (regs_out[0]),
    .areq   (regs_out[1]),
    .trials (trials),
    .over   (over),
    .run    (run),
    .atrials (atrials),
    .aover  (aover),
    .aack   (aack)
   
   );
   duty50 duty50_inst
    (
        .clk(clk_50MHz),
        .sig_in(rgb_sel),
        .sig_out({led1_r, led1_g, led1_b})
    );
   
   design_main design_main_inst
     (
      .DDR_addr(DDR_addr),
      .DDR_ba(DDR_ba),
      .DDR_cas_n(DDR_cas_n),
      .DDR_ck_n(DDR_ck_n),
      .DDR_ck_p(DDR_ck_p),
      .DDR_cke(DDR_cke),
      .DDR_cs_n(DDR_cs_n),
      .DDR_dm(DDR_dm),
      .DDR_dq(DDR_dq),
      .DDR_dqs_n(DDR_dqs_n),
      .DDR_dqs_p(DDR_dqs_p),
      .DDR_odt(DDR_odt),
      .DDR_ras_n(DDR_ras_n),
      .DDR_reset_n(DDR_reset_n),
      .DDR_we_n(DDR_we_n),
      .FIXED_IO_ddr_vrn(FIXED_IO_ddr_vrn),
      .FIXED_IO_ddr_vrp(FIXED_IO_ddr_vrp),
      .FIXED_IO_mio(FIXED_IO_mio),
      .FIXED_IO_ps_clk(FIXED_IO_ps_clk),
      .FIXED_IO_ps_porb(FIXED_IO_ps_porb),
      .FIXED_IO_ps_srstb(FIXED_IO_ps_srstb),

      .clk_50MHz(clk_50MHz),
      .rstn_50MHz(),
      
      .regs_out(regs_out),
      .regs_in(regs_in)
      );
   
endmodule

   
