`timescale 1ns / 1ps

// AXI4-Lite slave with 8 x 32-bit registers.
//   - Writes update regs_out (byte-lane enables honored via wstrb).
//   - Reads return the selected word of regs_in.
//   - Register select is addr[4:2]; register k lives at regs_*[32k+31:32k].
//   - Reset is active low and synchronous.
module axil_regs (
    input  wire         aclk,
    input  wire         aresetn,

    // Write address channel
    input  wire [4:0]   s_axi_awaddr,
    input  wire [2:0]   s_axi_awprot,   // unused
    input  wire         s_axi_awvalid,
    output wire         s_axi_awready,

    // Write data channel
    input  wire [31:0]  s_axi_wdata,
    input  wire [3:0]   s_axi_wstrb,
    input  wire         s_axi_wvalid,
    output wire         s_axi_wready,

    // Write response channel
    output wire [1:0]   s_axi_bresp,
    output reg          s_axi_bvalid,
    input  wire         s_axi_bready,

    // Read address channel
    input  wire [4:0]   s_axi_araddr,
    input  wire [2:0]   s_axi_arprot,   // unused
    input  wire         s_axi_arvalid,
    output wire         s_axi_arready,

    // Read data channel
    output reg  [31:0]  s_axi_rdata,
    output wire [1:0]   s_axi_rresp,
    output reg          s_axi_rvalid,
    input  wire         s_axi_rready,

    // Register file interface
    output wire [255:0] regs_out,
    input  wire [255:0] regs_in
);

    localparam [1:0] RESP_OKAY = 2'b00;

    reg [31:0] regs [0:7];

    // ------------------------------------------------------------------
    // Write path: accept AW and W together, one transaction at a time.
    // ------------------------------------------------------------------
    wire wr_fire = s_axi_awvalid && s_axi_wvalid && !s_axi_bvalid;

    assign s_axi_awready = wr_fire;
    assign s_axi_wready  = wr_fire;
    assign s_axi_bresp   = RESP_OKAY;

    integer i;
    always @(posedge aclk) begin
        if (!aresetn) begin
            s_axi_bvalid <= 1'b0;
            for (i = 0; i < 8; i = i + 1)
                regs[i] <= 32'd0;
        end else begin
            if (wr_fire) begin
                s_axi_bvalid <= 1'b1;
                if (s_axi_wstrb[0]) regs[s_axi_awaddr[4:2]][7:0]   <= s_axi_wdata[7:0];
                if (s_axi_wstrb[1]) regs[s_axi_awaddr[4:2]][15:8]  <= s_axi_wdata[15:8];
                if (s_axi_wstrb[2]) regs[s_axi_awaddr[4:2]][23:16] <= s_axi_wdata[23:16];
                if (s_axi_wstrb[3]) regs[s_axi_awaddr[4:2]][31:24] <= s_axi_wdata[31:24];
            end else if (s_axi_bvalid && s_axi_bready) begin
                s_axi_bvalid <= 1'b0;
            end
        end
    end

    // ------------------------------------------------------------------
    // Read path: latch data from regs_in on AR handshake.
    // ------------------------------------------------------------------
    wire rd_fire = s_axi_arvalid && !s_axi_rvalid;

    assign s_axi_arready = rd_fire;
    assign s_axi_rresp   = RESP_OKAY;

    always @(posedge aclk) begin
        if (!aresetn) begin
            s_axi_rvalid <= 1'b0;
            s_axi_rdata  <= 32'd0;
        end else begin
            if (rd_fire) begin
                s_axi_rvalid <= 1'b1;
                s_axi_rdata  <= regs_in[{s_axi_araddr[4:2], 5'b0} +: 32];
            end else if (s_axi_rvalid && s_axi_rready) begin
                s_axi_rvalid <= 1'b0;
            end
        end
    end

    // ------------------------------------------------------------------
    // Flatten register array onto regs_out: register k at [32k+31:32k]
    // ------------------------------------------------------------------
    genvar k;
    generate
        for (k = 0; k < 8; k = k + 1) begin : g_out
            assign regs_out[32*k +: 32] = regs[k];
        end
    endgenerate

endmodule