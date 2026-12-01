`timescale 1ns/1ps
// ============================================================================
// CSCI 497I -- AXI4-Lite register bank testbench
//
// DUT contract (module axil_regs):
//   8 x 32-bit registers, byte addresses 0x00, 0x04, ... 0x1C (awaddr/araddr [4:0])
//   WRITE to address 4*k  -> regs_out[32*k +: 32]   (honors WSTRB, resets to 0)
//   READ  of address 4*k  <- regs_in [32*k +: 32]   (live input, not a stored copy)
//   aresetn: active-low, synchronous to aclk
//   BRESP / RRESP always OKAY (2'b00)
// ============================================================================
module tb;

  // ---------------- clock / reset ----------------
  logic aclk    = 1'b0;
  logic aresetn = 1'b0;
  always #5 aclk = ~aclk;   // 100 MHz

  // ---------------- AXI-Lite (testbench is the master) ----------------
  logic [4:0]  awaddr  = '0;
  logic [2:0]  awprot  = '0;
  logic        awvalid = 1'b0;
  logic        awready;
  logic [31:0] wdata   = '0;
  logic [3:0]  wstrb   = '0;
  logic        wvalid  = 1'b0;
  logic        wready;
  logic [1:0]  bresp;
  logic        bvalid;
  logic        bready  = 1'b0;
  logic [4:0]  araddr  = '0;
  logic [2:0]  arprot  = '0;
  logic        arvalid = 1'b0;
  logic        arready;
  logic [31:0] rdata;
  logic [1:0]  rresp;
  logic        rvalid;
  logic        rready  = 1'b0;

  // ---------------- register ports ----------------
  logic [8*32-1:0] regs_out;
  logic [8*32-1:0] regs_in = '0;

  // expected value of regs_out (testbench shadow copy)
  logic [8*32-1:0] exp_out = '0;

  int errors = 0;
  int checks = 0;

  localparam logic [4:0] REG0 = 5'h00;
  localparam logic [4:0] REG1 = 5'h04;
  localparam logic [4:0] REG2 = 5'h08;
  localparam logic [4:0] REG3 = 5'h0C;
  localparam logic [4:0] REG4 = 5'h10;
  localparam logic [4:0] REG5 = 5'h14;
  localparam logic [4:0] REG6 = 5'h18;
  localparam logic [4:0] REG7 = 5'h1C;

  // ---------------- DUT ----------------
  axil_regs dut (
    .aclk          (aclk),
    .aresetn       (aresetn),
    .s_axi_awaddr  (awaddr),
    .s_axi_awprot  (awprot),
    .s_axi_awvalid (awvalid),
    .s_axi_awready (awready),
    .s_axi_wdata   (wdata),
    .s_axi_wstrb   (wstrb),
    .s_axi_wvalid  (wvalid),
    .s_axi_wready  (wready),
    .s_axi_bresp   (bresp),
    .s_axi_bvalid  (bvalid),
    .s_axi_bready  (bready),
    .s_axi_araddr  (araddr),
    .s_axi_arprot  (arprot),
    .s_axi_arvalid (arvalid),
    .s_axi_arready (arready),
    .s_axi_rdata   (rdata),
    .s_axi_rresp   (rresp),
    .s_axi_rvalid  (rvalid),
    .s_axi_rready  (rready),
    .regs_out      (regs_out),
    .regs_in       (regs_in)
  );

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb);
  end

  // global watchdog
  initial begin
    #200000;
    $display("FATAL: global timeout at %0t", $time);
    $finish;
  end

  // --------------------------------------------------------------------------
  // summary and exit
  // --------------------------------------------------------------------------
  task automatic finish_sim();
    $display("--------------------------------------------------");
    if (errors == 0)
      $display("PASS: %0d checks, 0 errors", checks);
    else
      $display("FAIL: %0d errors in %0d checks", errors, checks);
    $display("--------------------------------------------------");
    $finish;
  endtask

  // --------------------------------------------------------------------------
  // AXI-Lite write.
  //   aw_start / w_start : cycle on which AWVALID / WVALID are raised
  //   b_start            : cycle on which BREADY is raised
  // Each VALID is held until its own handshake. The master never waits for
  // a READY before raising a VALID.
  // --------------------------------------------------------------------------
  task automatic axi_write(input logic [4:0]  addr,
                           input logic [31:0] data,
                           input logic [3:0]  strb,
                           input int          aw_start,
                           input int          w_start,
                           input int          b_start);
    int cyc;
    bit aw_done;
    bit w_done;
    bit b_done;
    bit order_err;
    cyc = 0; aw_done = 0; w_done = 0; b_done = 0; order_err = 0;
    @(posedge aclk);
    while (!b_done) begin
      if (cyc == aw_start) begin awaddr <= addr; awvalid <= 1'b1; end
      if (cyc == w_start)  begin wdata <= data; wstrb <= strb; wvalid <= 1'b1; end
      if (cyc == b_start)  bready <= 1'b1;
      @(posedge aclk);
      // BVALID must not appear before both AW and W handshakes have completed
      if (bvalid === 1'b1 && !(aw_done && w_done) && !order_err) begin
        errors++;
        order_err = 1;
        $display("ERROR %0t: WRITE addr 0x%02h: BVALID asserted before AW and W handshakes completed", $time, addr);
      end
      if (bvalid === 1'b1 && bready) begin
        checks++;
        if (bresp !== 2'b00) begin
          errors++;
          $display("ERROR %0t: WRITE addr 0x%02h: BRESP = %b, expected 00 (OKAY)", $time, addr, bresp);
        end
        bready <= 1'b0;
        b_done = 1;
      end
      if (awvalid && awready === 1'b1) begin awvalid <= 1'b0; aw_done = 1; end
      if (wvalid  && wready  === 1'b1) begin wvalid  <= 1'b0; w_done  = 1; end
      cyc++;
      if (cyc > 100) begin
        errors++;
        $display("FATAL %0t: WRITE addr 0x%02h hung (aw_done=%0d w_done=%0d, BVALID never accepted)",
                 $time, addr, aw_done, w_done);
        finish_sim();
      end
    end
  endtask

  // --------------------------------------------------------------------------
  // AXI-Lite read.
  //   r_start : cycle on which RREADY is raised
  // --------------------------------------------------------------------------
  task automatic axi_read(input logic [4:0]  addr,
                          input logic [31:0] expected,
                          input int          r_start);
    int cyc;
    bit ar_done;
    bit r_done;
    bit order_err;
    cyc = 0; ar_done = 0; r_done = 0; order_err = 0;
    @(posedge aclk);
    while (!r_done) begin
      if (cyc == 0)       begin araddr <= addr; arvalid <= 1'b1; end
      if (cyc == r_start) rready <= 1'b1;
      @(posedge aclk);
      // RVALID must not appear before the AR handshake has completed
      if (rvalid === 1'b1 && !ar_done && !order_err) begin
        errors++;
        order_err = 1;
        $display("ERROR %0t: READ  addr 0x%02h: RVALID asserted before AR handshake completed", $time, addr);
      end
      if (rvalid === 1'b1 && rready) begin
        checks++;
        if (rresp !== 2'b00) begin
          errors++;
          $display("ERROR %0t: READ  addr 0x%02h: RRESP = %b, expected 00 (OKAY)", $time, addr, rresp);
        end
        checks++;
        if (rdata !== expected) begin
          errors++;
          $display("ERROR %0t: READ  addr 0x%02h: RDATA = 0x%08h, expected 0x%08h (regs_in)",
                   $time, addr, rdata, expected);
          if (rdata === exp_out[addr[4:2]*32 +: 32])
            $display("      hint: RDATA matches regs_out -- reads must return regs_in, not the written register");
        end
        rready <= 1'b0;
        r_done = 1;
      end
      if (arvalid && arready === 1'b1) begin arvalid <= 1'b0; ar_done = 1; end
      cyc++;
      if (cyc > 100) begin
        errors++;
        $display("FATAL %0t: READ  addr 0x%02h hung (ar_done=%0d, RVALID never accepted)",
                 $time, addr, ar_done);
        finish_sim();
      end
    end
  endtask

  // --------------------------------------------------------------------------
  // regs_out checks
  // --------------------------------------------------------------------------
  task automatic check_one(input int k);
    checks++;
    if (regs_out[k*32 +: 32] !== exp_out[k*32 +: 32]) begin
      errors++;
      $display("ERROR %0t: regs_out[%0d] = 0x%08h, expected 0x%08h",
               $time, k, regs_out[k*32 +: 32], exp_out[k*32 +: 32]);
    end
  endtask

  task automatic check_regs_out();
    @(posedge aclk); #1;
    check_one(0);
    check_one(1);
    check_one(2);
    check_one(3);
    check_one(4);
    check_one(5);
    check_one(6);
    check_one(7);
  endtask

  // --------------------------------------------------------------------------
  // test sequence
  // --------------------------------------------------------------------------
  initial begin
    // ===== Test 0: reset =====
    $display("Test 0: reset");
    aresetn = 1'b0;
    repeat (5) @(posedge aclk);
    #1;
    checks++;
    if (bvalid !== 1'b0) begin errors++; $display("ERROR %0t: BVALID = %b during reset, expected 0", $time, bvalid); end
    checks++;
    if (rvalid !== 1'b0) begin errors++; $display("ERROR %0t: RVALID = %b during reset, expected 0", $time, rvalid); end
    @(negedge aclk);
    aresetn = 1'b1;
    repeat (2) @(posedge aclk);
    exp_out = '0;
    check_regs_out();

    // ===== Test 1: writes, AW and W presented together =====
    $display("Test 1: write all registers, AW and W together");
    axi_write(REG0, 32'hDEADBEEF, 4'hF, 0, 0, 0); exp_out[0*32 +: 32] = 32'hDEADBEEF; check_regs_out();
    axi_write(REG1, 32'hCAFEF00D, 4'hF, 0, 0, 0); exp_out[1*32 +: 32] = 32'hCAFEF00D; check_regs_out();
    axi_write(REG2, 32'h12345678, 4'hF, 0, 0, 0); exp_out[2*32 +: 32] = 32'h12345678; check_regs_out();
    axi_write(REG3, 32'h87654321, 4'hF, 0, 0, 0); exp_out[3*32 +: 32] = 32'h87654321; check_regs_out();
    axi_write(REG4, 32'hA5A55A5A, 4'hF, 0, 0, 0); exp_out[4*32 +: 32] = 32'hA5A55A5A; check_regs_out();
    axi_write(REG5, 32'h0F0FF0F0, 4'hF, 0, 0, 0); exp_out[5*32 +: 32] = 32'h0F0FF0F0; check_regs_out();
    axi_write(REG6, 32'hFFFF0000, 4'hF, 0, 0, 0); exp_out[6*32 +: 32] = 32'hFFFF0000; check_regs_out();
    axi_write(REG7, 32'h0000FFFF, 4'hF, 0, 0, 0); exp_out[7*32 +: 32] = 32'h0000FFFF; check_regs_out();

    // ===== Test 2: AW and W arrive on different cycles =====
    $display("Test 2: AW before W, and W before AW");
    axi_write(REG2, 32'h2222AAAA, 4'hF, 0, 3, 0); exp_out[2*32 +: 32] = 32'h2222AAAA; check_regs_out();
    axi_write(REG5, 32'h5555BBBB, 4'hF, 0, 3, 0); exp_out[5*32 +: 32] = 32'h5555BBBB; check_regs_out();
    axi_write(REG3, 32'h3333CCCC, 4'hF, 3, 0, 0); exp_out[3*32 +: 32] = 32'h3333CCCC; check_regs_out();
    axi_write(REG6, 32'h6666DDDD, 4'hF, 3, 0, 0); exp_out[6*32 +: 32] = 32'h6666DDDD; check_regs_out();

    // ===== Test 3: byte strobes =====
    $display("Test 3: WSTRB byte enables");
    axi_write(REG1, 32'h11223344, 4'b0001, 0, 0, 0); exp_out[1*32 +: 32] = 32'hCAFEF044; check_regs_out();
    axi_write(REG1, 32'h55667788, 4'b1100, 0, 0, 0); exp_out[1*32 +: 32] = 32'h5566F044; check_regs_out();
    axi_write(REG1, 32'h99AABBCC, 4'b0010, 0, 0, 0); exp_out[1*32 +: 32] = 32'h5566BB44; check_regs_out();
    axi_write(REG4, 32'h00000000, 4'b0110, 0, 0, 0); exp_out[4*32 +: 32] = 32'hA500005A; check_regs_out();

    // ===== Test 4: write response back-pressure =====
    $display("Test 4: BREADY held low");
    axi_write(REG7, 32'h7777EEEE, 4'hF, 2, 2, 8); exp_out[7*32 +: 32] = 32'h7777EEEE; check_regs_out();
    axi_write(REG0, 32'h00C0FFEE, 4'hF, 0, 4, 10); exp_out[0*32 +: 32] = 32'h00C0FFEE; check_regs_out();

    // ===== Test 5: reads of regs_in =====
    $display("Test 5: read all registers from regs_in");
    regs_in[0*32 +: 32] = 32'hB0C0D0E0;
    regs_in[1*32 +: 32] = 32'hB1C1D1E1;
    regs_in[2*32 +: 32] = 32'hB2C2D2E2;
    regs_in[3*32 +: 32] = 32'hB3C3D3E3;
    regs_in[4*32 +: 32] = 32'hB4C4D4E4;
    regs_in[5*32 +: 32] = 32'hB5C5D5E5;
    regs_in[6*32 +: 32] = 32'hB6C6D6E6;
    regs_in[7*32 +: 32] = 32'hB7C7D7E7;
    axi_read(REG0, 32'hB0C0D0E0, 0);
    axi_read(REG1, 32'hB1C1D1E1, 0);
    axi_read(REG2, 32'hB2C2D2E2, 0);
    axi_read(REG3, 32'hB3C3D3E3, 0);
    axi_read(REG4, 32'hB4C4D4E4, 0);
    axi_read(REG5, 32'hB5C5D5E5, 0);
    axi_read(REG6, 32'hB6C6D6E6, 0);
    axi_read(REG7, 32'hB7C7D7E7, 0);

    // ===== Test 6: regs_in is live =====
    $display("Test 6: change regs_in, read again");
    regs_in[0*32 +: 32] = 32'h4F3F2F1F;
    regs_in[4*32 +: 32] = 32'h4B3B2B1B;
    regs_in[7*32 +: 32] = 32'h48382818;
    axi_read(REG0, 32'h4F3F2F1F, 0);
    axi_read(REG4, 32'h4B3B2B1B, 0);
    axi_read(REG7, 32'h48382818, 0);

    // ===== Test 7: read data back-pressure =====
    $display("Test 7: RREADY held low");
    axi_read(REG3, 32'hB3C3D3E3, 6);
    axi_read(REG6, 32'hB6C6D6E6, 9);

    // ===== Test 8: write and read at the same time =====
    $display("Test 8: concurrent write and read");
    fork
      axi_write(REG5, 32'h5A5A0505, 4'hF, 0, 0, 0);
      axi_read (REG2, 32'hB2C2D2E2, 0);
    join
    exp_out[5*32 +: 32] = 32'h5A5A0505;
    check_regs_out();

    // ===== Test 9: reads did not disturb regs_out =====
    $display("Test 9: final regs_out check");
    check_regs_out();

    finish_sim();
  end

endmodule
